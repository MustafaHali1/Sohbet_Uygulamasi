import 'dart:io';

import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Tüm Supabase (`AuthException`, `PostgrestException`, `StorageException`) ve
/// ağ istisnalarını deterministik 7 Türkçe [UygulamaHatasi] tipine eşler.
///
/// Kural 5: Hiçbir ekran veya servis ham İngilizce sunucu hatası görmez.
abstract final class SupabaseHataEsleyici {
  /// Yakalanan herhangi bir hatayı kullanıcı dostu [UygulamaHatasi]'na çevirir.
  static UygulamaHatasi esle(Object hata) {
    if (hata is UygulamaHatasi) return hata;

    if (hata is SocketException) {
      return AgHatasi(
        'İnternet bağlantısı kurulamadı. Lütfen ağınızı kontrol edin.',
        hata.message,
      );
    }

    if (hata is AuthException) {
      return _authHatasiEsle(hata);
    }

    if (hata is PostgrestException) {
      return _postgrestHatasiEsle(hata);
    }

    if (hata is StorageException) {
      return _storageHatasiEsle(hata);
    }

    return BilinmeyenHata(
      'İşlem sırasında beklenmeyen bir hata oluştu.',
      hata.toString(),
    );
  }

  static UygulamaHatasi _authHatasiEsle(AuthException hata) {
    final mesaj = hata.message.toLowerCase();
    if (mesaj.contains('invalid login credentials')) {
      return KimlikHatasi('E-posta veya parola hatalı.', hata.message);
    }
    if (mesaj.contains('already registered')) {
      return CakismaHatasi(
        'Bu e-posta adresi ile zaten kayıtlı bir hesap var.',
        teknikDetay: hata.message,
      );
    }
    if (mesaj.contains('email not confirmed')) {
      return KimlikHatasi(
        'Lütfen önce e-posta adresinize gönderilen doğrulama linkine tıklayın.',
        hata.message,
      );
    }
    if (hata.statusCode == '429') {
      return KotaAsimHatasi(
        'Çok fazla deneme yapıldı. Lütfen birkaç dakika sonra tekrar deneyin.',
        hata.message,
      );
    }
    return KimlikHatasi('Kimlik doğrulama başarısız oldu.', hata.message);
  }

  static UygulamaHatasi _postgrestHatasiEsle(PostgrestException hata) {
    final kod = hata.code ?? '';
    final mesaj = hata.message;

    // PostgreSQL RLS / yetki ihlali
    if (kod == '42501') {
      return YetkiHatasi(
        'Bu işlem için oda veya kayıt yetkiniz bulunmuyor.',
        mesaj,
      );
    }
    // Benzersizlik (UNIQUE) ihlali (@username, telefon vb.)
    if (kod == '23505') {
      return CakismaHatasi(
        'Bu kullanıcı adı, telefon numarası veya kayıt zaten kullanılıyor.',
        teknikDetay: mesaj,
      );
    }
    // CHECK kısıt ihlali (boyut, karakter uzunluğu vb.)
    if (kod == '23514') {
      return DogrulamaHatasi(
        'Girilen veri izin verilen biçim veya sınırların dışında.',
        teknikDetay: mesaj,
      );
    }
    // Kendi Türkçe RPC RAISE EXCEPTION mesajlarımızı koru
    if (kod == 'P0001' && mesaj.isNotEmpty) {
      return CakismaHatasi(mesaj, teknikDetay: kod);
    }
    return BilinmeyenHata('Veritabanı işlemi tamamlanamadı.', mesaj);
  }

  static UygulamaHatasi _storageHatasiEsle(StorageException hata) {
    if (hata.statusCode == '403') {
      return YetkiHatasi('Bu dosyaya erişim yetkiniz yok.', hata.message);
    }
    if (hata.statusCode == '413') {
      return DogrulamaHatasi(
        'Dosya boyutu 50 MB sınırını aşıyor.',
        teknikDetay: hata.message,
      );
    }
    return AgHatasi('Dosya sunucusuna erişilemedi.', hata.message);
  }
}
