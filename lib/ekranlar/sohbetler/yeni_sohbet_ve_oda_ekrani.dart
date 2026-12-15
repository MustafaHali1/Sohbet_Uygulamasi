import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 6 — 3 Sekmeli Yeni Sohbet (Kişi Ara @ & Tel / Oda Oluştur / Koda Katıl).
class YeniSohbetVeOdaEkrani extends ConsumerStatefulWidget {
  /// [YeniSohbetVeOdaEkrani] oluşturur.
  const YeniSohbetVeOdaEkrani({super.key});

  @override
  ConsumerState<YeniSohbetVeOdaEkrani> createState() =>
      _YeniSohbetVeOdaEkraniState();
}

class _YeniSohbetVeOdaEkraniState extends ConsumerState<YeniSohbetVeOdaEkrani> {
  int _sekme = 0;
  bool _yukleniyor = false;
  String? _mesaj;
  List<KullaniciProfili> _aramaSonuclari = const [];

  final _arama = TextEditingController();
  final _odaAdi = TextEditingController();
  final _odaAciklama = TextEditingController();
  final _davetKodu = TextEditingController();

  @override
  void dispose() {
    _arama.dispose();
    _odaAdi.dispose();
    _odaAciklama.dispose();
    _davetKodu.dispose();
    super.dispose();
  }

  Future<void> _kullaniciAra(String sorgu) async {
    final sonuc = await ref.read(odaDeposuProvider).kullaniciAra(sorgu);
    if (!mounted) return;
    if (sonuc case Basarili<List<KullaniciProfili>>(:final veri)) {
      setState(() => _aramaSonuclari = veri);
    }
  }

  Future<void> _dmBaslat(String hedefId) async {
    final sonuc = await ref.read(odaDeposuProvider).birebirSohbetBaslat(hedefId);
    if (!mounted) return;
    switch (sonuc) {
      case Basarili<String>(:final veri):
        context.pushReplacement(UygulamaRotalari.oda(veri));
      case Basarisiz<String>(:final hata):
        setState(() => _mesaj = hata.kullaniciMesaji);
    }
  }

  Future<void> _odaKur() async {
    setState(() {
      _yukleniyor = true;
      _mesaj = null;
    });
    final sonuc = await ref.read(odaDeposuProvider).grupOdasiOlustur(
          ad: _odaAdi.text,
          aciklama: _odaAciklama.text,
        );
    if (!mounted) return;
    setState(() => _yukleniyor = false);

    switch (sonuc) {
      case Basarili<String>(:final veri):
        context.pushReplacement(UygulamaRotalari.oda(veri));
      case Basarisiz<String>(:final hata):
        setState(() => _mesaj = hata.kullaniciMesaji);
    }
  }

  Future<void> _kodaKatil() async {
    setState(() {
      _yukleniyor = true;
      _mesaj = null;
    });
    final sonuc =
        await ref.read(odaDeposuProvider).davetKoduylaKatil(_davetKodu.text);
    if (!mounted) return;
    setState(() => _yukleniyor = false);

    switch (sonuc) {
      case Basarili<String>(:final veri):
        context.pushReplacement(UygulamaRotalari.oda(veri));
      case Basarisiz<String>(:final hata):
        setState(() => _mesaj = hata.kullaniciMesaji);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: const Text('Yeni Sohbet', style: TextStyle(fontSize: 16)),
      ),
      govde: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _sekmeBari(t),
            if (_mesaj != null) ...[
              const SizedBox(height: 10),
              Text(
                _mesaj!,
                style: const TextStyle(color: Color(0xFFF87171), fontSize: 13),
              ),
            ],
            const SizedBox(height: 14),
            Expanded(
              child: switch (_sekme) {
                0 => _kisiAraIcerigi(t),
                1 => _odaOlusturIcerigi(),
                _ => _kodaKatilIcerigi(t),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _sekmeBari(UygulamaRenkTokenlari t) {
    const basliklar = ['Kişi Ara', 'Oda Oluştur', 'Koda Katıl'];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: t.yuzey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.inceKenarlik),
      ),
      child: Row(
        children: [
          for (var i = 0; i < basliklar.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _sekme = i),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: _sekme == i ? t.anaVurgu : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    basliklar[i],
                    style: TextStyle(
                      color: _sekme == i ? t.vurguUstuMetin : t.ikincilMetin,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _kisiAraIcerigi(UygulamaRenkTokenlari t) {
    return Column(
      children: [
        TemaMetinAlani(
          denetleyici: _arama,
          ipucu: '@kullanici_adi, ad veya +90 telefon ara...',
          solIkon: LucideIcons.search,
          degistiginde: _kullaniciAra,
        ),
        const SizedBox(height: 12),
        Expanded(
          child: ListView.separated(
            itemCount: _aramaSonuclari.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final k = _aramaSonuclari[i];
              return CamKart(
                icBosluk: const EdgeInsets.all(12),
                cocuk: Row(
                  children: [
                    AvatarBileseni(
                      ad: k.gorunenAd,
                      fotoUrl: k.avatarUrl,
                      yaricap: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            k.gorunenAd,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            '@${k.kullaniciAdi}${k.telefonE164 != null ? ' • ${k.telefonE164}' : ''}',
                            style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(LucideIcons.send, color: t.anaVurgu, size: 18),
                      onPressed: () => _dmBaslat(k.id),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _odaOlusturIcerigi() {
    return CamKart(
      cocuk: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TemaMetinAlani(
            denetleyici: _odaAdi,
            ipucu: 'Oda Adı (ör. Proje Ekibi)',
            solIkon: LucideIcons.users,
          ),
          const SizedBox(height: 12),
          TemaMetinAlani(
            denetleyici: _odaAciklama,
            ipucu: 'Kısa açıklama (isteğe bağlı)',
            solIkon: LucideIcons.fileText,
            enCokSatir: 3,
          ),
          const SizedBox(height: 16),
          AnaButon(
            etiket: 'Sohbet Odası Oluştur',
            ikon: LucideIcons.plus,
            yukleniyorMu: _yukleniyor,
            tiklandiginda: _odaKur,
          ),
        ],
      ),
    );
  }

  Widget _kodaKatilIcerigi(UygulamaRenkTokenlari t) {
    return CamKart(
      cocuk: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.ticket, size: 32, color: t.anaVurgu),
          const SizedBox(height: 12),
          Text(
            'Davet Koduyla Gruba Katıl',
            style: TextStyle(
              color: t.anaMetin,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          TemaMetinAlani(
            denetleyici: _davetKodu,
            ipucu: 'Örn: A7K9-M2P4',
            solIkon: LucideIcons.hash,
          ),
          const SizedBox(height: 16),
          AnaButon(
            etiket: 'Odaya Katıl',
            ikon: LucideIcons.logIn,
            yukleniyorMu: _yukleniyor,
            tiklandiginda: _kodaKatil,
          ),
        ],
      ),
    );
  }
}
