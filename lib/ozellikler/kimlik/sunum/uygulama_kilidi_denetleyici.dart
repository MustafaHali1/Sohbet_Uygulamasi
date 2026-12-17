import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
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

/// Katman 8: Biyometrik / sistem PIN uygulama kilidi + `FLAG_SECURE` denetleyici.
class UygulamaKilidiDenetleyici extends Notifier<KilitDurumu> {
  static const _anahtar = 'sohbet_biyometrik_kilit_aktif';

  final LocalAuthentication _yerelDogrulama = LocalAuthentication();
  final EkranGuvenligiServisi _ekranGuvenligi = const EkranGuvenligiServisi();
  final FlutterSecureStorage _guvenliDepo = const FlutterSecureStorage();
  DateTime? _arkaPlanaGecisZamani;
  bool _dogrulamaSuruyor = false;

  @override
  KilitDurumu build() {
    return const KilitDurumu(
      aktifMi: false,
      kilitliMi: false,
      zamanAsimiSaniye: 0,
    );
  }

  /// Uygulama açılışında kayıtlı biyometrik kilit tercihini güvenli depodan okur.
  Future<void> kayitliKilidiYukle() async {
    try {
      final deger = await _guvenliDepo.read(key: _anahtar);
      if (deger == '1') {
        state = state.copyWith(aktifMi: true, kilitliMi: true);
        await _ekranGuvenligi.korumaAc();
      }
    } on Object {
      // Test ortamında güvenli depo bulunmayabilir.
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

    state = state.copyWith(
      aktifMi: aktifMi,
      kilitliMi: false,
      zamanAsimiSaniye: zamanAsimiSaniye,
    );

    try {
      await _guvenliDepo.write(key: _anahtar, value: aktifMi ? '1' : '0');
    } on Object {
      // Test ortamında sessizce devam et.
    }

    if (aktifMi) {
      await _ekranGuvenligi.korumaAc();
    } else {
      await _ekranGuvenligi.korumaKapat();
    }
    return true;
  }

  /// Uygulama arka plana geçtiğinde zaman damgasını kaydeder.
  void arkaPlanaGecti() {
    if (!state.aktifMi || _dogrulamaSuruyor) return;
    _arkaPlanaGecisZamani = DateTime.now();
  }

  /// Uygulama ön plana döndüğünde süre dolduysa kilidi devreye alır.
  void onPlanaDondu() {
    if (!state.aktifMi || _dogrulamaSuruyor || _arkaPlanaGecisZamani == null) {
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
