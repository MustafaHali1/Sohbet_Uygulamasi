/// Uygulamanın derleme anında `--dart-define-from-file=env.json` ile aldığı
/// güvenli istemci yapılandırma değerlerini tutar.
///
/// Kural 7: Gizli sunucu anahtarları (`GEMINI_API_KEY`, `FCM_PRIVATE_KEY`,
/// `service_role`) kesinlikle burada bulunmaz.
abstract final class OrtamDegiskenleri {
  /// Supabase proje adresi.
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  /// RLS ile korunan istemci anonim anahtarı.
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  /// Bulut yapılandırmasının eksiksiz verilip verilmediğini döndürür.
  static bool get bulutYapilandirildiMi =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}

/// Uygulama genelindeki teknik sabitler ve güvenlik sınırları.
abstract final class UygulamaSinirlari {
  /// Tek bir dosya eki için izin verilen en yüksek boyut: 500 MB (Cloudflare R2).
  static const int azamiDosyaBoyutuBayt = 524288000;

  /// TUS parçalı yükleme parça boyutu: 6 MB (Supabase Storage standardı).
  static const int tusParcaBoyutuBayt = 6291456;

  /// Yerel gizli medya önbelleği üst sınırı: 500 MB (LRU temizliği).
  static const int azamiYerelOnbellekBayt = 524288000;

  /// Mesaj listesinde sayfa başına çekilecek kayıt adedi.
  static const int mesajSayfaBoyutu = 30;

  /// Sesli mesaj en uzun kayıt süresi (saniye): 5 dakika.
  static const int azamiSesliMesajSaniye = 300;

  /// Dairesel görüntülü mesaj en uzun kayıt süresi (saniye): 60 saniye.
  static const int azamiVideoNotuSaniye = 60;

  /// AI Tema Stüdyosu günlük üretim kotası.
  static const int gunlukAiTemaLimiti = 5;
}
