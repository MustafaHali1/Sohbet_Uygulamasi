import 'package:flutter/material.dart';

/// Direct — Hareket ve Animasyon Sistemi (Motion Tokens).
///
/// Referans: `direct_brand_identity.md` Bölüm 8.
/// İşletim sisteminde "Hareketi Azalt" (Reduce Motion) açıksa tüm geçişler
/// otomatik olarak 150ms basit opaklık geçişine düşürülür.
abstract final class DirectHareket {
  /// Buton basma (scale 0.96), tik rengi değişimi, switch aç/kapa.
  static const Duration instant = Duration(milliseconds: 120);
  static const Curve instantCurve = Cubic(0.2, 0.0, 0.0, 1.0);

  /// Mesaj balonu girişi, emoji tepkisi, bildirim rozeti.
  static const Duration fast = Duration(milliseconds: 220);
  static const Curve fastCurve = Cubic(0.22, 1.0, 0.36, 1.0);

  /// Ekran geçişleri, alt sayfa (bottom sheet), onay modalı.
  static const Duration standard = Duration(milliseconds: 320);
  static const Curve standardCurve = Cubic(0.16, 1.0, 0.3, 1.0);

  /// Tema geçişi (cross-fade).
  static const Duration themeFade = Duration(milliseconds: 280);

  /// AI Tema Stüdyosu / Kilit / Keşfet arka plan ortam ışığı döngüsü.
  static const Duration ambient = Duration(milliseconds: 6000);

  /// Reduce Motion aktifken kullanılan sade süre.
  static const Duration reduced = Duration(milliseconds: 150);

  /// Sistemde "Hareketi Azalt" açık mı?
  static bool hareketAzaltildiMi(BuildContext context) {
    return MediaQuery.maybeDisableAnimationsOf(context) ?? false;
  }

  /// Reduce Motion açık ise [reduced], değilse [normal] süresini döndürür.
  static Duration sure(BuildContext context, Duration normal) {
    return hareketAzaltildiMi(context) ? reduced : normal;
  }
}

/// Direct ekran geçişi oluşturucusu (`motion_standard` 320ms veya Reduce Motion).
class DirectSayfaGecisOlusturucu extends PageTransitionsBuilder {
  const DirectSayfaGecisOlusturucu();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (DirectHareket.hareketAzaltildiMi(context)) {
      return FadeTransition(opacity: animation, child: child);
    }
    final curved = CurvedAnimation(
      parent: animation,
      curve: DirectHareket.standardCurve,
      reverseCurve: Curves.easeIn,
    );
    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0.04, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}

/// Direct Tipografi yardımcıları (`direct_brand_identity.md` Bölüm 4).
abstract final class DirectTipografi {
  /// Sayısal / teknik veriler (saat, dosya boyutu, sayaç, davet kodu).
  static TextStyle mono({
    required Color renk,
    double boyut = 12,
    FontWeight kalinlik = FontWeight.w500,
  }) {
    return TextStyle(
      fontFamily: 'IBM Plex Mono',
      fontFamilyFallback: const ['monospace'],
      color: renk,
      fontSize: boyut,
      fontWeight: kalinlik,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }
}
