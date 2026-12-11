import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';

/// Android Keystore / iOS Keychain destekli şifreli anahtar-değer deposu.
///
/// Katman 8: Hassas kilit, oturum ve tercih bilgileri düz metin yerine
/// donanım destekli şifrelemeyle saklanır.
class GuvenliDepo {
  /// [GuvenliDepo] oluşturur.
  const GuvenliDepo([FlutterSecureStorage? depo])
      : _depo = depo ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(encryptedSharedPreferences: true),
            );

  final FlutterSecureStorage _depo;

  /// Verilen anahtara şifreli değer yazar.
  Future<void> yaz(String anahtar, String deger) async {
    await _depo.write(key: anahtar, value: deger);
  }

  /// Verilen anahtarın şifreli değerini okur.
  Future<String?> oku(String anahtar) async {
    return _depo.read(key: anahtar);
  }

  /// Verilen anahtarı siler.
  Future<void> sil(String anahtar) async {
    await _depo.delete(key: anahtar);
  }

  /// Logout anında tüm şifreli kullanıcı anahtarlarını temizler.
  Future<void> tumunuTemizle() async {
    await _depo.deleteAll();
  }
}

/// Android'de `FLAG_SECURE` ile ekran görüntüsü ve son uygulamalar önizlemesini
/// engelleyen platform servisi (`MainActivity.kt` ile konuşur).
class EkranGuvenligiServisi {
  /// [EkranGuvenligiServisi] oluşturur.
  const EkranGuvenligiServisi();

  static const MethodChannel _kanal = MethodChannel(
    'com.sohbet.sohbet_uygulamasi/ekran_guvenligi',
  );

  /// Ekran görüntüsü korumasını açar (Biyometrik kilit & View-Once için).
  Future<void> korumaAc() async {
    try {
      await _kanal.invokeMethod<bool>('guvenliModAc');
    } on MissingPluginException {
      UygulamaLoglayici.uyari(
        'FLAG_SECURE bu platformda desteklenmiyor.',
        kaynak: 'EkranGuvenligiServisi',
      );
    }
  }

  /// Ekran görüntüsü korumasını kapatır.
  Future<void> korumaKapat() async {
    try {
      await _kanal.invokeMethod<bool>('guvenliModKapat');
    } on MissingPluginException {
      // Test veya desteklenmeyen platformlarda sessizce yoksayılır.
    }
  }
}
