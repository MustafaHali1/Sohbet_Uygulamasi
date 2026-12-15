-- ============================================================================
-- 0008_avatars_storage.sql
-- Kişi Profil Fotoğrafı (PP) & Grup/Oda Fotoğrafı — Supabase Storage `avatars`
-- ============================================================================

INSERT INTO storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
VALUES (
  'avatars',
  'avatars',
  TRUE,
  5242880,
  ARRAY['image/jpeg', 'image/png', 'image/webp']
)
ON CONFLICT (id) DO UPDATE
  SET public = EXCLUDED.public,
      file_size_limit = EXCLUDED.file_size_limit,
      allowed_mime_types = EXCLUDED.allowed_mime_types;

-- 1. HERKESE AÇIK OKUMA (Public CDN — sohbet listesi & kişi arama hızı)
DROP POLICY IF EXISTS "avatars_public_select" ON storage.objects;
CREATE POLICY "avatars_public_select"
  ON storage.objects FOR SELECT
  TO public
  USING (bucket_id = 'avatars');

-- 2. KİŞİ PP YAZMA / GÜNCELLEME / SİLME (Yalnızca kendi users/{uid}/ klasörü)
DROP POLICY IF EXISTS "avatars_user_insert" ON storage.objects;
CREATE POLICY "avatars_user_insert"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'users'
    AND (storage.foldername(name))[2] = auth.uid()::TEXT
  );

DROP POLICY IF EXISTS "avatars_user_update" ON storage.objects;
CREATE POLICY "avatars_user_update"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'users'
    AND (storage.foldername(name))[2] = auth.uid()::TEXT
  )
  WITH CHECK (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'users'
    AND (storage.foldername(name))[2] = auth.uid()::TEXT
  );

DROP POLICY IF EXISTS "avatars_user_delete" ON storage.objects;
CREATE POLICY "avatars_user_delete"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'users'
    AND (storage.foldername(name))[2] = auth.uid()::TEXT
  );

-- 3. ODA / GRUP PP YAZMA / GÜNCELLEME / SİLME (Yalnızca Kurucu & Yönetici)
DROP POLICY IF EXISTS "avatars_room_admin_insert" ON storage.objects;
CREATE POLICY "avatars_room_admin_insert"
  ON storage.objects FOR INSERT
  TO authenticated
  WITH CHECK (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'rooms'
    AND public.get_room_role(((storage.foldername(name))[2])::UUID) IN ('owner', 'admin')
  );

DROP POLICY IF EXISTS "avatars_room_admin_update" ON storage.objects;
CREATE POLICY "avatars_room_admin_update"
  ON storage.objects FOR UPDATE
  TO authenticated
  USING (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'rooms'
    AND public.get_room_role(((storage.foldername(name))[2])::UUID) IN ('owner', 'admin')
  )
  WITH CHECK (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'rooms'
    AND public.get_room_role(((storage.foldername(name))[2])::UUID) IN ('owner', 'admin')
  );

DROP POLICY IF EXISTS "avatars_room_admin_delete" ON storage.objects;
CREATE POLICY "avatars_room_admin_delete"
  ON storage.objects FOR DELETE
  TO authenticated
  USING (
    bucket_id = 'avatars'
    AND (storage.foldername(name))[1] = 'rooms'
    AND public.get_room_role(((storage.foldername(name))[2])::UUID) IN ('owner', 'admin')
  );
