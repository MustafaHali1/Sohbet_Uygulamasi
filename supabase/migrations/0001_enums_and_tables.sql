-- ============================================================================
-- 0001_enums_and_tables.sql
-- Sohbet Uygulaması — 4 ENUM Tipi ve 16 Çekirdek PostgreSQL Tablosu
-- Referans: plan/02_muhendislik_mimarisi_ve_derin_tasarim.txt (Bölüm 3)
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- 1. ENUM TİPLERİ
CREATE TYPE public.room_type AS ENUM ('group', 'direct', 'saved');
CREATE TYPE public.room_role AS ENUM ('owner', 'admin', 'member');
CREATE TYPE public.message_type AS ENUM (
  'text', 'media', 'voice', 'video_note', 'file',
  'poll', 'checklist', 'event', 'doodle', 'system'
);
CREATE TYPE public.message_effect AS ENUM ('none', 'confetti', 'gift', 'whisper', 'shout');

-- ============================================================================
-- 2. KULLANICI, TERCİHLER, CİHAZ VE ENGELLEME TABLOLARI (4 TABLO)
-- ============================================================================

-- 1. PROFILES: Kayıtlı kullanıcı profilleri
CREATE TABLE public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  username TEXT NOT NULL UNIQUE CHECK (username ~ '^[a-z0-9_]{3,24}$'),
  display_name TEXT NOT NULL CHECK (char_length(display_name) BETWEEN 1 AND 50),
  phone_e164 TEXT UNIQUE CHECK (phone_e164 IS NULL OR phone_e164 ~ '^\+[1-9][0-9]{7,14}$'),
  avatar_url TEXT,
  bio TEXT NOT NULL DEFAULT '' CHECK (char_length(bio) <= 160),
  status_text TEXT CHECK (status_text IS NULL OR char_length(status_text) <= 40),
  status_expires_at TIMESTAMPTZ,
  last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. USER_PREFERENCES: Kişisel tema (tüm sayfalar) + 5 kategorili ayarlar
CREATE TABLE public.user_preferences (
  user_id UUID PRIMARY KEY REFERENCES public.profiles(id) ON DELETE CASCADE,
  theme_config JSONB NOT NULL DEFAULT '{
    "category": "dark",
    "preset_id": "obsidian_slate",
    "pattern": "solid",
    "is_glass_mode": false,
    "tokens": null,
    "font_scale": "medium",
    "enter_to_send": false
  }'::jsonb,
  privacy_settings JSONB NOT NULL DEFAULT '{
    "phone_visibility": "shared_rooms",
    "last_seen_visibility": "everyone",
    "read_receipts_enabled": true,
    "group_add_permission": "everyone"
  }'::jsonb,
  media_settings JSONB NOT NULL DEFAULT '{
    "default_media_visibility": false,
    "auto_download_wifi": {"images": true, "documents": true, "videos": false},
    "auto_download_cellular": {"images": true, "documents": false, "videos": false},
    "default_image_quality": "standard"
  }'::jsonb,
  notification_settings JSONB NOT NULL DEFAULT '{
    "direct_enabled": true,
    "group_enabled": true,
    "mention_override_mute": true,
    "reminders_enabled": true,
    "hide_lockscreen_preview": false,
    "in_app_banner": true,
    "vibration": true
  }'::jsonb,
  ai_theme_daily_count SMALLINT NOT NULL DEFAULT 0 CHECK (ai_theme_daily_count >= 0),
  ai_theme_reset_date DATE NOT NULL DEFAULT CURRENT_DATE,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. USER_DEVICES: Çoklu cihaz FCM v1 token kayıtları
