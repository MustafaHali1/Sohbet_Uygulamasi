import 'package:flutter_riverpod/flutter_riverpod.dart';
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

  /// Arka planda kaç saniye kalınca kilitleneceği (0: Hemen, 60: 1 dk, 300: 5 dk).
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
  final LocalAuthentication _yerelDogrulama = LocalAuthentication();
  final EkranGuvenligiServisi _ekranGuvenligi = const EkranGuvenligiServisi();
  DateTime? _arkaPlanaGecisZamani;

  @override
  KilitDurumu build() {
    return const KilitDurumu(
      aktifMi: false,
      kilitliMi: false,
      zamanAsimiSaniye: 60,
    );
  }

  /// Ayarlardan biyometrik kilidi açar veya kapatır.
  Future<void> kilitTercihiniGuncelle({
    required bool aktifMi,
    int? zamanAsimiSaniye,
  }) async {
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
  }

  /// Uygulama arka plana geçtiğinde zaman damgasını kaydeder.
  void arkaPlanaGecti() {
    if (!state.aktifMi) return;
    _arkaPlanaGecisZamani = DateTime.now();
  }

  /// Uygulama ön plana döndüğünde süre dolduysa kilidi devreye alır.
  void onPlanaDondu() {
    if (!state.aktifMi || _arkaPlanaGecisZamani == null) return;
    final gecen = DateTime.now().difference(_arkaPlanaGecisZamani!).inSeconds;
    if (gecen >= state.zamanAsimiSaniye) {
      state = state.copyWith(kilitliMi: true);
    }
  }

  /// Parmak izi, Face ID veya cihaz PIN'i ile kilidi açmaya çalışır.
  Future<bool> kilidiAc() async {
    try {
      final dogrulandi = await _yerelDogrulama.authenticate(
        localizedReason: 'Sohbetlerinize erişmek için kimliğinizi doğrulayın.',
        options: const AuthenticationOptions(stickyAuth: true),
      );
      if (dogrulandi) {
        state = state.copyWith(kilitliMi: false);
      }
      return dogrulandi;
    } on Object catch (e, s) {
      UygulamaLoglayici.hata(
        'Biyometrik doğrulama hatası.',
        hataNesnesi: e,
        yiginIzi: s,
        kaynak: 'UygulamaKilidiDenetleyici',
      );
      return false;
    }
  }
}

/// Global uygulama kilidi sağlayıcısı.
final uygulamaKilidiProvider =
    NotifierProvider<UygulamaKilidiDenetleyici, KilitDurumu>(
  UygulamaKilidiDenetleyici.new,
);
