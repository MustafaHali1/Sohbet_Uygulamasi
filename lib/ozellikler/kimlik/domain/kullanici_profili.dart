import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';

/// Kayıtlı kullanıcı profili varlık modeli (%100 saf Dart — Domain katmanı).
class KullaniciProfili {
  /// [KullaniciProfili] oluşturur.
  const KullaniciProfili({
    required this.id,
    required this.kullaniciAdi,
    required this.gorunenAd,
    this.telefonE164,
    this.avatarUrl,
    this.biyografi = '',
    this.durumMetni,
    this.durumBitisZamani,
    this.sonGorulme,
  });

  /// Benzersiz kullanıcı UUID kimliği.
  final String id;

  /// Benzersiz `@username` değeri.
  final String kullaniciAdi;

  /// Ekranda görünen ad soyad.
  final String gorunenAd;

  /// Gizlilik ayarına tabi E.164 telefon numarası.
  final String? telefonE164;

  /// Profil fotoğrafı adresi.
  final String? avatarUrl;

  /// Kısa biyografi metni.
  final String biyografi;

  /// Kullanıcının aktif süreli durumu.
  final String? durumMetni;

  /// Süreli durumun otomatik silineceği zaman.
  final DateTime? durumBitisZamani;

  /// Son görülme zaman damgası.
  final DateTime? sonGorulme;
}

/// Kimlik doğrulama ve oturum işlemleri depo sözleşmesi (Domain katmanı).
abstract interface class KimlikDeposu {
  /// Mevcut oturum açmış kullanıcı profilini döndürür (yoksa null).
  Future<Sonuc<KullaniciProfili?>> aktifKullaniciyiGetir();

  /// E-posta ve parola ile giriş yapar.
  Future<Sonuc<KullaniciProfili>> girisYap({
    required String eposta,
    required String parola,
  });

  /// E-posta, parola, benzersiz `@username`, görünen ad ve opsiyonel telefon
  /// ile yeni kayıt oluşturur.
  Future<Sonuc<KullaniciProfili>> kayitOl({
    required String eposta,
    required String parola,
    required String kullaniciAdi,
    required String gorunenAd,
    String? telefonE164,
  });

  /// Şifre sıfırlama bağlantısı gönderir.
  Future<Sonuc<void>> sifreSifirlamaGonder(String eposta);

  /// Güvenli çıkış: FCM token silme + Drift temizliği + oturumu kapatma.
  Future<Sonuc<void>> guvenliCikisYap();
}
