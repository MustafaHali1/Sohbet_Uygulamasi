import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// İki Yönlü Oda İzin ve Davet Kutusu (`/requests`).
///
/// 1. Sekme: **Gelen Davetler** — Başka yöneticilerin kullanıcıyı eklemek
///    istediği gruplar (Kabul Et / Reddet).
/// 2. Sekme: **Oda İstekleri** — Kullanıcının kurucu veya yönetici olduğu
///    odalara gelen katılım istekleri (Onayla / Reddet).
class IsteklerVeDavetlerEkrani extends ConsumerStatefulWidget {
  /// [IsteklerVeDavetlerEkrani] oluşturur.
  const IsteklerVeDavetlerEkrani({super.key});

  @override
  ConsumerState<IsteklerVeDavetlerEkrani> createState() =>
      _IsteklerVeDavetlerEkraniState();
}

class _IsteklerVeDavetlerEkraniState
    extends ConsumerState<IsteklerVeDavetlerEkrani>
    with SingleTickerProviderStateMixin {
  late final TabController _sekmeDenetleyici;
  bool _yukleniyor = true;
  List<GrupDavetiModeli> _davetler = const [];
  List<YonetilenIstekModeli> _istekler = const [];
  final Set<String> _islemdekiIdler = {};

  @override
  void initState() {
    super.initState();
    _sekmeDenetleyici = TabController(length: 2, vsync: this);
    Future.microtask(_verileriYukle);
  }

  @override
  void dispose() {
    _sekmeDenetleyici.dispose();
    super.dispose();
  }

  Future<void> _verileriYukle() async {
    setState(() => _yukleniyor = true);
    final depo = ref.read(odaDeposuProvider);
    final davetSonuc = await depo.gelenGrupDavetleriniGetir();
    final istekSonuc = await depo.yonettigimOdaIstekleriniGetir();
    if (!mounted) return;
    setState(() {
      _davetler = switch (davetSonuc) {
        Basarili<List<GrupDavetiModeli>>(:final veri) => veri,
        _ => const [],
      };
      _istekler = switch (istekSonuc) {
        Basarili<List<YonetilenIstekModeli>>(:final veri) => veri,
        _ => const [],
      };
      _yukleniyor = false;
    });
  }

  Future<void> _davetiYanitla(GrupDavetiModeli davet, bool kabulEt) async {
    setState(() => _islemdekiIdler.add(davet.davetId));
    final sonuc = await ref.read(odaDeposuProvider).grupDavetiniYanitla(
          davetId: davet.davetId,
          kabulEt: kabulEt,
        );
    if (!mounted) return;
    setState(() => _islemdekiIdler.remove(davet.davetId));

    switch (sonuc) {
      case Basarili<String?>(:final veri):
        setState(() {
          _davetler =
              _davetler.where((d) => d.davetId != davet.davetId).toList();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              kabulEt
                  ? context.metinler.inviteAcceptedMsg(davet.odaAdi)
                  : context.metinler.inviteRejectedMsg,
            ),
            action: kabulEt && veri != null
                ? SnackBarAction(
                    label: context.metinler.openRoom,
                    onPressed: () => context.push(UygulamaRotalari.oda(veri)),
                  )
                : null,
          ),
        );
      case Basarisiz<String?>(:final hata):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(hata.kullaniciMesaji)),
        );
    }
  }

  Future<void> _istegiYanitla(YonetilenIstekModeli istek, bool onayla) async {
    setState(() => _islemdekiIdler.add(istek.istekId));
    final sonuc = await ref.read(odaDeposuProvider).katilimIsteginiYanitla(
          istekId: istek.istekId,
          onayla: onayla,
        );
    if (!mounted) return;
    setState(() => _islemdekiIdler.remove(istek.istekId));

    switch (sonuc) {
      case Basarili<void>():
        setState(() {
          _istekler =
              _istekler.where((i) => i.istekId != istek.istekId).toList();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              onayla
                  ? context.metinler.requestApprovedMsg(
                      istek.gorunenAd,
                      istek.odaAdi,
                    )
                  : context.metinler.requestRejectedMsg,
            ),
          ),
        );
      case Basarisiz<void>(:final hata):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(hata.kullaniciMesaji)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        foregroundColor: t.anaMetin,
        title: Text(
          context.metinler.requestsAndInvites,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        bottom: TabBar(
          controller: _sekmeDenetleyici,
          indicatorColor: t.anaVurgu,
          labelColor: t.anaVurgu,
          unselectedLabelColor: t.ikincilMetin,
          tabs: [
            Tab(text: context.metinler.incomingInvitesTab(_davetler.length)),
            Tab(text: context.metinler.roomRequestsTab(_istekler.length)),
          ],
        ),
      ),
      govde: _yukleniyor
          ? Center(child: CircularProgressIndicator(color: t.anaVurgu))
          : TabBarView(
              controller: _sekmeDenetleyici,
              children: [
                _gelenDavetlerListesi(t),
                _odaIstekleriListesi(t),
              ],
            ),
    );
  }

  Widget _gelenDavetlerListesi(UygulamaRenkTokenlari t) {
    if (_davetler.isEmpty) {
      return _bosDurum(
        t,
        ikon: LucideIcons.mailOpen,
        baslik: context.metinler.noPendingInvitesTitle,
        aciklama: context.metinler.noPendingInvitesDesc,
      );
    }
    return RefreshIndicator(
      color: t.anaVurgu,
      onRefresh: _verileriYukle,
      child: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: _davetler.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final d = _davetler[i];
          final mesgul = _islemdekiIdler.contains(d.davetId);
          return CamKart(
            icBosluk: const EdgeInsets.all(14),
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AvatarBileseni(
                      ad: d.odaAdi,
                      fotoUrl: d.odaAvatarUrl,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            d.odaAdi,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            context.metinler.invitedYouMsg(
                              d.davetEdenAd,
                              d.davetEdenKullaniciAdi,
                            ),
                            style: TextStyle(
                              color: t.ikincilMetin,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      TarihBicimleyici.sohbetListesiZamani(d.olusturulmaZamani),
                      style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed:
                            mesgul ? null : () => _davetiYanitla(d, false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.hataKirmizi,
                          side: BorderSide(color: t.hataKirmizi),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(LucideIcons.x, size: 16),
                        label: Text(context.metinler.reject),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed:
                            mesgul ? null : () => _davetiYanitla(d, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: t.anaVurgu,
                          foregroundColor: t.vurguUstuMetin,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: mesgul
                            ? SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: t.vurguUstuMetin,
                                ),
                              )
                            : const Icon(LucideIcons.check, size: 16),
                        label: Text(context.metinler.accept),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _odaIstekleriListesi(UygulamaRenkTokenlari t) {
    if (_istekler.isEmpty) {
      return _bosDurum(
        t,
        ikon: LucideIcons.userCheck,
        baslik: context.metinler.noPendingRequestsTitle,
        aciklama: context.metinler.noPendingRequestsDesc,
      );
    }
    return RefreshIndicator(
      color: t.anaVurgu,
      onRefresh: _verileriYukle,
      child: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: _istekler.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final istek = _istekler[i];
          final mesgul = _islemdekiIdler.contains(istek.istekId);
          return CamKart(
            icBosluk: const EdgeInsets.all(14),
            cocuk: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    AvatarBileseni(ad: istek.gorunenAd, yaricap: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            istek.gorunenAd,
                            style: TextStyle(
                              color: t.anaMetin,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            '@${istek.kullaniciAdi}',
                            style: TextStyle(
                              color: t.ikincilMetin,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    EtiketRozeti(
                      metin: istek.odaAdi,
                      renk: t.ikincilVurgu,
                      ikon: LucideIcons.users,
                      kucukMu: true,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed:
                            mesgul ? null : () => _istegiYanitla(istek, false),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: t.hataKirmizi,
                          side: BorderSide(color: t.hataKirmizi),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: const Icon(LucideIcons.x, size: 16),
                        label: Text(context.metinler.reject),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed:
                            mesgul ? null : () => _istegiYanitla(istek, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: t.anaVurgu,
                          foregroundColor: t.vurguUstuMetin,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        icon: mesgul
                            ? SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: t.vurguUstuMetin,
                                ),
                              )
                            : const Icon(LucideIcons.check, size: 16),
                        label: Text(context.metinler.approve),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _bosDurum(
    UygulamaRenkTokenlari t, {
    required IconData ikon,
    required String baslik,
    required String aciklama,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: CamKart(
          cocuk: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(ikon, size: 36, color: t.ikincilMetin),
              const SizedBox(height: 12),
              Text(
                baslik,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                aciklama,
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
