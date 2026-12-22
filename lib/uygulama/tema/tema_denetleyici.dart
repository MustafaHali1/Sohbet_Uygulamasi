import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hazir_temalar.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/kontrast_koruyucu.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// `main()` içinde `runApp` öncesi okunan başlangıç teması.
final baslangicTemasiProvider = Provider<UygulamaRenkTokenlari>(
  (ref) => HazirTemalar.karanlik,
);

/// Uygulama açılışında Keystore bağımsız sandbox dosyasından son temayı okur.
Future<UygulamaRenkTokenlari> kayitliTemayiDosyadanOku() async {
  try {
    final dizin = await getApplicationSupportDirectory();
    final dosya = File(p.join(dizin.path, 'selected_theme.json'));
    if (!dosya.existsSync()) return HazirTemalar.karanlik;
    final ham = (await dosya.readAsString()).trim();
    if (ham.isEmpty) return HazirTemalar.karanlik;

    final harita = jsonDecode(ham) as Map<String, dynamic>;
    final tur = harita['tur'] as String?;
    if (tur == 'ai') {
      final aiJson = (harita['ai_json'] as Map<String, dynamic>?) ?? const {};
      final ad = (harita['ad'] as String?) ?? 'AI Özel Tema';
      return TemaDenetleyici.aiJsonDanTokenUret(aiJson, ad: ad);
    }
    final kimlik = (harita['kimlik'] as String?) ?? HazirTemalar.karanlik.kimlik;
    var baz = HazirTemalar.kimlikleBul(kimlik);
    final foto = harita['arka_plan_gorsel'] as String?;
    if (foto != null && foto.isNotEmpty) {
      baz = baz.copyWith(
        ad: (harita['ad'] as String?) ?? baz.ad,
        desenTipi: FormaDesenTipi.duz,
        arkaPlanGorselUrl: foto,
      );
    }
    return baz;
  } on Object {
    return HazirTemalar.karanlik;
  }
}

/// Kullanıcının kişisel uygulama temasını (Light / Dark / AMOLED / Takım / AI)
/// yöneten Riverpod durum denetleyicisi.
class TemaDenetleyici extends Notifier<UygulamaRenkTokenlari> {
  @override
  UygulamaRenkTokenlari build() => ref.read(baslangicTemasiProvider);

  /// Uygulama açılışında cihazda kayıtlı son temayı otomatik geri yükler.
  Future<void> kayitliTemayiYukle() async {
    final okunan = await kayitliTemayiDosyadanOku();
    state = okunan;
  }

  /// Hazır temalardan birini kimliğine göre anında uygular ve cihaza kaydeder.
  void hazirTemaSec(String temaKimligi) {
    state = HazirTemalar.kimlikleBul(temaKimligi);
    _temaDosyasinaYaz({'tur': 'hazir', 'kimlik': temaKimligi});
  }

  /// AI Tema Stüdyosu'ndan (Gemini Structured JSON) gelen ham renk setini
  /// [KontrastKoruyucu] süzgecinden geçirerek güvenle uygular ve kaydeder.
  void aiTemasiUygula(Map<String, dynamic> aiJson, {required String ad}) {
    state = aiJsonDanTokenUret(aiJson, ad: ad);
    _temaDosyasinaYaz({'tur': 'ai', 'ad': ad, 'ai_json': aiJson});
  }

  /// Kullanıcının telefon galerisinden seçtiği fotoğrafı anında kişisel arka plan
  /// duvar kağıdı olarak uygular ve kalıcı olarak kaydeder.
  void galeridenArkaPlanUygula(String dosyaYolu) {
    state = state.copyWith(
      ad: 'Özel Fotoğraf Teması',
      desenTipi: FormaDesenTipi.duz,
      arkaPlanGorselUrl: dosyaYolu,
    );
    _temaDosyasinaYaz({
      'tur': 'hazir',
      'kimlik': state.kimlik,
      'ad': 'Özel Fotoğraf Teması',
      'arka_plan_gorsel': dosyaYolu,
    });
  }

  /// Ham AI JSON haritasından WCAG 2.1 güvenli tema tokenları üretir.
  static UygulamaRenkTokenlari aiJsonDanTokenUret(
    Map<String, dynamic> aiJson, {
    required String ad,
  }) {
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

    return KontrastKoruyucu.guvenliHaleGetir(ham);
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

  static Future<void> _temaDosyasinaYaz(Map<String, dynamic> veri) async {
    try {
      final dizin = await getApplicationSupportDirectory();
      final dosya = File(p.join(dizin.path, 'selected_theme.json'));
      await dosya.writeAsString(jsonEncode(veri), flush: true);
    } on Object {
      // Test ortamında dosya sistemi bulunmayabilir.
    }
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
