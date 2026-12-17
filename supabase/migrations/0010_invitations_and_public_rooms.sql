-- ============================================================================
-- 0010_invitations_and_public_rooms.sql
-- İki Yönlü Oda Katılım İzni, Grup Davetleri, Public/Private Odalar, Keşfet
-- ve 500 MB Dosya Eki Sınırı (Cloudflare R2 Hazırlığı)
-- ============================================================================

-- 1. PUBLIC / PRIVATE ODA VE KATEGORİ SÜTUNLARI
ALTER TABLE public.rooms
  ADD COLUMN IF NOT EXISTS is_public BOOLEAN NOT NULL DEFAULT FALSE,
  ADD COLUMN IF NOT EXISTS category TEXT NOT NULL DEFAULT 'genel';

CREATE INDEX IF NOT EXISTS idx_rooms_public_category
  ON public.rooms (is_public, category, updated_at DESC)
  WHERE type = 'group' AND is_public = TRUE;

-- 2. DOSYA EKİ BOYUT SINIRINI 500 MB'A ÇIKAR (Cloudflare R2)
ALTER TABLE public.message_attachments
  DROP CONSTRAINT IF EXISTS message_attachments_file_size_bytes_check;

ALTER TABLE public.message_attachments
  ADD CONSTRAINT message_attachments_file_size_bytes_check
  CHECK (file_size_bytes > 0 AND file_size_bytes <= 524288000);

-- 3. GELEN GRUP DAVETLERİ TABLOSU (Kullanıcı İzni)
CREATE TABLE IF NOT EXISTS public.room_invitations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  invited_user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  invited_by UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'accepted', 'declined')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (room_id, invited_user_id)
);

CREATE INDEX IF NOT EXISTS idx_room_invitations_user_status
  ON public.room_invitations (invited_user_id, status, created_at DESC);

ALTER TABLE public.room_invitations ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "room_invitations_select_involved" ON public.room_invitations;
CREATE POLICY "room_invitations_select_involved"
  ON public.room_invitations FOR SELECT
  TO authenticated
  USING (
    invited_user_id = auth.uid()
    OR public.get_room_role(room_id) IN ('owner', 'admin')
  );

-- 4. RPC: YÖNETİCİ ÜYE EKLEME VEYA KULLANICI İZNİNE GÖRE DAVET GÖNDERME
CREATE OR REPLACE FUNCTION public.rpc_add_or_invite_member(
  p_room_id UUID,
  p_target_user_id UUID
)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_policy TEXT;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  IF public.get_room_role(p_room_id) NOT IN ('owner', 'admin') THEN
    RAISE EXCEPTION 'Üye eklemek için kurucu veya yönetici yetkisi gerekli';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.room_members
    WHERE room_id = p_room_id AND user_id = p_target_user_id
  ) THEN
    RETURN 'already_member';
  END IF;

  SELECT COALESCE(privacy_settings->>'group_add_policy', 'approval_required')
    INTO v_policy
  FROM public.user_preferences
  WHERE user_id = p_target_user_id;

  v_policy := COALESCE(v_policy, 'approval_required');

  IF v_policy = 'nobody' THEN
    RAISE EXCEPTION 'Bu kullanıcı doğrudan grup davetlerini kapatmış';
  END IF;

  IF v_policy = 'everyone' THEN
    INSERT INTO public.room_members (room_id, user_id, role, joined_at)
    VALUES (p_room_id, p_target_user_id, 'member', NOW())
    ON CONFLICT DO NOTHING;
    RETURN 'added';
  END IF;

  -- Varsayılan: 'approval_required' -> davet gönder
  INSERT INTO public.room_invitations (room_id, invited_user_id, invited_by, status, created_at)
  VALUES (p_room_id, p_target_user_id, v_caller, 'pending', NOW())
  ON CONFLICT (room_id, invited_user_id)
  DO UPDATE SET invited_by = EXCLUDED.invited_by, status = 'pending', created_at = NOW();

  RETURN 'invited';
END;
$$;

-- 5. RPC: GELEN GRUP DAVETİNİ KABUL ET VEYA REDDET
CREATE OR REPLACE FUNCTION public.rpc_respond_room_invitation(
  p_invitation_id UUID,
  p_accept BOOLEAN
)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_room_id UUID;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  SELECT room_id INTO v_room_id
  FROM public.room_invitations
  WHERE id = p_invitation_id
    AND invited_user_id = v_caller
    AND status = 'pending';

  IF v_room_id IS NULL THEN
    RAISE EXCEPTION 'Bekleyen grup daveti bulunamadı';
  END IF;

  IF p_accept THEN
    UPDATE public.room_invitations
      SET status = 'accepted'
    WHERE id = p_invitation_id;

    INSERT INTO public.room_members (room_id, user_id, role, joined_at)
    VALUES (v_room_id, v_caller, 'member', NOW())
    ON CONFLICT DO NOTHING;

    RETURN v_room_id;
  ELSE
    UPDATE public.room_invitations
      SET status = 'declined'
    WHERE id = p_invitation_id;
    RETURN NULL;
  END IF;
