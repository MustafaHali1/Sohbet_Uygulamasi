import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';

/// Desteklenen dil seçeneği metadata modeli.
class DilSecenegi {
  /// [DilSecenegi] oluşturur.
  const DilSecenegi({
    required this.kod,
    required this.yerelAd,
    required this.altBilgi,
  });

  /// `'system'` (Telefon Dili) veya ISO-639-1 dil kodu (`tr`, `en`, `ar`, `es`, `ru`, `fr`, `de`).
  final String kod;

  /// Dilin kendi alfabesindeki yerel adı.
  final String yerelAd;

  /// Türkçe/yardımcı açıklama.
  final String altBilgi;
}

/// Telefon Dili + 7 profesyonel dil paketi listesi.
const List<DilSecenegi> desteklenenDilSecenekleri = [
  DilSecenegi(
    kod: 'system',
    yerelAd: 'Telefon Dili',
    altBilgi: 'Cihaz dilini otomatik takip eder',
  ),
  DilSecenegi(kod: 'tr', yerelAd: 'Türkçe', altBilgi: 'Turkish'),
  DilSecenegi(kod: 'en', yerelAd: 'English', altBilgi: 'İngilizce'),
  DilSecenegi(kod: 'ar', yerelAd: 'العربية', altBilgi: 'Arapça (RTL)'),
  DilSecenegi(kod: 'es', yerelAd: 'Español', altBilgi: 'İspanyolca'),
  DilSecenegi(kod: 'ru', yerelAd: 'Русский', altBilgi: 'Rusça'),
  DilSecenegi(kod: 'fr', yerelAd: 'Français', altBilgi: 'Fransızca'),
  DilSecenegi(kod: 'de', yerelAd: 'Deutsch', altBilgi: 'Almanca'),
];

/// Desteklenen [Locale] listesi (sıralı).
const List<Locale> desteklenenUygulamaDilleri = [
  Locale('tr'),
  Locale('en'),
  Locale('ar'),
  Locale('es'),
  Locale('ru'),
  Locale('fr'),
  Locale('de'),
];

/// Uygulama dil durumu: `'system'` (Telefon Dili) veya sabit dil kodu.
class DilDurumu {
  /// [DilDurumu] oluşturur.
  const DilDurumu({this.secilenKod = 'system'});

  /// Kayıtlı seçim (`'system'` veya `'tr'`, `'en'`, `'ar'`, `'es'`, `'ru'`, `'fr'`, `'de'`).
  final String secilenKod;

  /// `MaterialApp.router` için geçilecek `Locale?` (`null` = Telefon Dili).
  Locale? get seciliLocale =>
      secilenKod == 'system' ? null : Locale(secilenKod);

  /// Seçili seçeneğin kendi dilindeki adı.
  String get secilenAd {
    for (final s in desteklenenDilSecenekleri) {
      if (s.kod == secilenKod) return s.yerelAd;
    }
    return 'Telefon Dili';
  }
}

/// Uygulama dilini yöneten ve cihazda kalıcı olarak saklayan Riverpod denetleyicisi.
class DilDenetleyici extends Notifier<DilDurumu> {
  static const String _depoAnahtari = 'uygulama_dil_kodu_v1';

  @override
  DilDurumu build() => const DilDurumu();

  GuvenliDepo get _depo => ref.read(guvenliDepoProvider);

  /// Uygulama açılışında kayıtlı dil tercihini yükler.
  Future<void> kayitliDiliYukle() async {
    try {
      final kayitli = await _depo.oku(_depoAnahtari);
      if (kayitli == null || kayitli.isEmpty) return;
      final gecerli = desteklenenDilSecenekleri.any((d) => d.kod == kayitli);
      if (!gecerli) return;
      if (kayitli != 'system') {
        Intl.defaultLocale = kayitli;
      }
      state = DilDurumu(secilenKod: kayitli);
    } on Object {
      // Okuma hatasında varsayılan Telefon Dili kalır.
    }
  }

  /// Kullanıcının seçtiği dili (`'system'` veya ISO kodu) kalıcı olarak uygular.
  Future<void> dilSec(String kod) async {
    final gecerli = desteklenenDilSecenekleri.any((d) => d.kod == kod);
    final hedef = gecerli ? kod : 'system';
    if (hedef == 'system') {
      Intl.defaultLocale = null;
    } else {
      Intl.defaultLocale = hedef;
    }
    state = DilDurumu(secilenKod: hedef);
    try {
      await _depo.yaz(_depoAnahtari, hedef);
    } on Object {
      // Test ortamında güvenli depo yoksa sessizce geç.
    }
  }

  /// `localeResolutionCallback` için cihaz dilini desteklenen dillere eşler.
  static Locale cihazDiliniCoz(
    Locale? cihazDili,
    Iterable<Locale> desteklenenler,
  ) {
    if (cihazDili != null) {
      for (final d in desteklenenler) {
        if (d.languageCode == cihazDili.languageCode) {
          Intl.defaultLocale = d.languageCode;
          return d;
        }
      }
    }
    // Telefon dili desteklenen 7 dilden biri değilse evrensel yedek olarak İngilizce.
    Intl.defaultLocale = 'en';
    return const Locale('en');
  }
}

/// Uygulama dili durum sağlayıcısı.
final dilDenetleyiciProvider = NotifierProvider<DilDenetleyici, DilDurumu>(
  DilDenetleyici.new,
);
