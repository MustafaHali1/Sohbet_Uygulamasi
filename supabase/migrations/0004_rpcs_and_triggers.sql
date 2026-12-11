-- ============================================================================
-- 0004_rpcs_and_triggers.sql
-- Sohbet Uygulaması — 6 Atomik Sunucu RPC & Trigger Fonksiyonu
-- ============================================================================

-- 1. YENİ KULLANICI KAYDI TETİKLEYİCİSİ: Profil + Tercihler + Kayıtlı Mesajlarım Odası
CREATE OR REPLACE FUNCTION public.trg_on_auth_user_created()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_username TEXT;
  v_display_name TEXT;
  v_saved_room_id UUID;
BEGIN
  v_username := COALESCE(
    NULLIF(LOWER(TRIM(NEW.raw_user_meta_data->>'username')), ''),
    'kullanici_' || SUBSTR(REPLACE(NEW.id::TEXT, '-', ''), 1, 8)
  );
  v_display_name := COALESCE(
    NULLIF(TRIM(NEW.raw_user_meta_data->>'display_name'), ''),
    v_username
  );

  INSERT INTO public.profiles (id, username, display_name, phone_e164)
  VALUES (
    NEW.id,
    v_username,
    v_display_name,
    NULLIF(TRIM(NEW.raw_user_meta_data->>'phone_e164'), '')
  );

  INSERT INTO public.user_preferences (user_id) VALUES (NEW.id);

  -- Kullanıcının kişisel "Kayıtlı Mesajlarım" odasını otomatik oluştur
  INSERT INTO public.rooms (type, name, description, created_by)
  VALUES ('saved', 'Kayıtlı Mesajlarım', 'Kişisel notlarınız ve dosya kasanız', NEW.id)
  RETURNING id INTO v_saved_room_id;

  INSERT INTO public.room_members (room_id, user_id, role, is_pinned)
  VALUES (v_saved_room_id, NEW.id, 'owner', TRUE);

  RETURN NEW;
END;
$$;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE FUNCTION public.trg_on_auth_user_created();

-- 2. YARIŞ KOŞULSUZ BİREBİR DM OLUŞTURMA / GETİRME
CREATE OR REPLACE FUNCTION public.rpc_get_or_create_dm(p_target_user_id UUID)
RETURNS UUID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_pair_key TEXT;
  v_room_id UUID;
BEGIN
  IF v_caller IS NULL THEN
    RAISE EXCEPTION 'Oturum açmanız gerekiyor.';
  END IF;
  IF v_caller = p_target_user_id THEN
    RAISE EXCEPTION 'Kendinizle birebir sohbet başlatamazsınız; Kayıtlı Mesajlarım odasını kullanın.';
  END IF;
  IF public.is_blocked_between(v_caller, p_target_user_id) THEN
    RAISE EXCEPTION 'Engellenen kullanıcıyla sohbet başlatılamaz.';
  END IF;

  v_pair_key := LEAST(v_caller::TEXT, p_target_user_id::TEXT)
                || ':' || GREATEST(v_caller::TEXT, p_target_user_id::TEXT);

  INSERT INTO public.rooms (type, dm_pair_key, created_by)
  VALUES ('direct', v_pair_key, v_caller)
  ON CONFLICT (dm_pair_key) DO NOTHING
  RETURNING id INTO v_room_id;

  IF v_room_id IS NULL THEN
    SELECT id INTO v_room_id FROM public.rooms WHERE dm_pair_key = v_pair_key;
  ELSE
    INSERT INTO public.room_members (room_id, user_id, role)
    VALUES (v_room_id, v_caller, 'member'), (v_room_id, p_target_user_id, 'member')
    ON CONFLICT DO NOTHING;
  END IF;

  RETURN v_room_id;
END;
$$;

-- 3. DAVET KODU İLE ODAYA KATILMA
CREATE OR REPLACE FUNCTION public.rpc_join_room_by_invite_code(p_code TEXT)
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
    RAISE EXCEPTION 'Oturum açmanız gerekiyor.';
  END IF;

  SELECT id INTO v_room_id
  FROM public.rooms
  WHERE type = 'group' AND UPPER(invite_code) = UPPER(TRIM(p_code));

  IF v_room_id IS NULL THEN
    RAISE EXCEPTION 'Geçersiz veya süresi dolmuş davet kodu.';
  END IF;

  INSERT INTO public.room_members (room_id, user_id, role)
  VALUES (v_room_id, v_caller, 'member')
  ON CONFLICT (room_id, user_id) DO NOTHING;

  IF FOUND THEN
    INSERT INTO public.messages (client_message_id, room_id, sender_id, type, metadata)
    VALUES (
      gen_random_uuid(),
      v_room_id,
      v_caller,
      'system',
      jsonb_build_object('action', 'member_joined', 'actor_id', v_caller)
    );
  END IF;

  RETURN v_room_id;
