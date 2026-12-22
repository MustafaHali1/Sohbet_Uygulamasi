import 'package:flutter/material.dart';

/// Uygulama arka planında çizilecek vektörel desen türü.
enum FormaDesenTipi {
  /// Düz renk zemin (Light / Dark / AMOLED).
  duz,

  /// Dikey çubuklu forma deseni (FC Barcelona, Fenerbahçe, Beşiktaş, Trabzonspor).
  dikeyCubuklu,

  /// İki yarılı parçalı forma deseni (Galatasaray).
  parcali,

  /// İnci beyazı / kraliyet altın şeritli forma deseni (Real Madrid).
  kraliyetAltinSerit,

  /// Kareli (damalı) forma deseni (ör. Kareli FC Barcelona).
  kareli,

  /// Çapraz (diyagonal) şeritli forma deseni.
  caprazCubuklu,
}

/// Uygulamanın tek kaynak renk ve tema token modeli.
///
/// Kural 3 (Sıfır Hardcode Renk): Hiçbir widget içinde sabit `Colors.*` veya
/// `Color(0xFF...)` yazılmaz; tüm ekranlar `context.tokenlar.<alan>` kullanır.
@immutable
class UygulamaRenkTokenlari extends ThemeExtension<UygulamaRenkTokenlari> {
  /// [UygulamaRenkTokenlari] oluşturur.
  const UygulamaRenkTokenlari({
    required this.kimlik,
    required this.ad,
    required this.parlaklik,
    required this.desenTipi,
    required this.camModuMu,
    required this.zemin,
    required this.yuzey,
    required this.gelenBalon,
    required this.gidenBalon,
    required this.anaVurgu,
    required this.ikincilVurgu,
    required this.rozetVurgu,
    required this.anaMetin,
    required this.ikincilMetin,
    required this.gidenBalonMetin,
    required this.vurguUstuMetin,
    required this.inceKenarlik,
    this.formaBirinciRenk,
    this.formaIkinciRenk,
    this.arkaPlanGorselUrl,
    Color? yukseltilmis,
  }) : _yukseltilmis = yukseltilmis;

  /// Tema paketinin benzersiz teknik kimliği (ör. `obsidian_slate`, `barca`).
  final String kimlik;

  /// Ayarlarda gösterilen Türkçe tema adı.
  final String ad;

  /// Material parlaklık modu (Light / Dark).
  final Brightness parlaklik;

  /// Arka plan forma desen türü.
  final FormaDesenTipi desenTipi;

  /// Takım modlarında yarı saydam buzlu cam balonların aktif olup olmadığı.
  final bool camModuMu;

  /// Ana ekran ve sohbet arka plan rengi (`bgCanvas`).
  final Color zemin;

  /// Üst bar, alt giriş çubuğu ve kart yüzeyi (`bgSurface`).
  final Color yuzey;

  /// Karşıdan gelen mesaj balonu rengi (`bubbleIncoming`).
  final Color gelenBalon;

  /// Kullanıcının gönderdiği mesaj balonu rengi (`bubbleOutgoing`).
  final Color gidenBalon;

  /// Ana aksiyon butonu ve link rengi (`accentPrimary`).
  final Color anaVurgu;

  /// Okunmamış sayaç, aktif sekme ve etiket rengi (`accentSecondary`).
  final Color ikincilVurgu;

  /// Streak, yıldız ve oda seviye rozeti rengi (`accentHighlight`).
  final Color rozetVurgu;

  /// Başlık ve ana sohbet metni rengi (`textPrimary`).
  final Color anaMetin;

  /// Zaman damgası, alt bilgi ve pasif ikon rengi (`textSecondary`).
  final Color ikincilMetin;

  /// Giden balon içi otomatik kontrastlı metin rengi (`textOnOutgoing`).
  final Color gidenBalonMetin;

  /// Ana vurgu butonu içi otomatik kontrastlı metin rengi (`textOnAccent`).
  final Color vurguUstuMetin;

  /// 1px ince ayırıcı ve kart kenarlık rengi (`borderSubtle`).
  final Color inceKenarlik;

  /// Forma deseninin birincil çizgi/parça rengi (yalnızca takım modlarında).
  final Color? formaBirinciRenk;

  /// Forma deseninin ikincil çizgi/parça rengi (yalnızca takım modlarında).
  final Color? formaIkinciRenk;

  /// AI tarafından üretilen veya galeriden seçilen arka plan fotoğrafı URL/yolu.
  final String? arkaPlanGorselUrl;

  final Color? _yukseltilmis;

  /// Ana arka plan takma adı.
  Color get arkaPlan => zemin;

  /// Yükseltilmiş kart/çip yüzeyi takma adı (`bg_elevated`).
  Color get yukseltilmisYuzey => _yukseltilmis ?? gelenBalon;

  /// Çevrimiçi durum ve başarı semantik rengi (`brand_primary`).
  Color get cevrimiciYesil => const Color(0xFF13854E);

  /// Basılı durum ve koyu vurgu rengi (`brand_primary_hover`).
  Color get basilmisVurgu => const Color(0xFF0E6A3D);

  /// Hata, silme, engelleme ve streak vurgusu (`brand_accent`).
  Color get hataKirmizi => const Color(0xFFD62839);

