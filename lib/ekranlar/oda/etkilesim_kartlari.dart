import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/etkilesim/veri/etkilesim_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// M5 — WhatsApp Tarzı Anket Kartı (tik kutusu, dolan bar, çoklu seçim ve Oyları Gör).
class AnketMesajKarti extends ConsumerStatefulWidget {
  /// [AnketMesajKarti] oluşturur.
  const AnketMesajKarti({
    required this.mesaj,
    required this.metinRengi,
    super.key,
  });

  final MesajModeli mesaj;
  final Color metinRengi;

  @override
  ConsumerState<AnketMesajKarti> createState() => _AnketMesajKartiState();
}

class _AnketMesajKartiState extends ConsumerState<AnketMesajKarti> {
  EtkilesimOyDurumu _durum = const EtkilesimOyDurumu(
    sayimlar: {},
    benimSecimlerim: {},
    oyVerenler: {},
  );

  @override
  void initState() {
    super.initState();
    _oylariYukle();
  }

  Future<void> _oylariYukle() async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final sonuc = await ref.read(etkilesimDeposuProvider).oyDurumunuGetir(id);
    if (!mounted) return;
    if (sonuc case Basarili<EtkilesimOyDurumu>(:final veri)) {
      setState(() => _durum = veri);
    }
  }

  Future<void> _oyVer(String optId) async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final tekli = !(widget.mesaj.ustveri['allow_multiple'] as bool? ?? true);
    await ref.read(etkilesimDeposuProvider).oyKullan(
          mesajId: id,
          secenekId: optId,
          tekSecimMi: tekli,
        );
    await _oylariYukle();
  }

  void _oylariGorAc(List<Map<String, dynamic>> secenekler) {
    final t = context.tokenlar;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              context.metinler.pollResultsTitle,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            for (final s in secenekler) ...[
              Builder(
                builder: (_) {
                  final id = s['id'] as String;
                  final ad = (s['text'] as String?) ?? '';
                  final kisiler = _durum.oyVerenler[id] ?? const [];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                ad,
                                style: TextStyle(
                                  color: t.anaMetin,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Text(
                              context.metinler.votesCount(kisiler.length),
                              style: TextStyle(
                                color: t.ikincilVurgu,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        if (kisiler.isEmpty)
                          Text(
                            context.metinler.noVotesYet,
                            style: TextStyle(
                              color: t.ikincilMetin,
                              fontSize: 12,
                            ),
                          )
                        else
                          for (final k in kisiler)
                            ListTile(
                              dense: true,
                              contentPadding: EdgeInsets.zero,
                              leading: AvatarBileseni(
                                ad: k.gorunenAd,
                                fotoUrl: k.avatarUrl,
                                yaricap: 14,
                              ),
                              title: Text(
                                k.gorunenAd,
                                style: TextStyle(
                                  color: t.anaMetin,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final soru = (widget.mesaj.ustveri['question'] as String?) ??
        widget.mesaj.icerik ??
        context.metinler.pollTitle;
    final cokluMu = (widget.mesaj.ustveri['allow_multiple'] as bool?) ?? true;
    final secenekler = (widget.mesaj.ustveri['options'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    final azamiOy = _durum.sayimlar.values.fold<int>(0, (a, b) => a > b ? a : b);

    return SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            soru,
            style: TextStyle(
              color: widget.metinRengi,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            cokluMu
                ? context.metinler.selectOneOrMore
                : context.metinler.selectSingleOption,
            style: TextStyle(
              color: widget.metinRengi.withValues(alpha: 0.7),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 10),
          for (final s in secenekler) ...[
            Builder(
              builder: (_) {
                final optId = s['id'] as String;
                final metin = (s['text'] as String?) ?? '';
                final oy = _durum.sayimlar[optId] ?? 0;
                final oran = azamiOy == 0 ? 0.0 : oy / azamiOy;
                final secili = _durum.benimSecimlerim.contains(optId);
                return InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () => _oyVer(optId),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              secili
                                  ? (cokluMu
                                      ? LucideIcons.checkSquare
                                      : LucideIcons.circleCheck)
                                  : (cokluMu
                                      ? LucideIcons.square
                                      : LucideIcons.circle),
                              size: 17,
                              color: secili
                                  ? t.cevrimiciYesil
                                  : widget.metinRengi.withValues(alpha: 0.75),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                metin,
                                style: TextStyle(
                                  color: widget.metinRengi,
                                  fontSize: 13,
                                  fontWeight: secili
                                      ? FontWeight.w600
                                      : FontWeight.w400,
                                ),
                              ),
                            ),
                            Text(
                              '$oy',
                              style: TextStyle(
                                color: widget.metinRengi.withValues(alpha: 0.8),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: oran,
                            minHeight: 6,
                            backgroundColor:
                                widget.metinRengi.withValues(alpha: 0.14),
                            valueColor: AlwaysStoppedAnimation<Color>(
                              secili
                                  ? t.cevrimiciYesil
                                  : widget.metinRengi.withValues(alpha: 0.55),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: () => _oylariGorAc(secenekler),
              style: TextButton.styleFrom(
                foregroundColor: widget.metinRengi,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                context.metinler.viewVotes,
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// M5 — WhatsApp Tarzı Etkinlik Kartı (`Gidiyorum` / `Belki` / `Gidemiyorum`).
class EtkinlikMesajKarti extends ConsumerStatefulWidget {
  /// [EtkinlikMesajKarti] oluşturur.
  const EtkinlikMesajKarti({
    required this.mesaj,
    required this.metinRengi,
    super.key,
  });

  final MesajModeli mesaj;
  final Color metinRengi;

  @override
  ConsumerState<EtkinlikMesajKarti> createState() => _EtkinlikMesajKartiState();
}

class _EtkinlikMesajKartiState extends ConsumerState<EtkinlikMesajKarti> {
  EtkilesimOyDurumu _durum = const EtkilesimOyDurumu(
    sayimlar: {},
    benimSecimlerim: {},
    oyVerenler: {},
  );

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final sonuc = await ref.read(etkilesimDeposuProvider).oyDurumunuGetir(id);
    if (!mounted) return;
    if (sonuc case Basarili<EtkilesimOyDurumu>(:final veri)) {
      setState(() => _durum = veri);
    }
  }

  Future<void> _yanitla(String kod) async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    await ref.read(etkilesimDeposuProvider).oyKullan(
          mesajId: id,
          secenekId: kod,
          tekSecimMi: true,
        );
    await _yukle();
  }

  void _katilimcilariGorAc() {
    final t = context.tokenlar;
    final basliklar = {
      'yes': context.metinler.rsvpGoing,
      'maybe': context.metinler.rsvpMaybe,
      'no': context.metinler.rsvpNotGoing,
    };
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: t.yuzey,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              context.metinler.eventResponsesTitle,
              style: TextStyle(
                color: t.anaMetin,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            for (final entry in basliklar.entries) ...[
              Text(
                '${entry.value} (${(_durum.oyVerenler[entry.key] ?? const []).length})',
                style: TextStyle(
                  color: t.ikincilVurgu,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              for (final k
                  in (_durum.oyVerenler[entry.key] ?? const <OyVerenKisi>[]))
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: AvatarBileseni(
                    ad: k.gorunenAd,
                    fotoUrl: k.avatarUrl,
                    yaricap: 14,
                  ),
                  title: Text(k.gorunenAd, style: TextStyle(color: t.anaMetin)),
                ),
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final baslik = (widget.mesaj.ustveri['title'] as String?) ??
        widget.mesaj.icerik ??
        context.metinler.eventTitle;
    final aciklama = (widget.mesaj.ustveri['description'] as String?) ?? '';
    final konum = (widget.mesaj.ustveri['location'] as String?) ?? '';
    final baslangic = DateTime.tryParse(
      (widget.mesaj.ustveri['starts_at'] as String?) ?? '',
    );

    final durumlar = <(String, String)>[
      ('yes', context.metinler.rsvpGoing),
      ('maybe', context.metinler.rsvpMaybe),
      ('no', context.metinler.rsvpNotGoing),
    ];

    return SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: widget.metinRengi.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  LucideIcons.calendarDays,
                  size: 16,
                  color: widget.metinRengi,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  baslik,
                  style: TextStyle(
                    color: widget.metinRengi,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          if (baslangic != null) ...[
            const SizedBox(height: 6),
            Text(
              TarihBicimleyici.tamTarihSaat(baslangic.toLocal()),
              style: TextStyle(
                color: widget.metinRengi.withValues(alpha: 0.85),
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (konum.isNotEmpty) ...[
            const SizedBox(height: 3),
            Row(
              children: [
                Icon(
                  LucideIcons.mapPin,
                  size: 12,
                  color: widget.metinRengi.withValues(alpha: 0.75),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    konum,
                    style: TextStyle(
                      color: widget.metinRengi.withValues(alpha: 0.8),
                      fontSize: 11,
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (aciklama.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              aciklama,
              style: TextStyle(
                color: widget.metinRengi.withValues(alpha: 0.75),
                fontSize: 11,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              for (final (kod, etiket) in durumlar)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 4),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(8),
                      onTap: () => _yanitla(kod),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 7),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: _durum.benimSecimlerim.contains(kod)
                              ? t.cevrimiciYesil.withValues(alpha: 0.35)
                              : widget.metinRengi.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$etiket (${_durum.sayimlar[kod] ?? 0})',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: widget.metinRengi,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: _katilimcilariGorAc,
              style: TextButton.styleFrom(
                foregroundColor: widget.metinRengi,
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                context.metinler.viewAttendees,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