END;
$$;

-- 6. RPC: PUBLIC ODALARI KEŞFET (Zero-Trust: yalnızca ad/açıklama/PP/üye sayısı)
CREATE OR REPLACE FUNCTION public.rpc_list_public_rooms(
  p_query TEXT DEFAULT '',
  p_category TEXT DEFAULT 'tumu'
)
RETURNS TABLE (
  id UUID,
  name TEXT,
  description TEXT,
  avatar_url TEXT,
  category TEXT,
  require_join_approval BOOLEAN,
  streak_count INTEGER,
  level INTEGER,
  member_count BIGINT,
  is_member BOOLEAN,
  has_pending_request BOOLEAN
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_q TEXT := LOWER(TRIM(COALESCE(p_query, '')));
  v_cat TEXT := LOWER(TRIM(COALESCE(p_category, 'tumu')));
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  RETURN QUERY
  SELECT
    r.id,
    COALESCE(r.name, 'Grup'),
    COALESCE(r.description, ''),
    r.avatar_url,
    r.category,
    r.require_join_approval,
    r.streak_count::INTEGER,
    r.level::INTEGER,
    (SELECT COUNT(*) FROM public.room_members rm WHERE rm.room_id = r.id) AS member_count,
    EXISTS (
      SELECT 1 FROM public.room_members rm
      WHERE rm.room_id = r.id AND rm.user_id = v_caller
    ) AS is_member,
    EXISTS (
      SELECT 1 FROM public.room_join_requests jr
      WHERE jr.room_id = r.id AND jr.user_id = v_caller AND jr.status = 'pending'
    ) AS has_pending_request
  FROM public.rooms r
  WHERE r.type = 'group'
    AND r.is_public = TRUE
    AND (v_cat = 'tumu' OR LOWER(r.category) = v_cat)
    AND (
      v_q = ''
      OR LOWER(COALESCE(r.name, '')) LIKE '%' || v_q || '%'
      OR LOWER(COALESCE(r.description, '')) LIKE '%' || v_q || '%'
    )
  ORDER BY member_count DESC, r.updated_at DESC
  LIMIT 50;
END;
$$;

-- 7. RPC: PUBLIC ODAYA KATIL VEYA KATILIM İSTEĞİ GÖNDER
CREATE OR REPLACE FUNCTION public.rpc_join_public_room(p_room_id UUID)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_is_public BOOLEAN;
  v_require_approval BOOLEAN;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  SELECT is_public, require_join_approval
    INTO v_is_public, v_require_approval
  FROM public.rooms
  WHERE id = p_room_id AND type = 'group';

  IF v_is_public IS DISTINCT FROM TRUE THEN
    RAISE EXCEPTION 'Bu oda herkese açık değil';
  END IF;

  IF EXISTS (
    SELECT 1 FROM public.room_members
    WHERE room_id = p_room_id AND user_id = v_caller
  ) THEN
    RETURN p_room_id::TEXT;
  END IF;

  IF v_require_approval THEN
    INSERT INTO public.room_join_requests (room_id, user_id, status, created_at)
    VALUES (p_room_id, v_caller, 'pending', NOW())
    ON CONFLICT (room_id, user_id)
    DO UPDATE SET status = 'pending', created_at = NOW();
    RETURN 'PENDING:' || p_room_id::TEXT;
  END IF;

  INSERT INTO public.room_members (room_id, user_id, role, joined_at)
  VALUES (p_room_id, v_caller, 'member', NOW())
  ON CONFLICT DO NOTHING;

  RETURN p_room_id::TEXT;
END;
$$;

-- 8. RPC: KULLANICININ GELEN GRUP DAVETLERİ (ODA BİLGİSİYLE — RLS GÜVENLİ)
CREATE OR REPLACE FUNCTION public.rpc_get_my_room_invitations()
RETURNS TABLE (
  invitation_id UUID,
  room_id UUID,
  room_name TEXT,
  room_avatar_url TEXT,
  inviter_name TEXT,
  inviter_username TEXT,
  created_at TIMESTAMPTZ
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  RETURN QUERY
  SELECT
    i.id,
    r.id,
    COALESCE(r.name, 'Grup'),
    r.avatar_url,
    COALESCE(NULLIF(p.display_name, ''), p.username, 'Yönetici'),
    COALESCE(p.username, ''),
    i.created_at
  FROM public.room_invitations i
  JOIN public.rooms r ON r.id = i.room_id
  LEFT JOIN public.profiles p ON p.id = i.invited_by
  WHERE i.invited_user_id = v_caller
    AND i.status = 'pending'
  ORDER BY i.created_at DESC;
END;
$$;
