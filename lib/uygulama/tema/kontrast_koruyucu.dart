import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Algoritma 6: WCAG 2.1 Otomatik Kontrast Koruyucusu.
///
/// Hem hazır temalar hem de **AI Tema Stüdyosu**ndan gelen 10 HEX token
/// uygulanmadan önce bu matematiksel denetimden geçer. Okunabilirlik oranı
/// 4.5:1 (ve ana metinde 7.0:1) altına düşen metin renkleri otomatik olarak
/// en yüksek kontrastlı koyu veya açık renge düzeltilir.
abstract final class KontrastKoruyucu {
  static const Color _acikMetin = Color(0xFFFFFFFF);
  static const Color _koyuMetin = Color(0xFF0F172A);

  /// İki renk arasındaki kesin WCAG 2.1 kontrast oranını (`1.0 .. 21.0`) hesaplar.
  static double kontrastOrani(Color renk1, Color renk2) {
    final l1 = bagilParlaklik(renk1);
    final l2 = bagilParlaklik(renk2);
    final acik = math.max(l1, l2);
    final koyu = math.min(l1, l2);
    return (acik + 0.05) / (koyu + 0.05);
  }

  /// sRGB lineerleştirme ile WCAG 2.1 göreli parlaklık (`0.0 .. 1.0`) hesaplar.
  static double bagilParlaklik(Color renk) {
    final r = _lineerlestir(renk.r);
    final g = _lineerlestir(renk.g);
    final b = _lineerlestir(renk.b);
    return 0.2126 * r + 0.7152 * g + 0.0722 * b;
  }

  /// Verilen zemin rengi üstünde en okunabilir metin rengini seçer.
  static Color enOkunabilirMetin(Color arkaPlan, {Color? tercihEdilen}) {
    if (tercihEdilen != null && kontrastOrani(tercihEdilen, arkaPlan) >= 4.5) {
      return tercihEdilen;
    }
    final acikOran = kontrastOrani(_acikMetin, arkaPlan);
    final koyuOran = kontrastOrani(_koyuMetin, arkaPlan);
    return acikOran >= koyuOran ? _acikMetin : _koyuMetin;
  }

  /// Ham tema tokenlarını WCAG 2.1 güvenlik kurallarına göre iyileştirir.
  static UygulamaRenkTokenlari guvenliHaleGetir(UygulamaRenkTokenlari ham) {
    // Yarı saydam cam balonlarda gerçek kontrastı opakleştirilmiş ton üzerinden ölç
    final gelenOpak = Color.alphaBlend(ham.gelenBalon, ham.zemin);
    final gidenOpak = Color.alphaBlend(ham.gidenBalon, ham.zemin);

    final duzeltilmisAnaMetin =
        kontrastOrani(ham.anaMetin, ham.zemin) >= 7.0 &&
                kontrastOrani(ham.anaMetin, gelenOpak) >= 4.5
            ? ham.anaMetin
            : enOkunabilirMetin(gelenOpak);

    final duzeltilmisGidenMetin = enOkunabilirMetin(
      gidenOpak,
      tercihEdilen: ham.gidenBalonMetin,
    );

    final duzeltilmisVurguMetin = enOkunabilirMetin(
      ham.anaVurgu,
      tercihEdilen: ham.vurguUstuMetin,
    );

    return ham.copyWith(
      anaMetin: duzeltilmisAnaMetin,
      gidenBalonMetin: duzeltilmisGidenMetin,
      vurguUstuMetin: duzeltilmisVurguMetin,
    );
  }

  static double _lineerlestir(double kanal) {
    if (kanal <= 0.03928) {
      return kanal / 12.92;
    }
    return math.pow((kanal + 0.055) / 1.055, 2.4).toDouble();
  }
}
