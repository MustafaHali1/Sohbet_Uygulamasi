import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';

/// Biyometrik / PIN uygulama kilidi durum modeli.
class KilitDurumu {
  /// [KilitDurumu] oluşturur.
  const KilitDurumu({
    required this.aktifMi,
    required this.kilitliMi,
    required this.zamanAsimiSaniye,
  });

  /// Kullanıcı ayarlardan uygulama kilidini açtı mı.
  final bool aktifMi;

  /// Uygulama şu an kilitli durumda mı.
  final bool kilitliMi;

  /// Arka planda kaç saniye kalınca kilitleneceği (0: Hemen).
  final int zamanAsimiSaniye;

  /// Durumu kısmi güncelleyerek kopyalar.
  KilitDurumu copyWith({
    bool? aktifMi,
    bool? kilitliMi,
    int? zamanAsimiSaniye,
  }) {
    return KilitDurumu(
      aktifMi: aktifMi ?? this.aktifMi,
      kilitliMi: kilitliMi ?? this.kilitliMi,
      zamanAsimiSaniye: zamanAsimiSaniye ?? this.zamanAsimiSaniye,
    );
  }
}

/// Uygulama açılışında (`main()`) `runApp` öncesi okunan başlangıç kilit durumu.
final baslangicBiyometrikKilitProvider = Provider<bool>((ref) => false);

/// Uygulama içi özel dizindeki bayrak dosyasından kilit tercihini okur.
/// Android Keystore/Tink hatalarından etkilenmez; uygulama sandbox'ında tutulur.
Future<bool> biyometrikKilitBayraginiOku() async {
  try {
    final dizin = await getApplicationSupportDirectory();
    final dosya = File(p.join(dizin.path, 'biometric_lock.flag'));
    if (!dosya.existsSync()) return false;
    return (await dosya.readAsString()).trim() == '1';
  } on Object {
    return false;
  }
}

Future<void> _biyometrikKilitBayraginiYaz(bool aktif) async {
  try {
    final dizin = await getApplicationSupportDirectory();
    final dosya = File(p.join(dizin.path, 'biometric_lock.flag'));
    await dosya.writeAsString(aktif ? '1' : '0', flush: true);
  } on Object {
    // Test ortamında dosya sistemi bulunmayabilir.
  }
}

/// Katman 8: Biyometrik / sistem PIN uygulama kilidi + `FLAG_SECURE` denetleyici.
class UygulamaKilidiDenetleyici extends Notifier<KilitDurumu> {
  final LocalAuthentication _yerelDogrulama = LocalAuthentication();
  final EkranGuvenligiServisi _ekranGuvenligi = const EkranGuvenligiServisi();
  DateTime? _arkaPlanaGecisZamani;
  bool _dogrulamaSuruyor = false;

  @override
  KilitDurumu build() {
    final acilistaAktif = ref.read(baslangicBiyometrikKilitProvider);
    return KilitDurumu(
      aktifMi: acilistaAktif,
      kilitliMi: acilistaAktif,
      // -1: Yalnızca uygulama tamamen kapatılıp (destroy) açıldığında kilitle
      zamanAsimiSaniye: -1,
    );
  }

  /// Uygulama açılışında kayıtlı biyometrik kilit tercihini dosyadan okur.
  Future<void> kayitliKilidiYukle() async {
    final aktif = await biyometrikKilitBayraginiOku();
    if (aktif) {
      if (!state.aktifMi) {
        state = state.copyWith(aktifMi: true, kilitliMi: true);
      }
      await _ekranGuvenligi.korumaAc();
    }
  }

  /// Ayarlardan biyometrik kilidi açar (önce parmak izi/PIN doğrular) veya kapatır.
  Future<bool> kilitTercihiniGuncelle({
    required bool aktifMi,
    int? zamanAsimiSaniye,
  }) async {
    if (aktifMi) {
      final dogrulandi = await _cihazdaDogrula(
        'Biyometrik uygulama kilidini etkinleştirmek için doğrulayın.',
      );
      if (!dogrulandi) return false;
    }

    await _biyometrikKilitBayraginiYaz(aktifMi);

    state = state.copyWith(
      aktifMi: aktifMi,
      kilitliMi: false,
      zamanAsimiSaniye: zamanAsimiSaniye,
    );

    if (aktifMi) {
      await _ekranGuvenligi.korumaAc();
    } else {
      await _ekranGuvenligi.korumaKapat();
    }
    return true;
  }

  /// Uygulama arka plana geçtiğinde zaman damgasını kaydeder.
  void arkaPlanaGecti() {
    if (!state.aktifMi || _dogrulamaSuruyor || state.zamanAsimiSaniye < 0) {
      return;
    }
    _arkaPlanaGecisZamani = DateTime.now();
  }

  /// Uygulama ön plana döndüğünde süre dolduysa kilidi devreye alır.
  void onPlanaDondu() {
    if (!state.aktifMi ||
        _dogrulamaSuruyor ||
        state.zamanAsimiSaniye < 0 ||
        _arkaPlanaGecisZamani == null) {
      return;
    }
    final gecen = DateTime.now().difference(_arkaPlanaGecisZamani!).inSeconds;
    _arkaPlanaGecisZamani = null;
    if (gecen >= state.zamanAsimiSaniye) {
      state = state.copyWith(kilitliMi: true);
    }
  }

  /// Parmak izi, Face ID veya cihaz PIN'i ile kilidi açmaya çalışır.
  Future<bool> kilidiAc() async {
    final dogrulandi = await _cihazdaDogrula(
      'Sohbetlerinize erişmek için parmak izi veya cihaz şifresini doğrulayın.',
    );
    if (dogrulandi) {
      _arkaPlanaGecisZamani = null;
      state = state.copyWith(kilitliMi: false);
    }
    return dogrulandi;
  }

  Future<bool> _cihazdaDogrula(String sebep) async {
    if (_dogrulamaSuruyor) return false;
    _dogrulamaSuruyor = true;
    try {
      final destekli = await _yerelDogrulama.isDeviceSupported();
      final kontrol = await _yerelDogrulama.canCheckBiometrics;
      if (!destekli && !kontrol) {
        return false;
      }
      return await _yerelDogrulama.authenticate(
        localizedReason: sebep,
        options: const AuthenticationOptions(
          stickyAuth: true,
        ),
      );
    } on Object catch (e, s) {
      UygulamaLoglayici.hata(
        'Biyometrik doğrulama hatası.',
        hataNesnesi: e,
        yiginIzi: s,
        kaynak: 'UygulamaKilidiDenetleyici',
      );
      return false;
    } finally {
      _dogrulamaSuruyor = false;
    }
  }
}

/// Global uygulama kilidi sağlayıcısı.
final uygulamaKilidiProvider =
    NotifierProvider<UygulamaKilidiDenetleyici, KilitDurumu>(
  UygulamaKilidiDenetleyici.new,
);
