import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 2 — Sekmeli Giriş ve Kayıt Ekranı (`/auth/login`, `/auth/register`).
///
/// Kural 15: Kimlik mantığını doğrudan [kimlikDeposuProvider] üzerinden çağırır.
class GirisKayitEkrani extends ConsumerStatefulWidget {
  /// [GirisKayitEkrani] oluşturur.
  const GirisKayitEkrani({this.kayitModuBaslangic = false, super.key});

  /// `true` ise doğrudan Kayıt Ol sekmesiyle açılır.
  final bool kayitModuBaslangic;

  @override
  ConsumerState<GirisKayitEkrani> createState() => _GirisKayitEkraniState();
}

class _GirisKayitEkraniState extends ConsumerState<GirisKayitEkrani> {
  late bool _kayitModu = widget.kayitModuBaslangic;
  bool _parolaGizli = true;
  bool _yukleniyor = false;
  String? _hataMesaji;

  final _eposta = TextEditingController();
  final _parola = TextEditingController();
  final _kullaniciAdi = TextEditingController();
  final _gorunenAd = TextEditingController();
  final _telefon = TextEditingController();

  @override
  void dispose() {
    _eposta.dispose();
    _parola.dispose();
    _kullaniciAdi.dispose();
    _gorunenAd.dispose();
    _telefon.dispose();
    super.dispose();
  }

  Future<void> _gonder() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _yukleniyor = true;
      _hataMesaji = null;
    });

    try {
      final depo = ref.read(kimlikDeposuProvider);
      final Sonuc<KullaniciProfili> sonuc = _kayitModu
          ? await depo.kayitOl(
              eposta: _eposta.text,
              parola: _parola.text,
              kullaniciAdi: _kullaniciAdi.text,
              gorunenAd: _gorunenAd.text,
              telefonE164: _telefon.text,
            )
          : await depo.girisYap(
              eposta: _eposta.text,
              parola: _parola.text,
            );

      if (!mounted) return;
      switch (sonuc) {
        case Basarili<KullaniciProfili>():
          context.go(UygulamaRotalari.anaSayfa);
        case Basarisiz<KullaniciProfili>(:final hata):
          setState(() => _hataMesaji = hata.kullaniciMesaji);
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() => _hataMesaji = 'İşlem tamamlanamadı: $e');
      }
    } finally {
      if (mounted) setState(() => _yukleniyor = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      govde: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24),
              _ustBaslik(t),
              const SizedBox(height: 24),
              _sekmeSecici(t),
              const SizedBox(height: 16),
              CamKart(
                cocuk: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TemaMetinAlani(
                      denetleyici: _eposta,
                      ipucu: context.metinler.authEmail,
                      solIkon: LucideIcons.mail,
                      klavyeTipi: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 12),
                    TemaMetinAlani(
                      denetleyici: _parola,
                      ipucu: context.metinler.authPassword,
                      solIkon: LucideIcons.lock,
                      gizliMetinMi: _parolaGizli,
                      sagBilesen: IconButton(
                        icon: Icon(
                          _parolaGizli ? LucideIcons.eye : LucideIcons.eyeOff,
                          size: 18,
                          color: t.ikincilMetin,
                        ),
                        onPressed: () =>
                            setState(() => _parolaGizli = !_parolaGizli),
                      ),
                    ),
                    if (_kayitModu) ...[
                      const SizedBox(height: 12),
                      TemaMetinAlani(
                        denetleyici: _kullaniciAdi,
                        ipucu: context.metinler.authUsername,
                        solIkon: LucideIcons.atSign,
                      ),
                      const SizedBox(height: 12),
                      TemaMetinAlani(
                        denetleyici: _gorunenAd,
                        ipucu: context.metinler.authDisplayName,
                        solIkon: LucideIcons.user,
                      ),
                      const SizedBox(height: 12),
                      TemaMetinAlani(
                        denetleyici: _telefon,
                        ipucu: 'Telefon (+905XXXXXXXXX — isteğe bağlı)',
                        solIkon: LucideIcons.phone,
                        klavyeTipi: TextInputType.phone,
                      ),
                    ],
                    if (_hataMesaji != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _hataMesaji!,
                        style: const TextStyle(
                          color: Color(0xFFF87171),
                          fontSize: 13,
                        ),
                      ),
                    ],
                    const SizedBox(height: 16),
                    AnaButon(
                      etiket: _kayitModu
                          ? context.metinler.authRegister
                          : context.metinler.authLogin,
                      ikon: _kayitModu
                          ? LucideIcons.userPlus
                          : LucideIcons.logIn,
                      yukleniyorMu: _yukleniyor,
                      tiklandiginda: _gonder,
                    ),
                    if (!_kayitModu) ...[
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () =>
                            context.push(UygulamaRotalari.sifreSifirla),
                        child: Text(
                          context.metinler.authForgotPassword,
                          style: TextStyle(color: t.ikincilVurgu, fontSize: 13),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.shieldCheck, size: 14, color: t.ikincilMetin),
                  const SizedBox(width: 6),
                  Text(
                    'Yalnızca kayıtlı üyeler erişebilir',
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _ustBaslik(UygulamaRenkTokenlari t) {
    return Column(
      children: [
        Container(
          width: 68,
          height: 68,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: t.inceKenarlik),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/ikonlar/app_icon.png',
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          _kayitModu
              ? context.metinler.authRegister
              : context.metinler.authLogin,
          style: TextStyle(
            color: t.anaMetin,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Sohbet odaları ve dosya kasasına güvenli erişim',
          style: TextStyle(color: t.ikincilMetin, fontSize: 13),
        ),
      ],
    );
  }

  Widget _sekmeSecici(UygulamaRenkTokenlari t) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.yuzey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.inceKenarlik),
      ),
      child: Row(
        children: [
          _tekSekme(t, context.metinler.authLogin, !_kayitModu, () {
            setState(() => _kayitModu = false);
          }),
          _tekSekme(t, context.metinler.authRegister, _kayitModu, () {
            setState(() => _kayitModu = true);
          }),
        ],
      ),
    );
  }

  Widget _tekSekme(
    UygulamaRenkTokenlari t,
    String baslik,
    bool aktif,
    VoidCallback tikla,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: tikla,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: aktif ? t.anaVurgu : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          alignment: Alignment.center,
          child: Text(
            baslik,
            style: TextStyle(
              color: aktif ? t.vurguUstuMetin : t.ikincilMetin,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
