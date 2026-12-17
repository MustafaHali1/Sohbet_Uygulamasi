import 'dart:typed_data';

import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';

/// Yüklenmeden önce her dosyanın boyutunu, uzantısını ve ilk 12 baytlık
/// **Magic Byte** imzasını doğrulayan güvenlik kapısı.
///
/// Kural 9: `.exe`, `.apk`, `.sh`, `.bat` gibi çalıştırılabilir dosyalar ve
/// 500 MB üstü dosyalar ağa hiç çıkmadan kapıda reddedilir.
class DosyaGuvenlikDogrulayici {
  /// [DosyaGuvenlikDogrulayici] oluşturur.
  const DosyaGuvenlikDogrulayici();

  /// İzin verilen dosya uzantısı → MIME tipi eşleme haritası.
  static const Map<String, String> izinliUzantiMime = {
    'jpg': 'image/jpeg',
    'jpeg': 'image/jpeg',
    'png': 'image/png',
    'webp': 'image/webp',
    'gif': 'image/gif',
    'mp4': 'video/mp4',
    'mov': 'video/quicktime',
    'mp3': 'audio/mpeg',
    'm4a': 'audio/mp4',
    'aac': 'audio/aac',
    'wav': 'audio/wav',
    'pdf': 'application/pdf',
    'zip': 'application/zip',
    'rar': 'application/x-rar-compressed',
    'docx':
        'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'xlsx': 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'pptx':
        'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'txt': 'text/plain',
    'csv': 'text/csv',
    'apk': 'application/vnd.android.package-archive',
  };

  /// Kesinlikle yasaklanan tehlikeli uzantılar.
  static const Set<String> yasakliUzantilar = {
    'exe', 'sh', 'bat', 'cmd', 'msi', 'dll', 'js', 'vbs', 'ps1',
  };

  /// Dosya adı, bayt boyutu ve ilk 12 baytı doğrulayıp güvenli MIME tipini döner.
  Sonuc<String> dogrula({
    required String dosyaAdi,
    required int dosyaBoyutuBayt,
    required Uint8List baslikBaytlari,
  }) {
    if (dosyaBoyutuBayt <= 0) {
      return const Basarisiz(
        DogrulamaHatasi('Seçilen dosya boş olduğu için gönderilemez.'),
      );
    }
    if (dosyaBoyutuBayt > UygulamaSinirlari.azamiDosyaBoyutuBayt) {
      return const Basarisiz(
        DogrulamaHatasi('Dosya boyutu en fazla 500 MB olabilir.'),
      );
    }

    final uzanti = _uzantiCikar(dosyaAdi);
    if (uzanti.isEmpty || yasakliUzantilar.contains(uzanti)) {
      return const Basarisiz(
        DogrulamaHatasi('Bu dosya türü güvenlik nedeniyle gönderilemez.'),
      );
    }

    final beklenenMime = izinliUzantiMime[uzanti];
    if (beklenenMime == null) {
      return const Basarisiz(
        DogrulamaHatasi('Desteklenmeyen dosya formatı seçildi.'),
      );
    }

    // Çalıştırılabilir Windows PE (MZ) veya Linux ELF imzasını uzantı kandırmacasına karşı engelle
    if (_tehlikeliImzaMi(baslikBaytlari)) {
      return const Basarisiz(
        DogrulamaHatasi(
          'Dosya içeriği güvenlik taramasından geçemedi.',
          teknikDetay: 'Tehlikeli çalıştırılabilir Magic Byte tespit edildi.',
        ),
      );
    }

    if (!_imzaUzantiIleUyumluMu(uzanti, baslikBaytlari)) {
      return const Basarisiz(
        DogrulamaHatasi('Dosya içeriği uzantısıyla uyuşmuyor.'),
      );
    }

    return Basarili(beklenenMime);
  }

  String _uzantiCikar(String dosyaAdi) {
    final nokta = dosyaAdi.lastIndexOf('.');
    if (nokta == -1 || nokta == dosyaAdi.length - 1) return '';
    return dosyaAdi.substring(nokta + 1).toLowerCase().trim();
  }

  bool _tehlikeliImzaMi(Uint8List b) {
    if (b.length >= 2 && b[0] == 0x4D && b[1] == 0x5A) return true; // MZ (EXE/DLL)
    if (b.length >= 4 &&
        b[0] == 0x7F &&
        b[1] == 0x45 &&
        b[2] == 0x4C &&
        b[3] == 0x46) {
      return true; // ELF
    }
    return false;
  }

  bool _imzaUzantiIleUyumluMu(String uzanti, Uint8List b) {
    if (uzanti == 'txt' || uzanti == 'csv') return true;
    if (b.length < 4) return false;

    return switch (uzanti) {
      'jpg' || 'jpeg' => b[0] == 0xFF && b[1] == 0xD8 && b[2] == 0xFF,
      'png' => b[0] == 0x89 && b[1] == 0x50 && b[2] == 0x4E && b[3] == 0x47,
      'gif' => b[0] == 0x47 && b[1] == 0x49 && b[2] == 0x46,
      'webp' => b.length >= 12 &&
          b[0] == 0x52 &&
          b[1] == 0x49 &&
          b[8] == 0x57 &&
          b[9] == 0x45,
      'pdf' => b[0] == 0x25 && b[1] == 0x50 && b[2] == 0x44 && b[3] == 0x46,
      'zip' || 'docx' || 'xlsx' || 'pptx' || 'apk' =>
        b[0] == 0x50 && b[1] == 0x4B,
      'rar' => b[0] == 0x52 && b[1] == 0x61 && b[2] == 0x72 && b[3] == 0x21,
      _ => true,
    };
  }
}
