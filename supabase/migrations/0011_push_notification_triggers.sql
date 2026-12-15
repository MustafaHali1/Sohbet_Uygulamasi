-- ============================================================================
-- 0011_push_notification_triggers.sql
-- pg_net + Vault ile Otomatik FCM Push Bildirim Tetikleyicileri
-- (Mesajlar, Gelen Grup Davetleri, Oda Katılım İstekleri)
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS pg_net WITH SCHEMA extensions;

-- Ortak yardımcı fonksiyon: Edge Function'a güvenli HTTP POST yollar
CREATE OR REPLACE FUNCTION public.fn_dispatch_push_event(
  p_event_type TEXT,
  p_record JSONB
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public, extensions
AS $$
DECLARE
  v_secret TEXT;
  v_url TEXT := 'https://wqvfwihwvhxyxeoogjxm.supabase.co/functions/v1/send-push-notification';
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
    body := jsonb_build_object(
      'event_type', p_event_type,
      'record', p_record
    )
  );
EXCEPTION WHEN OTHERS THEN
  -- Bildirim hatası hiçbir zaman ana mesaj/davet yazma işlemini bozmaz
  NULL;
END;
$$;

-- 1. YENİ MESAJ TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_message_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.is_silent = FALSE
     AND NEW.scheduled_for IS NULL
     AND NEW.type <> 'system' THEN
    PERFORM public.fn_dispatch_push_event('message', to_jsonb(NEW));
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_message_insert_push ON public.messages;
CREATE TRIGGER on_message_insert_push
  AFTER INSERT ON public.messages
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_message_insert();

-- 2. GELEN GRUP DAVETİ TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_room_invitation()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.status = 'pending' THEN
    PERFORM public.fn_dispatch_push_event('room_invitation', to_jsonb(NEW));
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_room_invitation_push ON public.room_invitations;
CREATE TRIGGER on_room_invitation_push
  AFTER INSERT OR UPDATE ON public.room_invitations
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_room_invitation();

-- 3. ODA KATILIM İSTEĞİ TETİKLEYİCİSİ
CREATE OR REPLACE FUNCTION public.trg_push_on_join_request()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
BEGIN
  IF NEW.status = 'pending' THEN
    PERFORM public.fn_dispatch_push_event('join_request', to_jsonb(NEW));
  END IF;
  RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_join_request_push ON public.room_join_requests;
CREATE TRIGGER on_join_request_push
  AFTER INSERT OR UPDATE ON public.room_join_requests
  FOR EACH ROW EXECUTE FUNCTION public.trg_push_on_join_request();
