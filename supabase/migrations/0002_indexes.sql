-- ============================================================================
-- 0002_indexes.sql
-- Sohbet Uygulaması — 9 Performans, Cursor Pagination, FTS ve GIN İndeksi
-- ============================================================================

-- 1. Ana oda mesaj akışı (Cursor-Based Pagination — O(log N))
CREATE INDEX idx_messages_room_feed
  ON public.messages (room_id, created_at DESC)
  WHERE scheduled_for IS NULL AND thread_root_id IS NULL;

-- 2. Alt tartışma (Thread) akışı
CREATE INDEX idx_messages_thread
  ON public.messages (thread_root_id, created_at ASC)
  WHERE thread_root_id IS NOT NULL;

-- 3. Zamanlanmış mesajlar (cron-dispatcher taraması için kısmi indeks)
CREATE INDEX idx_messages_scheduled
  ON public.messages (scheduled_for)
  WHERE scheduled_for IS NOT NULL;

-- 4. Süreli / kaybolan mesajlar (cron-dispatcher temizliği için kısmi indeks)
CREATE INDEX idx_messages_expires
  ON public.messages (expires_at)
  WHERE expires_at IS NOT NULL;

-- 5. Oda içi Türkçe tam metin araması (FTS)
CREATE INDEX idx_messages_fts
  ON public.messages USING GIN (to_tsvector('turkish', COALESCE(content, '')));

-- 6. Dosya Kasası oda + MIME tipi sıralaması
CREATE INDEX idx_attachments_room_type
  ON public.message_attachments (room_id, mime_type, created_at DESC);

-- 7. Evrensel serbest #etiket araması (GIN)
CREATE INDEX idx_attachments_tags_gin
  ON public.message_attachments USING GIN (tags);

-- 8. Ana ekran sohbet listesi (Sabitli + Arşiv filtresi)
CREATE INDEX idx_room_members_user
  ON public.room_members (user_id, is_archived, is_pinned DESC);

-- 9. "Bana Hatırlat" bekleyen hatırlatıcılar (cron-dispatcher)
CREATE INDEX idx_reminders_due
  ON public.message_reminders (remind_at)
  WHERE is_sent = FALSE;
