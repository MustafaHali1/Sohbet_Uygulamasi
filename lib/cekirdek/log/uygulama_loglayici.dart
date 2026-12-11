import 'dart:developer' as dev;

import 'package:flutter/foundation.dart';

/// Uygulama genelinde `print()` yerine kullanılan güvenli loglayıcı.
///
/// Kural 12: Release derlemelerde kişisel veri (telefon, e-posta, JWT,
/// mesaj içeriği) kesinlikle dışarı yazılmaz.
abstract final class UygulamaLoglayici {
  static const String _etiket = 'SohbetUygulamasi';

  /// Bilgilendirme seviyesinde log kaydı düşer (yalnızca debug modda).
  static void bilgi(String mesaj, {String? kaynak}) {
    if (!kDebugMode) return;
    dev.log(
      _maskele(mesaj),
      name: kaynak ?? _etiket,
      level: 800,
    );
  }

  /// Uyarı seviyesinde log kaydı düşer (yalnızca debug modda).
  static void uyari(String mesaj, {String? kaynak}) {
    if (!kDebugMode) return;
    dev.log(
      _maskele(mesaj),
      name: kaynak ?? _etiket,
      level: 900,
    );
  }

  /// Hata ve yığın izi kaydı düşer (yalnızca debug modda).
  static void hata(
    String mesaj, {
    Object? hataNesnesi,
    StackTrace? yiginIzi,
    String? kaynak,
  }) {
    if (!kDebugMode) return;
    dev.log(
      _maskele(mesaj),
      name: kaynak ?? _etiket,
      level: 1000,
      error: hataNesnesi,
      stackTrace: yiginIzi,
    );
  }

  /// Olası JWT veya Bearer anahtarlarını log çıktısında maskeler.
  static String _maskele(String metin) {
    return metin.replaceAll(
      RegExp(r'Bearer\s+[A-Za-z0-9\-_\.]+'),
      'Bearer ***GIZLI***',
    );
  }
}
