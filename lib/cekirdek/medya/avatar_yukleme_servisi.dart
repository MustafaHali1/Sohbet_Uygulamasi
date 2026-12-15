import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Kişi PP (`users/{uid}/avatar.jpg`) ve Grup/Oda PP (`rooms/{roomId}/avatar.jpg`)
/// görsellerini 512×512 JPEG (%82) olarak sıkıştırıp Supabase `avatars` kovasına
/// yükleyen ve kaldıran merkezi servis.
class AvatarYuklemeServisi {
  /// [AvatarYuklemeServisi] oluşturur.
  const AvatarYuklemeServisi(this._istemci);

  final SupabaseClient _istemci;
  static const _kova = 'avatars';
  static const _azamiBoyutBayt = 5 * 1024 * 1024; // 5 MB

  /// Giriş yapmış kullanıcının profil fotoğrafını sıkıştırıp yükler ve
  /// `profiles.avatar_url` alanını önbellek kırıcı `?v=<ms>` ile günceller.
  Future<Sonuc<String>> kisiAvatariYukle(File kaynakDosya) async {
    final uid = _istemci.auth.currentUser?.id;
    if (uid == null) return const Basarisiz(KimlikHatasi());

    try {
      final hazir = await _sikistir(kaynakDosya);
      final yol = 'users/$uid/avatar.jpg';
      await _istemci.storage.from(_kova).upload(
            yol,
            hazir,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: true,
            ),
          );

      final genelUrl =
          '${_istemci.storage.from(_kova).getPublicUrl(yol)}?v=${DateTime.now().millisecondsSinceEpoch}';
      await _istemci.from('profiles').update({
        'avatar_url': genelUrl,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', uid);

      return Basarili(genelUrl);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Giriş yapmış kullanıcının profil fotoğrafını Storage ve `profiles` tablosundan kaldırır.
  Future<Sonuc<void>> kisiAvatariniKaldir() async {
    final uid = _istemci.auth.currentUser?.id;
    if (uid == null) return const Basarisiz(KimlikHatasi());

    try {
      await _istemci.storage.from(_kova).remove(['users/$uid/avatar.jpg']);
      await _istemci.from('profiles').update({
        'avatar_url': null,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', uid);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Grup/Oda fotoğrafını (yalnızca sahip/yönetici) sıkıştırıp yükler ve
  /// `rooms.avatar_url` sütununu günceller.
  Future<Sonuc<String>> odaAvatariYukle({
    required String odaId,
    required File kaynakDosya,
  }) async {
    try {
      final hazir = await _sikistir(kaynakDosya);
      final yol = 'rooms/$odaId/avatar.jpg';
      await _istemci.storage.from(_kova).upload(
            yol,
            hazir,
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: true,
            ),
          );

      final genelUrl =
          '${_istemci.storage.from(_kova).getPublicUrl(yol)}?v=${DateTime.now().millisecondsSinceEpoch}';
      await _istemci.from('rooms').update({
        'avatar_url': genelUrl,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', odaId);

      return Basarili(genelUrl);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  /// Grup/Oda fotoğrafını kaldırır (yalnızca sahip/yönetici).
  Future<Sonuc<void>> odaAvatariniKaldir(String odaId) async {
    try {
      await _istemci.storage.from(_kova).remove(['rooms/$odaId/avatar.jpg']);
      await _istemci.from('rooms').update({
        'avatar_url': null,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }).eq('id', odaId);
      return const Basarili(null);
    } on Object catch (e) {
      return Basarisiz(SupabaseHataEsleyici.esle(e));
    }
  }

  Future<File> _sikistir(File kaynak) async {
    final gecici = await getTemporaryDirectory();
    final hedefYol = p.join(
      gecici.path,
      'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    final sonuc = await FlutterImageCompress.compressAndGetFile(
      kaynak.absolute.path,
      hedefYol,
      minWidth: 512,
      minHeight: 512,
      quality: 82,
    );
    final cikti = sonuc != null ? File(sonuc.path) : kaynak;
    if (await cikti.length() > _azamiBoyutBayt) {
      throw const DogrulamaHatasi('Avatar görseli 5 MB sınırını aşıyor.');
    }
    return cikti;
  }
}
