import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/domain/kullanici_profili.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 6 — 4 Sekmeli Yeni Sohbet (Kişi Ara / Oda Oluştur / Koda Katıl / Keşfet).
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

  // Oda Oluştur ayarları
  bool _herkeseAcikMi = false;
  String _seciliKategori = 'genel';
  bool _katilimOnayiGerekliMi = false;

  // Keşfet durumu
  bool _kesfetYukleniyor = false;
  String _kesfetKategorisi = 'tumu';
  List<PublicOdaOzetModeli> _publicOdalar = const [];
  final Set<String> _katilinanIdler = {};

  final _arama = TextEditingController();
  final _odaAdi = TextEditingController();
  final _odaAciklama = TextEditingController();
  final _davetKodu = TextEditingController();
  final _kesfetArama = TextEditingController();

  @override
  void dispose() {
    _arama.dispose();
    _odaAdi.dispose();
    _odaAciklama.dispose();
    _davetKodu.dispose();
    _kesfetArama.dispose();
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
          herkeseAcikMi: _herkeseAcikMi,
          kategori: _seciliKategori,
          katilimOnayiGerekliMi: _katilimOnayiGerekliMi,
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

  Future<void> _publicOdalariYukle() async {
    setState(() {
      _kesfetYukleniyor = true;
      _mesaj = null;
    });
    final sonuc = await ref.read(odaDeposuProvider).publicOdalariListele(
          sorgu: _kesfetArama.text,
          kategori: _kesfetKategorisi,
        );
    if (!mounted) return;
    setState(() {
      _kesfetYukleniyor = false;
      switch (sonuc) {
        case Basarili<List<PublicOdaOzetModeli>>(:final veri):
          _publicOdalar = veri;
        case Basarisiz<List<PublicOdaOzetModeli>>(:final hata):
          _mesaj = hata.kullaniciMesaji;
      }
    });
  }

  Future<void> _publicOdayaKatil(PublicOdaOzetModeli oda) async {
    if (oda.uyeMi) {
      context.pushReplacement(UygulamaRotalari.oda(oda.id));
      return;
    }
    setState(() => _katilinanIdler.add(oda.id));
    final sonuc = await ref.read(odaDeposuProvider).publicOdayaKatil(oda.id);
    if (!mounted) return;
    setState(() => _katilinanIdler.remove(oda.id));

    switch (sonuc) {
      case Basarili<String>(:final veri):
        if (veri.startsWith('PENDING:')) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                context.metinler.joinRequestSentMsg(oda.ad),
              ),
            ),
          );
          await _publicOdalariYukle();
        } else {
          context.pushReplacement(UygulamaRotalari.oda(veri));
        }
      case Basarisiz<String>(:final hata):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(hata.kullaniciMesaji)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ortamIsigiGoster: true,
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          context.metinler.newChatTitle,
          style: const TextStyle(fontSize: 16),
        ),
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
                style: TextStyle(color: t.hataKirmizi, fontSize: 13),
              ),
            ],
            const SizedBox(height: 14),
            Expanded(
              child: switch (_sekme) {
                0 => _kisiAraIcerigi(t),
                1 => _odaOlusturIcerigi(t),
                2 => _kodaKatilIcerigi(t),
                _ => _kesfetIcerigi(t),
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _sekmeBari(UygulamaRenkTokenlari t) {
    final m = context.metinler;
    final basliklar = [
      m.tabSearchPeople,
      m.tabCreateRoom,
      m.tabJoinCode,
      m.tabDiscover,
    ];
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
                onTap: () {
                  setState(() {
                    _sekme = i;
                    _mesaj = null;
                  });
                  if (i == 3 && _publicOdalar.isEmpty && !_kesfetYukleniyor) {
                    _publicOdalariYukle();
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: _sekme == i ? t.anaVurgu : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    basliklar[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
          ipucu: context.metinler.searchPeopleHint,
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
                            style:
                                TextStyle(color: t.ikincilMetin, fontSize: 12),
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

  Widget _odaOlusturIcerigi(UygulamaRenkTokenlari t) {
    return SingleChildScrollView(
      child: CamKart(
        cocuk: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TemaMetinAlani(
              denetleyici: _odaAdi,
              ipucu: context.metinler.roomNameHint,
              solIkon: LucideIcons.users,
            ),
            const SizedBox(height: 12),
            TemaMetinAlani(
              denetleyici: _odaAciklama,
              ipucu: context.metinler.roomDescHint,
              solIkon: LucideIcons.fileText,
              enCokSatir: 3,
            ),
            const SizedBox(height: 12),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: t.anaVurgu,
              title: Text(
                context.metinler.publicRoomTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                context.metinler.publicRoomSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 11),
              ),
              value: _herkeseAcikMi,
              onChanged: (v) => setState(() => _herkeseAcikMi = v),
            ),
            if (_herkeseAcikMi) ...[
              Divider(color: t.inceKenarlik),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  context.metinler.categoryLabel,
                  style: TextStyle(color: t.anaMetin, fontSize: 14),
                ),
                trailing: DropdownButton<String>(
                  value: _seciliKategori,
                  dropdownColor: t.yuzey,
                  style: TextStyle(color: t.ikincilVurgu, fontSize: 13),
                  underline: const SizedBox.shrink(),
                  items: [
                    for (final entry in OdaKategorileri.etiketler.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(context.odaKategorisiEtiketi(entry.key)),
                      ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _seciliKategori = v);
                  },
                ),
              ),
            ],
            Divider(color: t.inceKenarlik),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: t.anaVurgu,
              title: Text(
                context.metinler.approvalRequiredTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                context.metinler.approvalRequiredSubtitle,
                style: TextStyle(color: t.ikincilMetin, fontSize: 11),
              ),
              value: _katilimOnayiGerekliMi,
              onChanged: (v) => setState(() => _katilimOnayiGerekliMi = v),
            ),
            const SizedBox(height: 16),
            AnaButon(
              etiket: context.metinler.createRoomButton,
              ikon: LucideIcons.plus,
              yukleniyorMu: _yukleniyor,
              tiklandiginda: _odaKur,
            ),
          ],
        ),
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
            context.metinler.joinWithCodeTitle,
            style: TextStyle(
              color: t.anaMetin,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          TemaMetinAlani(
            denetleyici: _davetKodu,
            ipucu: context.metinler.inviteCodeHint,
            solIkon: LucideIcons.hash,
          ),
          const SizedBox(height: 16),
          AnaButon(
            etiket: context.metinler.joinRoomButton,
            ikon: LucideIcons.logIn,
            yukleniyorMu: _yukleniyor,
            tiklandiginda: _kodaKatil,
          ),
        ],
      ),
    );
  }

  Widget _kesfetIcerigi(UygulamaRenkTokenlari t) {
    final kategoriler = <MapEntry<String, String>>[
      MapEntry('tumu', context.metinler.catAll),
      for (final key in OdaKategorileri.etiketler.keys)
        MapEntry(key, context.odaKategorisiEtiketi(key)),
    ];

    return Column(
      children: [
        TemaMetinAlani(
          denetleyici: _kesfetArama,
          ipucu: context.metinler.discoverRoomsHint,
          solIkon: LucideIcons.compass,
          degistiginde: (_) => _publicOdalariYukle(),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 36,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: kategoriler.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final k = kategoriler[i];
              final aktif = _kesfetKategorisi == k.key;
              return GestureDetector(
                onTap: () {
                  setState(() => _kesfetKategorisi = k.key);
                  _publicOdalariYukle();
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: aktif ? t.anaVurgu : t.yuzey,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: aktif ? t.anaVurgu : t.inceKenarlik,
                    ),
                  ),
                  child: Text(
                    k.value,
                    style: TextStyle(
                      color: aktif ? t.vurguUstuMetin : t.ikincilMetin,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: _kesfetYukleniyor
              ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
              : _publicOdalar.isEmpty
                  ? Center(
                      child: CamKart(
                        cocuk: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.globe,
                              size: 32,
                              color: t.ikincilMetin,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              context.metinler.noPublicRoomsTitle,
                              style: TextStyle(
                                color: t.anaMetin,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              context.metinler.noPublicRoomsSubtitle,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: t.ikincilMetin,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : RefreshIndicator(
                      color: t.anaVurgu,
                      onRefresh: _publicOdalariYukle,
                      child: ListView.separated(
                        itemCount: _publicOdalar.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (_, i) {
                          final oda = _publicOdalar[i];
                          final mesgul = _katilinanIdler.contains(oda.id);
                          final m = context.metinler;
                          final butonMetni = oda.uyeMi
                              ? m.openBtn
                              : oda.bekleyenIstegiVarMi
                                  ? m.pendingBtn
                                  : oda.katilimOnayiGerekliMi
                                      ? m.sendRequestBtn
                                      : m.joinBtn;
                          return CamKart(
                            icBosluk: const EdgeInsets.all(12),
                            cocuk: Row(
                              children: [
                                AvatarBileseni(
                                  ad: oda.ad,
                                  fotoUrl: oda.avatarUrl,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Flexible(
                                            child: Text(
                                              oda.ad,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: t.anaMetin,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          EtiketRozeti(
                                            metin: context.odaKategorisiEtiketi(
                                              oda.kategori,
                                            ),
                                            renk: t.ikincilVurgu,
                                            kucukMu: true,
                                          ),
                                        ],
                                      ),
                                      if (oda.aciklama.isNotEmpty) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          oda.aciklama,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: t.ikincilMetin,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: 4),
                                      Text(
                                        '${context.metinler.publicRoomMeta(oda.uyeSayisi, oda.seviye)}${oda.katilimOnayiGerekliMi ? ' • ${context.metinler.approvedBadge}' : ''}',
                                        style: TextStyle(
                                          color: t.ikincilMetin,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                FilledButton(
                                  onPressed: mesgul || oda.bekleyenIstegiVarMi
                                      ? null
                                      : () => _publicOdayaKatil(oda),
                                  style: FilledButton.styleFrom(
                                    backgroundColor: oda.uyeMi
                                        ? t.yukseltilmisYuzey
                                        : t.anaVurgu,
                                    foregroundColor: oda.uyeMi
                                        ? t.anaMetin
                                        : t.vurguUstuMetin,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: mesgul
                                      ? SizedBox(
                                          width: 14,
                                          height: 14,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: t.vurguUstuMetin,
                                          ),
                                        )
                                      : Text(
                                          butonMetni,
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
        ),
      ],
    );
  }
}
