import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hazir_temalar.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/kontrast_koruyucu.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Kullanıcının kişisel uygulama temasını (Light / Dark / AMOLED / Takım / AI)
/// yöneten Riverpod durum denetleyicisi.
///
/// Kural (Kişisel vs. Paylaşımlı): Burada seçilen tema yalnızca kullanıcının
/// kendi cihazında uygulamanın tüm sayfalarına uygulanır; diğer üyeler görmez.
class TemaDenetleyici extends Notifier<UygulamaRenkTokenlari> {
  static const _temaDepoAnahtari = 'secili_tema_kimligi';
  static const _depo = GuvenliDepo();

  @override
  UygulamaRenkTokenlari build() => HazirTemalar.karanlik;

  /// Uygulama açılışında cihazda kayıtlı son temayı otomatik geri yükler.
  Future<void> kayitliTemayiYukle() async {
    try {
      final kayitli = await _depo.oku(_temaDepoAnahtari);
      if (kayitli != null && kayitli.isNotEmpty) {
        state = HazirTemalar.kimlikleBul(kayitli);
      }
    } on Object {
      // Test veya depolama erişilemezse varsayılan tema korunur
    }
  }

  /// Hazır temalardan birini kimliğine göre anında uygular ve cihaza kaydeder.
  void hazirTemaSec(String temaKimligi) {
    state = HazirTemalar.kimlikleBul(temaKimligi);
    _depo.yaz(_temaDepoAnahtari, temaKimligi).ignore();
  }

  /// AI Tema Stüdyosu'ndan (Gemini Structured JSON) gelen ham renk setini
  /// [KontrastKoruyucu] süzgecinden geçirerek güvenle uygular.
  void aiTemasiUygula(Map<String, dynamic> aiJson, {required String ad}) {
    final tokens = (aiJson['tokens'] as Map<String, dynamic>?) ?? const {};
    final desenMetin = (aiJson['pattern'] as String?) ?? 'solid';
    final camModu = (aiJson['is_glass_mode'] as bool?) ?? false;

    final desen = switch (desenMetin) {
      'verticalStripes' => FormaDesenTipi.dikeyCubuklu,
      'splitHalves' => FormaDesenTipi.parcali,
      'royalGoldTrim' => FormaDesenTipi.kraliyetAltinSerit,
      'checkerboard' => FormaDesenTipi.kareli,
      'diagonalStripes' => FormaDesenTipi.caprazCubuklu,
      _ => FormaDesenTipi.duz,
    };

    final arkaPlanUrl = aiJson['wallpaper_url'] as String?;

    final zemin = _hextenRenk(tokens['bgCanvas'], HazirTemalar.karanlik.zemin);
    final parlaklik = KontrastKoruyucu.bagilParlaklik(zemin) > 0.5
        ? Brightness.light
        : Brightness.dark;

    final ham = UygulamaRenkTokenlari(
      kimlik: 'ai_ozel_${DateTime.now().millisecondsSinceEpoch}',
      ad: ad,
      parlaklik: parlaklik,
      desenTipi: desen,
      camModuMu: camModu,
      zemin: zemin,
      yuzey: _hextenRenk(tokens['bgSurface'], HazirTemalar.karanlik.yuzey),
      gelenBalon: _hextenRenk(
        tokens['bubbleIncoming'],
        HazirTemalar.karanlik.gelenBalon,
      ),
      gidenBalon: _hextenRenk(
        tokens['bubbleOutgoing'],
        HazirTemalar.karanlik.gidenBalon,
      ),
      anaVurgu:
          _hextenRenk(tokens['accentPrimary'], HazirTemalar.karanlik.anaVurgu),
      ikincilVurgu: _hextenRenk(
        tokens['accentSecondary'],
        HazirTemalar.karanlik.ikincilVurgu,
      ),
      rozetVurgu: _hextenRenk(
        tokens['accentHighlight'],
        HazirTemalar.karanlik.rozetVurgu,
      ),
      anaMetin:
          _hextenRenk(tokens['textPrimary'], HazirTemalar.karanlik.anaMetin),
      ikincilMetin: _hextenRenk(
        tokens['textSecondary'],
        HazirTemalar.karanlik.ikincilMetin,
      ),
      gidenBalonMetin: const Color(0xFFFFFFFF),
      vurguUstuMetin: const Color(0xFFFFFFFF),
      inceKenarlik: _hextenRenk(
        tokens['borderSubtle'],
        HazirTemalar.karanlik.inceKenarlik,
      ),
      formaBirinciRenk: _hextenRenkNullable(aiJson['stripe_primary']),
      formaIkinciRenk: _hextenRenkNullable(aiJson['stripe_secondary']),
      arkaPlanGorselUrl:
          (arkaPlanUrl != null && arkaPlanUrl.isNotEmpty) ? arkaPlanUrl : null,
    );

    // WCAG 2.1 kontrast koruyucusu: okunmayan AI teması matematiksel olarak imkansız
    state = KontrastKoruyucu.guvenliHaleGetir(ham);
  }

  /// Kullanıcının telefon galerisinden seçtiği fotoğrafı anında kişisel arka plan
  /// duvar kağıdı olarak uygular.
  void galeridenArkaPlanUygula(String dosyaYolu) {
    state = state.copyWith(
      ad: 'Özel Fotoğraf Teması',
      desenTipi: FormaDesenTipi.duz,
      arkaPlanGorselUrl: dosyaYolu,
    );
  }

  /// Aktif tokenlardan Material 3 [ThemeData] üretir.
  static ThemeData materialTemaUret(UygulamaRenkTokenlari t) {
    return ThemeData(
      useMaterial3: true,
      brightness: t.parlaklik,
      scaffoldBackgroundColor: t.zemin,
      colorScheme: ColorScheme.fromSeed(
        seedColor: t.anaVurgu,
        brightness: t.parlaklik,
        surface: t.yuzey,
      ),
      extensions: [t],
    );
  }

  static Color _hextenRenk(Object? deger, Color varsayilan) {
    return _hextenRenkNullable(deger) ?? varsayilan;
  }

  static Color? _hextenRenkNullable(Object? deger) {
    if (deger is! String) return null;
    final temiz = deger.replaceAll('#', '').trim();
    if (temiz.length != 6 && temiz.length != 8) return null;
    final hex = temiz.length == 6 ? 'FF$temiz' : temiz;
    final parsed = int.tryParse(hex, radix: 16);
    return parsed != null ? Color(parsed) : null;
  }
}

/// Global kişisel tema sağlayıcısı.
final temaDenetleyiciProvider =
    NotifierProvider<TemaDenetleyici, UygulamaRenkTokenlari>(
  TemaDenetleyici.new,
);
