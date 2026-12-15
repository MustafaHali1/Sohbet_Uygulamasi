-- ============================================================================
-- 0009_leave_room_rpc.sql
-- Atomik Odadan Ayrılma, Kurucu Sahiplik Devri ve Son Üye Temizliği
-- ============================================================================

CREATE OR REPLACE FUNCTION public.rpc_leave_room(
  p_room_id UUID,
  p_new_owner_id UUID DEFAULT NULL,
  p_silent BOOLEAN DEFAULT FALSE
)
RETURNS TEXT
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_room_type TEXT;
  v_caller_role TEXT;
  v_caller_name TEXT;
  v_remaining_count INTEGER;
  v_next_owner_id UUID;
  v_next_owner_name TEXT;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum gerekli';
  END IF;

  SELECT type::TEXT INTO v_room_type FROM public.rooms WHERE id = p_room_id;
  IF v_room_type IS NULL THEN
    RAISE EXCEPTION 'Oda bulunamadı';
  END IF;
  IF v_room_type <> 'group' THEN
    RAISE EXCEPTION 'Yalnızca grup odalarından ayrılabilirsiniz';
  END IF;

  SELECT role::TEXT INTO v_caller_role
  FROM public.room_members
  WHERE room_id = p_room_id AND user_id = v_caller;

  IF v_caller_role IS NULL THEN
    RAISE EXCEPTION 'Bu odanın üyesi değilsiniz';
  END IF;

  SELECT COALESCE(NULLIF(display_name, ''), username, 'Bir üye')
    INTO v_caller_name
  FROM public.profiles
  WHERE id = v_caller;

  -- Kullanıcının bu odadaki bekleyen hatırlatıcı ve katılım isteklerini temizle
  DELETE FROM public.message_reminders
  WHERE room_id = p_room_id AND user_id = v_caller;

  DELETE FROM public.room_join_requests
  WHERE room_id = p_room_id AND user_id = v_caller;

  -- Üyeliği kaldır
  DELETE FROM public.room_members
  WHERE room_id = p_room_id AND user_id = v_caller;

  SELECT COUNT(*) INTO v_remaining_count
  FROM public.room_members
  WHERE room_id = p_room_id;

  -- Odada kimse kalmadıysa sahipsiz oda bırakma, temizle
  IF v_remaining_count = 0 THEN
    DELETE FROM public.rooms WHERE id = p_room_id;
    RETURN 'room_deleted';
  END IF;

  -- Ayrılan kişi kurucuysa (owner) sahipliği devret
  IF v_caller_role = 'owner' THEN
    IF p_new_owner_id IS NOT NULL AND EXISTS (
      SELECT 1 FROM public.room_members
      WHERE room_id = p_room_id AND user_id = p_new_owner_id
    ) THEN
      v_next_owner_id := p_new_owner_id;
    ELSE
      SELECT user_id INTO v_next_owner_id
      FROM public.room_members
      WHERE room_id = p_room_id
      ORDER BY (CASE WHEN role = 'admin' THEN 0 ELSE 1 END), joined_at ASC
      LIMIT 1;
    END IF;

    UPDATE public.room_members
      SET role = 'owner'
    WHERE room_id = p_room_id AND user_id = v_next_owner_id;

    SELECT COALESCE(NULLIF(display_name, ''), username, 'Üye')
      INTO v_next_owner_name
    FROM public.profiles
    WHERE id = v_next_owner_id;

    IF NOT p_silent THEN
      INSERT INTO public.messages (
        client_message_id, room_id, sender_id, type, content
      ) VALUES (
        gen_random_uuid(),
        p_room_id,
        v_next_owner_id,
        'system',
        v_caller_name || ' gruptan ayrıldı. Yeni kurucu: ' || v_next_owner_name
      );
    END IF;

    RETURN 'transferred_and_left';
  END IF;

  -- Normal üye veya yönetici ayrılışı
  IF NOT p_silent THEN
    INSERT INTO public.messages (
      client_message_id, room_id, sender_id, type, content
    ) VALUES (
      gen_random_uuid(),
      p_room_id,
      v_caller,
      'system',
      v_caller_name || ' gruptan ayrıldı'
    );
  END IF;

  RETURN 'left';
END;
$$;
