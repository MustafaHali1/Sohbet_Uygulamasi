/// Uygulamanın GoRouter sabit rota yolları (Bölüm 8.1).
abstract final class UygulamaRotalari {
  static const String acilis = '/splash';
  static const String giris = '/auth/login';
  static const String kayit = '/auth/register';
  static const String sifreSifirla = '/auth/forgot';
  static const String kilit = '/lock';
  static const String anaSayfa = '/home';
  static const String yeniOda = '/rooms/new';
  static const String istekler = '/requests';
  static const String ayarlar = '/settings';
  static const String temaStudyosu = '/settings/theme-studio';

  /// Bir sohbet odasının derin bağlantı yolunu üretir.
  static String oda(String odaId, {String? mesajId}) {
    if (mesajId == null || mesajId.isEmpty) return '/rooms/$odaId';
    return '/rooms/$odaId?msg=$mesajId';
  }
}

/// Katman 2: GoRouter 5-adımlı deterministik `redirect` karar fonksiyonu.
///
/// Saf Dart fonksiyonu olarak ayrıştırılmıştır; böylece tüm yönlendirme,
/// biyometrik kilit ve FCM Deep Link senaryoları %100 birim testiyle
/// doğrulanabilir.
String? yonlendirmeKarariVer({
  required String hedefYol,
  required bool oturumYukleniyorMu,
  required bool oturumAcikMi,
  required bool biyometrikKilitAktifMi,
  required bool uygulamaKilitliMi,
}) {
  // 1. Oturum başlangıç kontrolü sürüyorsa Splash'te bekle
  if (oturumYukleniyorMu) {
    return hedefYol == UygulamaRotalari.acilis ? null : UygulamaRotalari.acilis;
  }

  final authYoluMu = hedefYol.startsWith('/auth/');

  // 2. Oturum yoksa yalnızca auth yollarına izin ver; hedefi ?next= olarak sakla
  if (!oturumAcikMi) {
    if (authYoluMu) return null;
    final saklanan = hedefYol == UygulamaRotalari.acilis
        ? ''
        : '?next=${Uri.encodeComponent(hedefYol)}';
    return '${UygulamaRotalari.giris}$saklanan';
  }

  // 3. Oturum açık ama biyometrik kilit devredeyse /lock ekranına yönlendir
  if (biyometrikKilitAktifMi && uygulamaKilitliMi) {
    if (hedefYol.startsWith(UygulamaRotalari.kilit)) return null;
    final saklanan = hedefYol == UygulamaRotalari.acilis
        ? ''
        : '?next=${Uri.encodeComponent(hedefYol)}';
    return '${UygulamaRotalari.kilit}$saklanan';
  }

  // 4. Oturum açık ve kilit açıldıysa auth/splash/lock yollarından ana sayfaya geç
  if (authYoluMu ||
      hedefYol == UygulamaRotalari.acilis ||
      hedefYol.startsWith(UygulamaRotalari.kilit)) {
    return UygulamaRotalari.anaSayfa;
  }

  // 5. Hedef rotaya izin ver
  return null;
}