  /// Çift tik okundu semantik rengi (`tick_read`).
  Color get okunduMavi => parlaklik == Brightness.light
      ? const Color(0xFF0284C7)
      : const Color(0xFF38BDF8);

  @override
  UygulamaRenkTokenlari copyWith({
    String? kimlik,
    String? ad,
    Brightness? parlaklik,
    FormaDesenTipi? desenTipi,
    bool? camModuMu,
    Color? zemin,
    Color? yuzey,
    Color? gelenBalon,
    Color? gidenBalon,
    Color? anaVurgu,
    Color? ikincilVurgu,
    Color? rozetVurgu,
    Color? anaMetin,
    Color? ikincilMetin,
    Color? gidenBalonMetin,
    Color? vurguUstuMetin,
    Color? inceKenarlik,
    Color? formaBirinciRenk,
    Color? formaIkinciRenk,
    String? arkaPlanGorselUrl,
  }) {
    return UygulamaRenkTokenlari(
      kimlik: kimlik ?? this.kimlik,
      ad: ad ?? this.ad,
      parlaklik: parlaklik ?? this.parlaklik,
      desenTipi: desenTipi ?? this.desenTipi,
      camModuMu: camModuMu ?? this.camModuMu,
      zemin: zemin ?? this.zemin,
      yuzey: yuzey ?? this.yuzey,
      gelenBalon: gelenBalon ?? this.gelenBalon,
      gidenBalon: gidenBalon ?? this.gidenBalon,
      anaVurgu: anaVurgu ?? this.anaVurgu,
      ikincilVurgu: ikincilVurgu ?? this.ikincilVurgu,
      rozetVurgu: rozetVurgu ?? this.rozetVurgu,
      anaMetin: anaMetin ?? this.anaMetin,
      ikincilMetin: ikincilMetin ?? this.ikincilMetin,
      gidenBalonMetin: gidenBalonMetin ?? this.gidenBalonMetin,
      vurguUstuMetin: vurguUstuMetin ?? this.vurguUstuMetin,
      inceKenarlik: inceKenarlik ?? this.inceKenarlik,
      formaBirinciRenk: formaBirinciRenk ?? this.formaBirinciRenk,
      formaIkinciRenk: formaIkinciRenk ?? this.formaIkinciRenk,
      arkaPlanGorselUrl: arkaPlanGorselUrl ?? this.arkaPlanGorselUrl,
    );
  }

  @override
  UygulamaRenkTokenlari lerp(
    covariant ThemeExtension<UygulamaRenkTokenlari>? other,
    double t,
  ) {
    if (other is! UygulamaRenkTokenlari) return this;
    return UygulamaRenkTokenlari(
      kimlik: t < 0.5 ? kimlik : other.kimlik,
      ad: t < 0.5 ? ad : other.ad,
      parlaklik: t < 0.5 ? parlaklik : other.parlaklik,
      desenTipi: t < 0.5 ? desenTipi : other.desenTipi,
      camModuMu: t < 0.5 ? camModuMu : other.camModuMu,
      zemin: Color.lerp(zemin, other.zemin, t) ?? zemin,
      yuzey: Color.lerp(yuzey, other.yuzey, t) ?? yuzey,
      gelenBalon: Color.lerp(gelenBalon, other.gelenBalon, t) ?? gelenBalon,
      gidenBalon: Color.lerp(gidenBalon, other.gidenBalon, t) ?? gidenBalon,
      anaVurgu: Color.lerp(anaVurgu, other.anaVurgu, t) ?? anaVurgu,
      ikincilVurgu:
          Color.lerp(ikincilVurgu, other.ikincilVurgu, t) ?? ikincilVurgu,
      rozetVurgu: Color.lerp(rozetVurgu, other.rozetVurgu, t) ?? rozetVurgu,
      anaMetin: Color.lerp(anaMetin, other.anaMetin, t) ?? anaMetin,
      ikincilMetin:
          Color.lerp(ikincilMetin, other.ikincilMetin, t) ?? ikincilMetin,
      gidenBalonMetin: Color.lerp(gidenBalonMetin, other.gidenBalonMetin, t) ??
          gidenBalonMetin,
      vurguUstuMetin:
          Color.lerp(vurguUstuMetin, other.vurguUstuMetin, t) ?? vurguUstuMetin,
      inceKenarlik:
          Color.lerp(inceKenarlik, other.inceKenarlik, t) ?? inceKenarlik,
      formaBirinciRenk: Color.lerp(formaBirinciRenk, other.formaBirinciRenk, t),
      formaIkinciRenk: Color.lerp(formaIkinciRenk, other.formaIkinciRenk, t),
      arkaPlanGorselUrl: t < 0.5 ? arkaPlanGorselUrl : other.arkaPlanGorselUrl,
    );
  }
}

/// Widget ağacından [UygulamaRenkTokenlari] erişimi için kısa eklenti.
extension TemaTokenEklentisi on BuildContext {
  /// Aktif temanın renk ve desen tokenlarını döndürür.
  UygulamaRenkTokenlari get tokenlar =>
      Theme.of(this).extension<UygulamaRenkTokenlari>()!;
}
