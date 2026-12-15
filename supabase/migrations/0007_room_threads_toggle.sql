-- ============================================================================
-- 0007_room_threads_toggle.sql
-- Grup Kurucu/Yöneticisinin Alt Tartışma (Thread) Özelliğini Açıp Kapatması
-- ============================================================================

ALTER TABLE public.rooms
  ADD COLUMN IF NOT EXISTS allow_threads BOOLEAN NOT NULL DEFAULT TRUE;