END;
$$;

-- 4. GİZLİLİK DUYARLI ÇOKLU KULLANICI ARAMA (@username + Ad + Telefon)
CREATE OR REPLACE FUNCTION public.rpc_search_users_safe(p_query TEXT)
RETURNS TABLE (
  id UUID,
  username TEXT,
  display_name TEXT,
  avatar_url TEXT,
  phone_e164 TEXT
)
LANGUAGE plpgsql
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_clean TEXT := TRIM(COALESCE(p_query, ''));
  v_phone_clean TEXT := REGEXP_REPLACE(v_clean, '[\s\-()]', '', 'g');
BEGIN
  IF v_caller IS NULL OR char_length(v_clean) < 2 THEN
    RETURN;
  END IF;

  RETURN QUERY
  SELECT
    p.id,
    p.username,
    p.display_name,
    p.avatar_url,
    CASE
      WHEN (pref.privacy_settings->>'phone_visibility') = 'everyone' THEN p.phone_e164
      WHEN (pref.privacy_settings->>'phone_visibility') = 'shared_rooms'
           AND EXISTS (
             SELECT 1 FROM public.room_members rm1
             JOIN public.room_members rm2 ON rm1.room_id = rm2.room_id
             WHERE rm1.user_id = v_caller AND rm2.user_id = p.id
           ) THEN p.phone_e164
      ELSE NULL
    END AS phone_e164
  FROM public.profiles p
  JOIN public.user_preferences pref ON pref.user_id = p.id
  WHERE p.id <> v_caller
    AND NOT public.is_blocked_between(v_caller, p.id)
    AND (
      p.username ILIKE '%' || v_clean || '%'
      OR p.display_name ILIKE '%' || v_clean || '%'
      OR (
        p.phone_e164 = v_phone_clean
        AND (
          (pref.privacy_settings->>'phone_visibility') = 'everyone'
          OR (
            (pref.privacy_settings->>'phone_visibility') = 'shared_rooms'
            AND EXISTS (
              SELECT 1 FROM public.room_members rm1
              JOIN public.room_members rm2 ON rm1.room_id = rm2.room_id
              WHERE rm1.user_id = v_caller AND rm2.user_id = p.id
            )
          )
        )
      )
    )
  LIMIT 20;
END;
$$;

-- 5. BİR KEZ GÖRÜNTÜLE (VIEW ONCE) ATOMİK AÇILIŞ KİLİDİ
CREATE OR REPLACE FUNCTION public.rpc_open_view_once_message(p_message_id UUID)
RETURNS TIMESTAMPTZ
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_caller UUID := auth.uid();
  v_room_id UUID;
  v_is_view_once BOOLEAN;
  v_opened_at TIMESTAMPTZ;
BEGIN
  SELECT room_id, is_view_once INTO v_room_id, v_is_view_once
  FROM public.messages WHERE id = p_message_id;

  IF v_room_id IS NULL OR NOT public.is_room_member(v_room_id) THEN
    RAISE EXCEPTION 'Bu mesaja erişim yetkiniz yok.';
  END IF;
  IF NOT v_is_view_once THEN
    RAISE EXCEPTION 'Bu mesaj tek seferlik medya değildir.';
  END IF;

  INSERT INTO public.message_receipts (message_id, user_id, view_once_opened_at)
  VALUES (p_message_id, v_caller, NOW())
  ON CONFLICT (message_id, user_id) DO UPDATE
    SET view_once_opened_at = NOW()
    WHERE public.message_receipts.view_once_opened_at IS NULL
  RETURNING view_once_opened_at INTO v_opened_at;

  IF v_opened_at IS NULL THEN
    RAISE EXCEPTION 'Bu tek seferlik medya daha önce görüntülendi ve kilitlendi.';
  END IF;

  RETURN v_opened_at;
END;
$$;

-- 6. GRUP SERİSİ (STREAK), ANTİ-SPAM XP, SEVİYE VE ROZET TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_on_message_published()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_today DATE := (NOW() AT TIME ZONE 'Europe/Istanbul')::DATE;
  v_hour INT := EXTRACT(HOUR FROM (NOW() AT TIME ZONE 'Europe/Istanbul'))::INT;
  v_base_xp INT;
  v_recent_count INT;
  v_granted_xp INT;
  v_room RECORD;
  v_new_xp BIGINT;
  v_new_level SMALLINT;
  v_new_streak INT;
  v_stats RECORD;
  v_badges TEXT[];
