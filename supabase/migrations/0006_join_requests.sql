-- ============================================================================
-- 0006_join_requests.sql
-- Katılım Onayı (İstekle Giriş) — WhatsApp "Yeni Üyeleri Onayla" Standardı
-- ============================================================================

ALTER TABLE public.rooms
  ADD COLUMN IF NOT EXISTS require_join_approval BOOLEAN NOT NULL DEFAULT FALSE;

CREATE TABLE IF NOT EXISTS public.room_join_requests (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (room_id, user_id)
);

CREATE INDEX IF NOT EXISTS idx_join_requests_room_status
  ON public.room_join_requests (room_id, status, created_at DESC);

ALTER TABLE public.room_join_requests ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "join_requests_select_self_or_admin" ON public.room_join_requests;
CREATE POLICY "join_requests_select_self_or_admin"
  ON public.room_join_requests FOR SELECT
  TO authenticated
  USING (
    user_id = auth.uid()
    OR public.get_room_role(room_id) IN ('owner', 'admin')
  );

DROP POLICY IF EXISTS "join_requests_update_admin" ON public.room_join_requests;
CREATE POLICY "join_requests_update_admin"
  ON public.room_join_requests FOR UPDATE
  TO authenticated
  USING (public.get_room_role(room_id) IN ('owner', 'admin'))
  WITH CHECK (public.get_room_role(room_id) IN ('owner', 'admin'));

-- Davet koduyla katılım RPC'sini onay modunu destekleyecek şekilde güncelle
-- (Dönüş: doğrudan katıldıysa UUID, onay gerekiyorsa 'PENDING:<uuid>')
DROP FUNCTION IF EXISTS public.rpc_join_room_by_invite_code(TEXT);
CREATE OR REPLACE FUNCTION public.rpc_join_room_by_invite_code(p_code TEXT)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_room_id UUID;
  v_require_approval BOOLEAN;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  SELECT id, require_join_approval
    INTO v_room_id, v_require_approval
  FROM public.rooms
  WHERE invite_code = UPPER(TRIM(p_code))
    AND type = 'group';

  IF v_room_id IS NULL THEN
    RAISE EXCEPTION 'Geçersiz davet kodu';
  END IF;

  -- Zaten üyeyse doğrudan oda ID'sini dön
  IF EXISTS (
    SELECT 1 FROM public.room_members
    WHERE room_id = v_room_id AND user_id = v_caller
  ) THEN
    RETURN v_room_id::TEXT;
  END IF;

  IF v_require_approval THEN
    INSERT INTO public.room_join_requests (room_id, user_id, status, created_at)
    VALUES (v_room_id, v_caller, 'pending', NOW())
    ON CONFLICT (room_id, user_id)
    DO UPDATE SET status = 'pending', created_at = NOW();
    RETURN 'PENDING:' || v_room_id::TEXT;
  END IF;

  INSERT INTO public.room_members (room_id, user_id, role)
  VALUES (v_room_id, v_caller, 'member')
  ON CONFLICT DO NOTHING;

  RETURN v_room_id::TEXT;
END;
$$;

-- Yönetici / Kurucu katılım isteğini atomik olarak onaylar veya reddeder
CREATE OR REPLACE FUNCTION public.rpc_resolve_join_request(
  p_request_id UUID,
  p_approve BOOLEAN
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_room_id UUID;
  v_target_user UUID;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  SELECT room_id, user_id
    INTO v_room_id, v_target_user
  FROM public.room_join_requests
  WHERE id = p_request_id AND status = 'pending';

  IF v_room_id IS NULL THEN
    RAISE EXCEPTION 'Bekleyen katılım isteği bulunamadı';
  END IF;

  IF public.get_room_role(v_room_id) NOT IN ('owner', 'admin') THEN
    RAISE EXCEPTION 'Bu işlem için yönetici yetkisi gerekli';
  END IF;

  IF p_approve THEN
    UPDATE public.room_join_requests
      SET status = 'approved'
    WHERE id = p_request_id;

    INSERT INTO public.room_members (room_id, user_id, role, joined_at)
    VALUES (v_room_id, v_target_user, 'member', NOW())
    ON CONFLICT DO NOTHING;
  ELSE
    UPDATE public.room_join_requests
      SET status = 'rejected'
    WHERE id = p_request_id;
  END IF;
END;
$$;
