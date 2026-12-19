-- ============================================================================
-- 0013_tik_sistemi_iyilestirme.sql
-- Tek / Çift Gri / Çift Mavi Tik:
--   1. Gereksiz satır güncellemelerini önleme (WHERE ... IS NULL)
--   2. Grup & DM için Mesaj Bilgisi (kimlere iletildi / kimler okudu) RPC'si
-- ============================================================================

CREATE OR REPLACE FUNCTION public.rpc_mark_messages_delivered(p_room_id UUID)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_count INTEGER := 0;
BEGIN
  IF v_uid IS NULL OR NOT public.is_room_member(p_room_id) THEN
    RETURN 0;
  END IF;

  INSERT INTO public.message_receipts (message_id, user_id, delivered_at)
  SELECT m.id, v_uid, NOW()
  FROM public.messages m
  JOIN public.room_members rm ON rm.room_id = m.room_id AND rm.user_id = v_uid
  WHERE m.room_id = p_room_id
    AND m.sender_id <> v_uid
    AND m.deleted_at IS NULL
    AND m.scheduled_for IS NULL
    AND m.created_at >= rm.joined_at
  ON CONFLICT (message_id, user_id)
  DO UPDATE SET delivered_at = NOW()
  WHERE public.message_receipts.delivered_at IS NULL;

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

CREATE OR REPLACE FUNCTION public.rpc_mark_room_read(p_room_id UUID)
RETURNS INTEGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_read_enabled BOOLEAN := TRUE;
  v_count INTEGER := 0;
BEGIN
  IF v_uid IS NULL OR NOT public.is_room_member(p_room_id) THEN
    RETURN 0;
  END IF;

  UPDATE public.room_members
    SET last_read_at = NOW()
  WHERE room_id = p_room_id AND user_id = v_uid;

  SELECT COALESCE((privacy_settings->>'read_receipts_enabled')::BOOLEAN, TRUE)
    INTO v_read_enabled
  FROM public.user_preferences
  WHERE user_id = v_uid;

  v_read_enabled := COALESCE(v_read_enabled, TRUE);

  INSERT INTO public.message_receipts (message_id, user_id, delivered_at, read_at)
  SELECT
    m.id,
    v_uid,
    NOW(),
    CASE WHEN v_read_enabled THEN NOW() ELSE NULL END
  FROM public.messages m
  JOIN public.room_members rm ON rm.room_id = m.room_id AND rm.user_id = v_uid
  WHERE m.room_id = p_room_id
    AND m.sender_id <> v_uid
    AND m.deleted_at IS NULL
    AND m.scheduled_for IS NULL
    AND m.created_at >= rm.joined_at
  ON CONFLICT (message_id, user_id)
  DO UPDATE SET
    delivered_at = COALESCE(public.message_receipts.delivered_at, NOW()),
    read_at = CASE
      WHEN v_read_enabled THEN COALESCE(public.message_receipts.read_at, NOW())
      ELSE public.message_receipts.read_at
    END
  WHERE public.message_receipts.delivered_at IS NULL
     OR (v_read_enabled AND public.message_receipts.read_at IS NULL);

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

CREATE OR REPLACE FUNCTION public.rpc_get_message_receipt_details(p_message_id UUID)
RETURNS TABLE (
  user_id UUID,
  display_name TEXT,
  username TEXT,
  avatar_url TEXT,
  delivered_at TIMESTAMPTZ,
  read_at TIMESTAMPTZ
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_room_id UUID;
  v_sender_id UUID;
  v_created_at TIMESTAMPTZ;
BEGIN
  IF v_uid IS NULL THEN
    RETURN;
  END IF;

  SELECT m.room_id, m.sender_id, m.created_at
    INTO v_room_id, v_sender_id, v_created_at
  FROM public.messages m
  WHERE m.id = p_message_id AND m.deleted_at IS NULL;

  IF v_room_id IS NULL OR NOT public.is_room_member(v_room_id) THEN
    RETURN;
  END IF;

  IF v_sender_id <> v_uid THEN
    RETURN;
  END IF;

  RETURN QUERY
  SELECT
    rm.user_id,
    COALESCE(NULLIF(p.display_name, ''), p.username, 'Üye') AS display_name,
    COALESCE(p.username, '') AS username,
    p.avatar_url,
    mr.delivered_at,
    mr.read_at
  FROM public.room_members rm
  JOIN public.profiles p ON p.id = rm.user_id
  LEFT JOIN public.message_receipts mr
    ON mr.message_id = p_message_id AND mr.user_id = rm.user_id
  WHERE rm.room_id = v_room_id
    AND rm.user_id <> v_uid
    AND rm.joined_at <= v_created_at
  ORDER BY mr.read_at DESC NULLS LAST,
           mr.delivered_at DESC NULLS LAST,
           display_name ASC;
END;
$$;
