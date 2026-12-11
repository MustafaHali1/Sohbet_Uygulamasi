import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

/// Ağ bağlantı durumunu ve gerçek internet erişimini izleyen servis.
///
/// Katman 8: Yalnızca Wi-Fi/Mobil sinyaline güvenmez; captive portal
/// (kafe/otobüs giriş ekranı) yanlış pozitiflerini önlemek için hafif
/// DNS erişim doğrulaması yapar.
class AgErisimServisi {
  /// [AgErisimServisi] oluşturur.
  AgErisimServisi({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  /// Cihazın o an gerçek internet erişimine sahip olup olmadığını kontrol eder.
  Future<bool> cevrimiciMi() async {
    final durumlar = await _connectivity.checkConnectivity();
    final agVarMi = durumlar.any((d) => d != ConnectivityResult.none);
    if (!agVarMi) return false;

    try {
      final sonuc = await InternetAddress.lookup('one.one.one.one')
          .timeout(const Duration(seconds: 3));
      return sonuc.isNotEmpty && sonuc.first.rawAddress.isNotEmpty;
    } on Object {
      return false;
    }
  }

  /// Cihazın Wi-Fi üzerinden bağlı olup olmadığını döndürür (otomatik indirme için).
  Future<bool> wifiBagliMi() async {
    final durumlar = await _connectivity.checkConnectivity();
    return durumlar.contains(ConnectivityResult.wifi);
  }

  /// Bağlantı değişimlerini gerçek erişim doğrulamasıyla akış olarak yayınlar.
  Stream<bool> get erisimAkisi => _connectivity.onConnectivityChanged
      .asyncMap((_) => cevrimiciMi())
      .distinct();
}
