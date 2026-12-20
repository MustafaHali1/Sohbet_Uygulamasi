import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/cam_kart.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/odalar/domain/oda_modelleri.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Ekran 5 — Ana Ekran: Sohbetler Listesi (`/home`).
///
/// Stitch Referansı: `ekran_5_sohbetler_ana_ekran` (4 filtre çipi, hızlı
/// kısayollar, Streak rozetli oda satırları ve 3'lü alt gezinme çubuğu).
class SohbetlerAnaEkrani extends ConsumerStatefulWidget {
  /// [SohbetlerAnaEkrani] oluşturur.
  const SohbetlerAnaEkrani({super.key});

  @override
  ConsumerState<SohbetlerAnaEkrani> createState() => _SohbetlerAnaEkraniState();
}

class _SohbetlerAnaEkraniState extends ConsumerState<SohbetlerAnaEkrani> {
  int _seciliFiltre = 0; // 0: Tümü, 1: Okunmamış, 2: Gruplar, 3: Kişiler
  int _bekleyenIstekSayisi = 0;
  RealtimeChannel? _canliKanal;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      await _yenile();
      _canliMesajDinleyiciyiBaslat();
    });
  }

  void _canliMesajDinleyiciyiBaslat() {
    try {
      final istemci = ref.read(supabaseIstemciProvider);
      _canliKanal = istemci
          .channel('sohbet_listesi_canli')
          .onPostgresChanges(
            event: PostgresChangeEvent.insert,
            schema: 'public',
            table: 'messages',
            callback: (_) {
              if (mounted) _yenile();
            },
          )
          .subscribe();
    } on Object {
      // Test ortamında Supabase başlatılmamış olabilir.
    }
  }

  @override
  void dispose() {
    final kanal = _canliKanal;
    if (kanal != null) {
      ref.read(supabaseIstemciProvider).removeChannel(kanal);
    }
    super.dispose();
  }

  Future<void> _yenile() async {
    await ref
        .read(rehberServisiProvider)
        .rehberiYukle(izinIste: true, zorlaYenile: true);
    final depo = ref.read(odaDeposuProvider);
    await depo.odalariSunucudanSenkronizeEt();
    final sayi = await depo.bekleyenBildirimSayisiGetir();
    if (!mounted) return;
    setState(() => _bekleyenIstekSayisi = sayi);
  }

  List<OdaModeli> _filtrele(List<OdaModeli> odalar) {
    return switch (_seciliFiltre) {
      1 => odalar.where((o) => o.okunmamisSayisi > 0).toList(),
      2 => odalar.where((o) => o.tur == OdaTuru.grup).toList(),
      3 => odalar.where((o) => o.tur == OdaTuru.birebir).toList(),
      _ => odalar,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final odaAkisi = ref.watch(odaDeposuProvider).odalariIzle(arsivli: false);

    return UygulamaIskeleti(
      ustBar: AppBar(
        backgroundColor: t.yuzey,
        elevation: 0,
        title: Text(
          context.metinler.chatsTitle,
          style: TextStyle(
            color: t.anaMetin,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            tooltip: context.metinler.requestsAndInvites,
            onPressed: () async {
              await context.push(UygulamaRotalari.istekler);
              if (mounted) await _yenile();
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(LucideIcons.bell, color: t.anaMetin, size: 21),
                if (_bekleyenIstekSayisi > 0)
                  Positioned(
                    right: -4,
                    top: -4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: t.hataKirmizi,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        _bekleyenIstekSayisi > 9
                            ? '9+'
                            : '$_bekleyenIstekSayisi',
                        style: TextStyle(
                          color: t.vurguUstuMetin,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(LucideIcons.circlePlus, color: t.anaMetin, size: 22),
            tooltip: context.metinler.newChatOrRoom,
            onPressed: () async {
              await context.push(UygulamaRotalari.yeniOda);
              if (mounted) await _yenile();
            },
          ),
        ],
      ),
      govde: StreamBuilder<List<OdaModeli>>(
        stream: odaAkisi,
        builder: (context, anlik) {
          final tumOdalar = anlik.data ?? const [];
          final kayitliOda = tumOdalar
              .where((o) => o.tur == OdaTuru.kayitliMesajlar)
              .firstOrNull;
          final liste = _filtrele(tumOdalar);
          final cevrimiciSeti =
              ref.watch(cevrimiciKullanicilarProvider).value ??
                  const <String>{};
          final dmKarsiHaritasi =
              ref.watch(dmKarsiKullanicilarProvider).value ??
                  const <String, String>{};

          return Column(
            children: [
              _filtreCipSeridi(t),
              _hizliKisayolSeridi(t, kayitliOda),
              Expanded(
                child: liste.isEmpty
                    ? _bosDurum(t)
                    : RefreshIndicator(
                        color: t.anaVurgu,
                        onRefresh: _yenile,
                        child: ListView.separated(
                          padding: const EdgeInsets.fromLTRB(12, 6, 12, 16),
                          itemCount: liste.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 8),
                          itemBuilder: (_, i) {
                            final oda = liste[i];
                            final karsiId = dmKarsiHaritasi[oda.id];
                            final cevrimici = oda.tur == OdaTuru.birebir &&
                                karsiId != null &&
                                cevrimiciSeti.contains(karsiId);
                            return _OdaSatiri(
                              oda: oda,
                              cevrimiciMi: cevrimici,
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      altBar: NavigationBar(
        backgroundColor: t.yuzey,
        indicatorColor: t.anaVurgu.withValues(alpha: 0.18),
        onDestinationSelected: (indeks) {
          if (indeks == 1) context.push('/starred');
          if (indeks == 2) context.push(UygulamaRotalari.ayarlar);
        },
        destinations: [
          NavigationDestination(
            icon: Icon(LucideIcons.messageSquare, color: t.ikincilMetin),
            selectedIcon: Icon(LucideIcons.messageSquare, color: t.anaVurgu),
            label: context.metinler.tabChats,
          ),
          NavigationDestination(
            icon: Icon(LucideIcons.star, color: t.ikincilMetin),
            selectedIcon: Icon(LucideIcons.star, color: t.anaVurgu),
            label: context.metinler.tabStarred,
          ),
          NavigationDestination(
            icon: Icon(LucideIcons.settings, color: t.ikincilMetin),
            selectedIcon: Icon(LucideIcons.settings, color: t.anaVurgu),
            label: context.metinler.tabSettings,
          ),
        ],
      ),
    );
  }

  Widget _filtreCipSeridi(UygulamaRenkTokenlari t) {
    final m = context.metinler;
    final filtreAdlari = [
      m.filterAll,
      m.filterUnread,
      m.filterGroups,
      m.filterPeople,
    ];
    return SizedBox(
      height: 46,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        scrollDirection: Axis.horizontal,
        itemCount: filtreAdlari.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final aktif = _seciliFiltre == i;
          return GestureDetector(
            onTap: () => setState(() => _seciliFiltre = i),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: aktif ? t.anaVurgu : t.yuzey,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: aktif ? t.anaVurgu : t.inceKenarlik,
                ),
              ),
              child: Text(
                filtreAdlari[i],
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
    );
  }

  Widget _hizliKisayolSeridi(UygulamaRenkTokenlari t, OdaModeli? kayitliOda) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
      child: Row(
        children: [
          _kisayolHapi(
            t,
            LucideIcons.notebookPen,
            context.metinler.savedMessages,
            () {
              if (kayitliOda != null) {
                context.push(UygulamaRotalari.oda(kayitliOda.id));
              }
            },
          ),
          const SizedBox(width: 8),
          _kisayolHapi(
            t,
            LucideIcons.archive,
            context.metinler.archive,
            () => context.push('/archived'),
          ),
        ],
      ),
    );
  }

  Widget _kisayolHapi(
    UygulamaRenkTokenlari t,
    IconData ikon,
    String baslik,
    VoidCallback tikla,
  ) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: tikla,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: t.yuzey,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: t.inceKenarlik),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(ikon, size: 14, color: t.ikincilVurgu),
              const SizedBox(width: 6),
              Text(
                baslik,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bosDurum(UygulamaRenkTokenlari t) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: CamKart(
          cocuk: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(LucideIcons.messagesSquare, size: 36, color: t.ikincilMetin),
              const SizedBox(height: 12),
              Text(
                context.metinler.emptyChatsTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                context.metinler.emptyChatsSubtitle,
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

class _OdaSatiri extends StatelessWidget {
  const _OdaSatiri({required this.oda, required this.cevrimiciMi});

  final OdaModeli oda;
  final bool cevrimiciMi;

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push(UygulamaRotalari.oda(oda.id)),
      child: CamKart(
        icBosluk: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        cocuk: Row(
          children: [
            AvatarBileseni(
              ad: oda.ad,
              fotoUrl: oda.avatarUrl,
              cevrimiciMi: cevrimiciMi,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (oda.sabitliMi) ...[
                        Icon(LucideIcons.pin, size: 12, color: t.ikincilMetin),
                        const SizedBox(width: 4),
                      ],
                      Flexible(
                        child: Text(
                          oda.tur == OdaTuru.kayitliMesajlar
                              ? context.metinler.savedMessages
                              : oda.ad,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: t.anaMetin,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      if (oda.seriSayaci > 0) ...[
                        const SizedBox(width: 6),
                        EtiketRozeti(
                          metin: context.metinler.daysStreak(oda.seriSayaci),
                          renk: t.rozetVurgu,
                          ikon: LucideIcons.flame,
                          kucukMu: true,
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    context.sonMesajOnizlemesi(oda.sonMesajOnizleme),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.ikincilMetin, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  TarihBicimleyici.sohbetListesiZamani(
                    oda.guncellenmeZamani,
                    dunMetni: context.metinler.yesterday,
                  ),
                  style: TextStyle(color: t.ikincilMetin, fontSize: 11),
                ),
                if (oda.okunmamisSayisi > 0) ...[
                  const SizedBox(height: 6),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: t.anaVurgu,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${oda.okunmamisSayisi}',
                      style: TextStyle(
                        color: t.vurguUstuMetin,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
