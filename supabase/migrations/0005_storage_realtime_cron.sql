-- ============================================================================
-- 0005_storage_realtime_cron.sql
-- Sohbet Uygulaması — Private Storage Bucket, Realtime Publication ve pg_cron
-- ============================================================================

-- 1. PRIVATE STORAGE BUCKET (50 MB Limit + İzinli MIME Beyaz Listesi)
INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'chat-media',
  'chat-media',
  FALSE,
  52428800,
  ARRAY[
    'image/jpeg', 'image/png', 'image/webp', 'image/gif',
    'video/mp4', 'video/quicktime',
    'audio/mpeg', 'audio/mp4', 'audio/aac', 'audio/wav', 'audio/x-m4a',
    'application/pdf', 'application/zip', 'application/x-rar-compressed',
    'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'text/plain', 'text/csv'
  ]
)
ON CONFLICT (id) DO NOTHING;

-- 2. STORAGE RLS POLİTİKALARI (Yol formatı: {room_id}/{message_id}/{uuid}.{ext})
CREATE POLICY "chat_media_select_room_member"
  ON storage.objects FOR SELECT
  TO authenticated
  USING (
    bucket_id = 'chat-media'
    AND public.is_room_member(((storage.foldername(name))[1])::UUID)
  );

CREATE POLICY "chat_media_insert_room_member"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'chat-media'
    AND public.is_room_member(((storage.foldername(name))[1])::UUID)
  );

CREATE POLICY "chat_media_delete_room_member"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'chat-media'
    AND public.is_room_member(((storage.foldername(name))[1])::UUID)
  );

-- 3. SUPABASE REALTIME PUBLICATION
ALTER PUBLICATION supabase_realtime ADD TABLE
  public.messages,
  public.message_reactions,
  public.checklist_items,
  public.interactive_votes,
  public.room_members;

-- 4. ZAMANLANMIŞ GÖREVLER (pg_cron + pg_net)
-- Not: Supabase Dashboard -> Database -> Extensions bölümünden pg_cron ve pg_net
-- etkinleştirildikten ve Vault'a 'project_url' + 'service_role_key' eklendikten sonra
-- aşağıdaki cron satırı her 1 dakikada cron-dispatcher Edge Function'ını tetikler.
/*
SELECT cron.schedule(
  'sohbet-cron-dispatcher',
  '* * * * *',
  $$
  SELECT net.http_post(
    url := (SELECT decrypted_secret FROM vault.decrypted_secrets WHERE name = 'project_url')
           || '/functions/v1/cron-dispatcher',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (SELECT decrypted_secret FROM vault.decrypted_secrets WHERE name = 'service_role_key')
    ),
    body := '{}'::jsonb
  );
  $$
);
*/