BEGIN
  IF NEW.scheduled_for IS NOT NULL OR NEW.type = 'system' THEN
    RETURN NEW;
  END IF;

  v_base_xp := CASE NEW.type
    WHEN 'file' THEN 15
    WHEN 'voice' THEN 10
    WHEN 'video_note' THEN 10
    WHEN 'poll' THEN 20
    WHEN 'checklist' THEN 20
    WHEN 'event' THEN 20
    ELSE 5
  END;

  -- Spam koruması: Son 60 saniyede aynı kullanıcının 6+ mesajında XP kısılır
  SELECT COUNT(*) INTO v_recent_count
  FROM public.messages
  WHERE room_id = NEW.room_id
    AND sender_id = NEW.sender_id
    AND created_at >= NOW() - INTERVAL '60 seconds';

  v_granted_xp := CASE WHEN v_recent_count > 6 THEN 0 ELSE v_base_xp END;

  SELECT streak_count, streak_last_active_date, xp_points, level
  INTO v_room
  FROM public.rooms
  WHERE id = NEW.room_id
  FOR UPDATE;

  v_new_xp := v_room.xp_points + v_granted_xp;
  v_new_level := LEAST(50, FLOOR(SQRT(v_new_xp / 100.0))::INT + 1)::SMALLINT;

  IF v_room.streak_last_active_date IS NULL OR v_room.streak_last_active_date < v_today - 1 THEN
    v_new_streak := 1;
  ELSIF v_room.streak_last_active_date = v_today - 1 THEN
    v_new_streak := v_room.streak_count + 1;
  ELSE
    v_new_streak := v_room.streak_count;
  END IF;

  UPDATE public.rooms
  SET xp_points = v_new_xp,
      level = v_new_level,
      streak_count = v_new_streak,
      streak_last_active_date = v_today,
      updated_at = NOW()
  WHERE id = NEW.room_id;

  -- Seviye atlandıysa sistem mesajı düş
  IF v_new_level > v_room.level THEN
    INSERT INTO public.messages (client_message_id, room_id, sender_id, type, metadata)
    VALUES (
      gen_random_uuid(),
      NEW.room_id,
      NEW.sender_id,
      'system',
      jsonb_build_object('action', 'room_leveled_up', 'level', v_new_level)
    );
  END IF;

  -- Üye istatistikleri ve aktivite rozetlerini güncelle
  INSERT INTO public.room_member_stats (
    room_id, user_id, messages_sent, files_shared, voice_notes_sent, night_messages_sent
  )
  VALUES (
    NEW.room_id,
    NEW.sender_id,
    1,
    CASE WHEN NEW.type IN ('file', 'media') THEN 1 ELSE 0 END,
    CASE WHEN NEW.type = 'voice' THEN 1 ELSE 0 END,
    CASE WHEN v_hour BETWEEN 0 AND 4 THEN 1 ELSE 0 END
  )
  ON CONFLICT (room_id, user_id) DO UPDATE SET
    messages_sent = public.room_member_stats.messages_sent + 1,
    files_shared = public.room_member_stats.files_shared + EXCLUDED.files_shared,
    voice_notes_sent = public.room_member_stats.voice_notes_sent + EXCLUDED.voice_notes_sent,
    night_messages_sent = public.room_member_stats.night_messages_sent + EXCLUDED.night_messages_sent,
    updated_at = NOW()
  RETURNING * INTO v_stats;

  v_badges := v_stats.badges;
  IF v_stats.files_shared >= 10 AND NOT ('dosya_arsivcisi' = ANY(v_badges)) THEN
    v_badges := array_append(v_badges, 'dosya_arsivcisi');
  END IF;
  IF v_stats.night_messages_sent >= 20 AND NOT ('gece_kusu' = ANY(v_badges)) THEN
    v_badges := array_append(v_badges, 'gece_kusu');
  END IF;
  IF v_stats.messages_sent >= 100 AND NOT ('sohbet_motoru' = ANY(v_badges)) THEN
    v_badges := array_append(v_badges, 'sohbet_motoru');
  END IF;

  IF v_badges IS DISTINCT FROM v_stats.badges THEN
    UPDATE public.room_member_stats
    SET badges = v_badges
    WHERE room_id = NEW.room_id AND user_id = NEW.sender_id;
  END IF;

  RETURN NEW;
END;
$$;

CREATE TRIGGER on_message_published
  AFTER INSERT ON public.messages
  FOR EACH ROW EXECUTE FUNCTION public.trg_on_message_published();