CREATE TABLE public.user_devices (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  fcm_token TEXT NOT NULL UNIQUE,
  platform TEXT NOT NULL CHECK (platform IN ('android', 'ios')),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 4. BLOCKED_USERS: Engellenen kullanıcılar
CREATE TABLE public.blocked_users (
  blocker_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  blocked_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (blocker_id, blocked_id),
  CHECK (blocker_id <> blocked_id)
);

-- ============================================================================
-- 3. ODALAR, ÜYELİKLER, KİŞİ ETİKETLERİ VE İSTATİSTİKLER (3 TABLO)
-- ============================================================================

-- 5. ROOMS: Grup odaları, birebir DM ve Kayıtlı Mesajlarım
CREATE TABLE public.rooms (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  type public.room_type NOT NULL DEFAULT 'group',
  name TEXT CHECK (name IS NULL OR char_length(name) <= 60),
  description TEXT NOT NULL DEFAULT '' CHECK (char_length(description) <= 300),
  avatar_url TEXT,
  invite_code TEXT UNIQUE CHECK (invite_code IS NULL OR char_length(invite_code) = 9),
  dm_pair_key TEXT UNIQUE,
  is_announcement_only BOOLEAN NOT NULL DEFAULT FALSE,
  allow_self_tags BOOLEAN NOT NULL DEFAULT TRUE,
  disappearing_ttl_sec INTEGER CHECK (
    disappearing_ttl_sec IS NULL OR disappearing_ttl_sec IN (86400, 604800, 2592000)
  ),
  wallpaper_url TEXT, -- Paylaşımlı oda arka planı (odadaki herkes görür)
  streak_count INTEGER NOT NULL DEFAULT 0 CHECK (streak_count >= 0),
  streak_last_active_date DATE,
  xp_points BIGINT NOT NULL DEFAULT 0 CHECK (xp_points >= 0),
  level SMALLINT NOT NULL DEFAULT 1 CHECK (level BETWEEN 1 AND 50),
  created_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 6. ROOM_MEMBERS: Üyelik, rol, grup içi kişi etiketi ve oda bazlı tercihler
CREATE TABLE public.room_members (
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  role public.room_role NOT NULL DEFAULT 'member',
  member_tag_text TEXT CHECK (member_tag_text IS NULL OR char_length(member_tag_text) <= 24),
  member_tag_color TEXT CHECK (member_tag_color IS NULL OR member_tag_color ~ '^#[0-9A-Fa-f]{6}$'),
  room_status_text TEXT CHECK (room_status_text IS NULL OR char_length(room_status_text) <= 40),
  room_status_expires_at TIMESTAMPTZ,
  is_pinned BOOLEAN NOT NULL DEFAULT FALSE,
  is_archived BOOLEAN NOT NULL DEFAULT FALSE,
  muted_until TIMESTAMPTZ,
  media_visibility_override BOOLEAN, -- NULL: global ayarı kullan, TRUE/FALSE: oda bazlı ez
  last_read_message_id UUID,
  last_read_at TIMESTAMPTZ,
  joined_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (room_id, user_id)
);

-- 7. ROOM_MEMBER_STATS: Oda istatistikleri ve aktivite rozetleri
CREATE TABLE public.room_member_stats (
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  messages_sent INTEGER NOT NULL DEFAULT 0,
  files_shared INTEGER NOT NULL DEFAULT 0,
  voice_notes_sent INTEGER NOT NULL DEFAULT 0,
  night_messages_sent INTEGER NOT NULL DEFAULT 0,
  badges TEXT[] NOT NULL DEFAULT '{}',
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (room_id, user_id)
);

-- ============================================================================
-- 4. MESAJLAR, DOSYA KASASI, ETKİLEŞİM VE HATIRLATICI TABLOLARI (9 TABLO)
-- ============================================================================

-- 8. MESSAGES: Tüm sohbet mesajları, thread'ler, efektler ve zamanlı/süreli mesajlar
CREATE TABLE public.messages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  client_message_id UUID NOT NULL UNIQUE, -- Offline-First Idempotency anahtarı
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  sender_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  type public.message_type NOT NULL DEFAULT 'text',
  content TEXT CHECK (content IS NULL OR char_length(content) <= 8000),
  reply_to_id UUID REFERENCES public.messages(id) ON DELETE SET NULL,
  thread_root_id UUID REFERENCES public.messages(id) ON DELETE CASCADE,
  forwarded_from_id UUID REFERENCES public.messages(id) ON DELETE SET NULL,
  effect public.message_effect NOT NULL DEFAULT 'none',
  is_spoiler BOOLEAN NOT NULL DEFAULT FALSE,
  is_view_once BOOLEAN NOT NULL DEFAULT FALSE,
  is_silent BOOLEAN NOT NULL DEFAULT FALSE,
  is_pinned BOOLEAN NOT NULL DEFAULT FALSE,
  scheduled_for TIMESTAMPTZ,
  expires_at TIMESTAMPTZ,
  metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
  edited_at TIMESTAMPTZ,
  deleted_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 9. MESSAGE_ATTACHMENTS: Evrensel serbest #etiketli Dosya Kasası üstverileri (binary Storage'da)
CREATE TABLE public.message_attachments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  uploader_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  storage_bucket TEXT NOT NULL DEFAULT 'chat-media',
  storage_path TEXT NOT NULL UNIQUE,
  file_name TEXT NOT NULL CHECK (char_length(file_name) BETWEEN 1 AND 255),
  mime_type TEXT NOT NULL,
  file_size_bytes BIGINT NOT NULL CHECK (file_size_bytes > 0 AND file_size_bytes <= 52428800),
  width INTEGER,
  height INTEGER,
  duration_ms INTEGER,
  tags TEXT[] NOT NULL DEFAULT '{}' CHECK (cardinality(tags) <= 5),
  is_vault_starred BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 10. MESSAGE_REACTIONS: Mesaj emoji tepkileri
CREATE TABLE public.message_reactions (
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  emoji TEXT NOT NULL CHECK (char_length(emoji) BETWEEN 1 AND 16),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (message_id, user_id, emoji)
);

-- 11. MESSAGE_RECEIPTS: İletildi, Okundu ve Bir Kez Görüntüle kayıtları
CREATE TABLE public.message_receipts (
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  delivered_at TIMESTAMPTZ,
  read_at TIMESTAMPTZ,
  view_once_opened_at TIMESTAMPTZ,
  PRIMARY KEY (message_id, user_id)
);

-- 12. STARRED_MESSAGES: Kişisel yıldızlı mesajlar
CREATE TABLE public.starred_messages (
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, message_id)
);

-- 13. MESSAGE_HIDDEN_FOR: "Benden Sil" kayıtları
CREATE TABLE public.message_hidden_for (
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (user_id, message_id)
);

-- 14. MESSAGE_REMINDERS: "Bana Hatırlat" kişisel hatırlatıcıları
CREATE TABLE public.message_reminders (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  room_id UUID NOT NULL REFERENCES public.rooms(id) ON DELETE CASCADE,
  remind_at TIMESTAMPTZ NOT NULL,
  is_sent BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 15. INTERACTIVE_VOTES: Anket, Quiz ve Etkinlik RSVP oyları
CREATE TABLE public.interactive_votes (
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
  option_id TEXT NOT NULL CHECK (char_length(option_id) BETWEEN 1 AND 64),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (message_id, user_id, option_id)
);

-- 16. CHECKLIST_ITEMS: Ortak Kontrol Listesi maddeleri
CREATE TABLE public.checklist_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  message_id UUID NOT NULL REFERENCES public.messages(id) ON DELETE CASCADE,
  label TEXT NOT NULL CHECK (char_length(label) BETWEEN 1 AND 200),
  is_done BOOLEAN NOT NULL DEFAULT FALSE,
  updated_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  position SMALLINT NOT NULL DEFAULT 0,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
