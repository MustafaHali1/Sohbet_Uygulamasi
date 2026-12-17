-- ============================================================================
-- 0012_merkezi_bildirim_sistemi.sql
-- Tek Merkezli Bildirim Sistemi, pg_cron Zamanlayıcı, Dürtme (Nudge) Tablosu,
-- Tepki/Onay Tetikleyicileri ve Gerçek Tek/Çift/Mavi Tik (message_receipts)
-- ============================================================================

-- 1. DÜRTME (NUDGE) TABLOSU + RLS (Kural 8: Sıfır RLS'siz Tablo)
CREATE TABLE IF NOT EXISTS public.room_nudges (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  sender_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  target_user_id UUID REFERENCES public.profiles(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_room_nudges_room_created
  ON public.room_nudges (room_id, created_at DESC);

ALTER TABLE public.room_nudges ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "room_nudges_select_member" ON public.room_nudges;
CREATE POLICY "room_nudges_select_member"
  ON public.room_nudges FOR SELECT
  TO authenticated
  USING (public.is_room_member(room_id));

DROP POLICY IF EXISTS "room_nudges_insert_member" ON public.room_nudges;
CREATE POLICY "room_nudges_insert_member"
  ON public.room_nudges FOR INSERT
  TO authenticated
  WITH CHECK (
    sender_id = auth.uid()
    AND public.is_room_member(room_id)
  );

-- 2. MESAJ TETİKLEYİCİSİNİ ZAMANLI MESAJ YAYININI DA KAPSAYACAK ŞEKİLDE GÜNCELLE
CREATE OR REPLACE FUNCTION public.trg_push_on_message_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF TG_OP = 'INSERT' THEN
    IF NEW.is_silent = FALSE
       AND NEW.scheduled_for IS NULL
       AND NEW.type <> 'system' THEN
      PERFORM public.fn_dispatch_push_event('message', to_jsonb(NEW));
    END IF;
  ELSIF TG_OP = 'UPDATE' THEN
    -- Zamanlanmış mesaj vakti gelip yayınlandığında bildirim gönder
    IF OLD.scheduled_for IS NOT NULL
       AND NEW.scheduled_for IS NULL
       AND NEW.is_silent = FALSE
       AND NEW.type <> 'system' THEN
      PERFORM public.fn_dispatch_push_event('message', to_jsonb(NEW));
    END IF;
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_message_insert_push ON public.messages;
CREATE TRIGGER on_message_insert_push
  AFTER INSERT OR UPDATE ON public.messages
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_message_insert();

-- 3. TEPKİ (REACTION) TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_reaction_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  PERFORM public.fn_dispatch_push_event('reaction', to_jsonb(NEW));
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_reaction_insert_push ON public.message_reactions;
CREATE TRIGGER on_reaction_insert_push
  AFTER INSERT ON public.message_reactions
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_reaction_insert();

-- 4. ODA KATILIM İSTEĞİ + ONAYLANDI TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_join_request()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.status = 'pending' AND (TG_OP = 'INSERT' OR OLD.status IS DISTINCT FROM 'pending') THEN
    PERFORM public.fn_dispatch_push_event('join_request', to_jsonb(NEW));
  ELSIF TG_OP = 'UPDATE' AND OLD.status = 'pending' AND NEW.status = 'approved' THEN
    PERFORM public.fn_dispatch_push_event('join_approved', to_jsonb(NEW));
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_join_request_push ON public.room_join_requests;
CREATE TRIGGER on_join_request_push
  AFTER INSERT OR UPDATE ON public.room_join_requests
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_join_request();

-- 5. DÜRTME (NUDGE) TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_room_nudge()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  PERFORM public.fn_dispatch_push_event('nudge', to_jsonb(NEW));
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_room_nudge_push ON public.room_nudges;
CREATE TRIGGER on_room_nudge_push
  AFTER INSERT ON public.room_nudges
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_room_nudge();

-- 6. GERÇEK TEK TİK / GRİ ÇİFT TİK / MAVİ ÇİFT TİK RPC'LERİ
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
  DO UPDATE SET delivered_at = COALESCE(public.message_receipts.delivered_at, NOW());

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
    END;

  GET DIAGNOSTICS v_count = ROW_COUNT;
  RETURN v_count;
END;
$$;

-- Gönderen kişinin mesajlarının teslim/okunma özetini döner
CREATE OR REPLACE FUNCTION public.rpc_get_room_receipt_summary(p_room_id UUID)
RETURNS TABLE (
  message_id UUID,
  delivered_count INTEGER,
  read_count INTEGER,
  other_member_count INTEGER
)
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_uid UUID := auth.uid();
  v_other_count INTEGER := 0;
BEGIN
  IF v_uid IS NULL OR NOT public.is_room_member(p_room_id) THEN
    RETURN;
  END IF;

  SELECT COUNT(*)::INTEGER INTO v_other_count
  FROM public.room_members rm
  WHERE rm.room_id = p_room_id AND rm.user_id <> v_uid;

  RETURN QUERY
  SELECT
    m.id AS message_id,
    COUNT(mr.delivered_at)::INTEGER AS delivered_count,
    COUNT(mr.read_at)::INTEGER AS read_count,
    v_other_count AS other_member_count
  FROM public.messages m
  LEFT JOIN public.message_receipts mr
    ON mr.message_id = m.id AND mr.user_id <> v_uid
  WHERE m.room_id = p_room_id
    AND m.sender_id = v_uid
    AND m.deleted_at IS NULL
  GROUP BY m.id;
END;
$$;

-- message_receipts Realtime yayınına ekle (canlı tek -> çift -> mavi tik için)
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_publication_tables
    WHERE pubname = 'supabase_realtime' AND schemaname = 'public' AND tablename = 'message_receipts'
  ) THEN
    ALTER PUBLICATION supabase_realtime ADD TABLE public.message_receipts;
  END IF;
END $$;

-- 7. PG_CRON ZAMANLAYICI (Bana Hatırlat + Zamanlı Mesajlar için 1 Dakikalık İş)
CREATE EXTENSION IF NOT EXISTS pg_cron WITH SCHEMA pg_catalog;

CREATE OR REPLACE FUNCTION public.fn_trigger_cron_dispatcher()
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_secret TEXT;
  v_url TEXT := 'https://wqvfwihwvhxyxeoogjxm.supabase.co/functions/v1/cron-dispatcher';
BEGIN
  SELECT decrypted_secret INTO v_secret
  FROM vault.decrypted_secrets
  WHERE name = 'push_webhook_secret'
  LIMIT 1;

  IF v_secret IS NULL OR v_secret = '' THEN
    RETURN;
  END IF;

  PERFORM net.http_post(
    url := v_url,
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'x-webhook-secret', v_secret
    ),
    body := '{}'::jsonb
  );
EXCEPTION WHEN OTHERS THEN
  NULL;
END;
$$;

DO $$
DECLARE
  v_job_id BIGINT;
BEGIN
  SELECT jobid INTO v_job_id FROM cron.job WHERE jobname = 'sohbet-cron-dispatcher';
  IF v_job_id IS NOT NULL THEN
    PERFORM cron.unschedule(v_job_id);
  END IF;
  PERFORM cron.schedule('sohbet-cron-dispatcher', '* * * * *', 'SELECT public.fn_trigger_cron_dispatcher();');
END $$;
