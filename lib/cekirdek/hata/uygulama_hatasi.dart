/// Uygulama genelinde kullanılan deterministik hata taksonomisi.
///
/// Kural 5: Hiçbir katman ham `Exception` veya İngilizce sunucu hatası
/// fırlatmaz; tüm hatalar bu 7 tipten birine eşlenir ve kullanıcıya net
/// Türkçe mesaj gösterilir.
sealed class UygulamaHatasi {
  /// [UygulamaHatasi] oluşturur.
  const UygulamaHatasi(this.kullaniciMesaji, {this.teknikDetay});

  /// Kullanıcıya doğrudan gösterilebilecek anlaşılır Türkçe hata mesajı.
  final String kullaniciMesaji;

  /// Yalnızca geliştirme loglarında kullanılacak teknik detay.
  final String? teknikDetay;
}

/// İnternet bağlantısı yokluğu veya sunucu zaman aşımı hatası.
final class AgHatasi extends UygulamaHatasi {
  /// [AgHatasi] oluşturur.
  const AgHatasi([
    super.kullaniciMesaji =
        'İnternet bağlantısı kurulamadı. İşleminiz çevrimdışı kuyruğa alındı.',
    String? teknikDetay,
  ]) : super(teknikDetay: teknikDetay);
}

/// Geçersiz kimlik bilgisi veya süresi dolmuş oturum hatası.
final class KimlikHatasi extends UygulamaHatasi {
  /// [KimlikHatasi] oluşturur.
  const KimlikHatasi([
    super.kullaniciMesaji = 'Oturum doğrulanamadı. Lütfen tekrar giriş yapın.',
    String? teknikDetay,
  ]) : super(teknikDetay: teknikDetay);
}

/// RLS reddi, duyuru modu veya engellenen kullanıcı yetki hatası.
final class YetkiHatasi extends UygulamaHatasi {
  /// [YetkiHatasi] oluşturur.
  const YetkiHatasi([
    super.kullaniciMesaji = 'Bu işlemi gerçekleştirmek için yetkiniz yok.',
    String? teknikDetay,
  ]) : super(teknikDetay: teknikDetay);
}

/// Dosya boyutu, geçersiz MIME, hatalı kullanıcı adı vb. doğrulama hatası.
final class DogrulamaHatasi extends UygulamaHatasi {
  /// [DogrulamaHatasi] oluşturur.
  const DogrulamaHatasi(
    super.kullaniciMesaji, {
    super.teknikDetay,
  });
}

/// AI Tema günlük kotası veya dürtme (ping) bekleme süresi hatası.
final class KotaAsimHatasi extends UygulamaHatasi {
  /// [KotaAsimHatasi] oluşturur.
  const KotaAsimHatasi([
    super.kullaniciMesaji =
        'İşlem sınırına ulaştınız. Lütfen daha sonra tekrar deneyin.',
    String? teknikDetay,
  ]) : super(teknikDetay: teknikDetay);
}

/// Tek seferlik medyanın tekrar açılması veya geçersiz davet kodu çakışması.
final class CakismaHatasi extends UygulamaHatasi {
  /// [CakismaHatasi] oluşturur.
  const CakismaHatasi(
    super.kullaniciMesaji, {
    super.teknikDetay,
  });
}

/// Beklenmeyen sistem veya ayrıştırma hatası.
final class BilinmeyenHata extends UygulamaHatasi {
  /// [BilinmeyenHata] oluşturur.
  const BilinmeyenHata([
    super.kullaniciMesaji = 'Beklenmeyen bir hata oluştu. Lütfen tekrar deneyin.',
    String? teknikDetay,
  ]) : super(teknikDetay: teknikDetay);
}

/// Tüm depo ve kullanım senaryosu metotlarının döndürdüğü tip güvenli sonuç.
///
/// Kural 17: Derin try-catch makarna kodu yerine `Basarili` / `Basarisiz`
/// pattern matching zorunluluğu sağlar.
sealed class Sonuc<T> {
  /// [Sonuc] temel kurucusu.
  const Sonuc();

  /// Sonuç başarılıysa `true` döner.
  bool get basariliMi => this is Basarili<T>;
}

/// İşlem başarıyla tamamlandığında veriyi taşıyan sonuç.
final class Basarili<T> extends Sonuc<T> {
  /// [Basarili] sonuç oluşturur.
  const Basarili(this.veri);

  /// İşlem çıktısı.
  final T veri;
}

/// İşlem hata ile sonuçlandığında [UygulamaHatasi] taşıyan sonuç.
final class Basarisiz<T> extends Sonuc<T> {
  /// [Basarisiz] sonuç oluşturur.
  const Basarisiz(this.hata);

  /// Eşlenmiş Türkçe hata nesnesi.
  final UygulamaHatasi hata;
}
