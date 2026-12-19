import 'package:intl/intl.dart';

/// Uygulama genelinde tüm tarih ve saatleri aktif dile göre biçimlendirir.
abstract final class TarihBicimleyici {
  static String get _aktifDil {
    final l = Intl.getCurrentLocale();
    return l.isNotEmpty ? l : 'tr';
  }

  /// Saat ve dakika biçimi (ör. `23:45`).
  static String saatDakika(DateTime tarih) {
    return DateFormat('HH:mm', _aktifDil).format(tarih.toLocal());
  }

  /// Kısa tarih ve saat biçimi (ör. `12 Ara 14:30`).
  static String tamTarihSaat(DateTime tarih) {
    return DateFormat('d MMM HH:mm', _aktifDil).format(tarih.toLocal());
  }

  /// Sohbet listesi için akıllı zaman etiketi: "Bugün" → saat, "Dün" → [dunMetni],
  /// daha eski → "11 Ara".
  static String sohbetListesiZamani(
    DateTime tarih, {
    DateTime? simdi,
    String dunMetni = 'Dün',
  }) {
    final yerel = tarih.toLocal();
    final referans = (simdi ?? DateTime.now()).toLocal();

    if (_ayniGunMu(yerel, referans)) {
      return saatDakika(yerel);
    }
    final dun = referans.subtract(const Duration(days: 1));
    if (_ayniGunMu(yerel, dun)) {
      return dunMetni;
    }
    if (yerel.year == referans.year) {
      return DateFormat('d MMM', _aktifDil).format(yerel);
    }
    return DateFormat('d MMM y', _aktifDil).format(yerel);
  }

  /// Mesaj akışı gün ayırıcı etiketi ("Bugün", "Dün", "11 Aralık 2026").
  static String gunAyirici(
    DateTime tarih, {
    DateTime? simdi,
    String bugunMetni = 'Bugün',
    String dunMetni = 'Dün',
  }) {
    final yerel = tarih.toLocal();
    final referans = (simdi ?? DateTime.now()).toLocal();

    if (_ayniGunMu(yerel, referans)) return bugunMetni;
    if (_ayniGunMu(yerel, referans.subtract(const Duration(days: 1)))) {
      return dunMetni;
    }
    return DateFormat('d MMMM y', _aktifDil).format(yerel);
  }

  /// Milisaniye cinsinden ses/video süresini `0:24` biçimine çevirir.
  static String sureBicimle(int milisaniye) {
    final toplamSaniye = (milisaniye / 1000).floor().clamp(0, 35999);
    final dakika = toplamSaniye ~/ 60;
    final saniye = toplamSaniye % 60;
    return '$dakika:${saniye.toString().padLeft(2, '0')}';
  }

  static bool _ayniGunMu(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
