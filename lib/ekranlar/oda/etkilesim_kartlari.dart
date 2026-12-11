import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';
import 'package:sohbet_uygulamasi/uygulama/bagimliliklar/uygulama_saglayicilari.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// M5 — Anket & Quiz etkileşimli kartı.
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
  Map<String, int> _oylar = const {};
  String? _secimim;

  @override
  void initState() {
    super.initState();
    _oylariYukle();
  }

  Future<void> _oylariYukle() async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final sonuc = await ref.read(etkilesimDeposuProvider).oyOzetiniGetir(id);
    if (!mounted) return;
    if (sonuc case Basarili<Map<String, int>>(:final veri)) {
      setState(() => _oylar = veri);
    }
  }

  Future<void> _oyVer(String optId) async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    setState(() => _secimim = optId);
    final tekli = !(widget.mesaj.ustveri['allow_multiple'] as bool? ?? false);
    await ref.read(etkilesimDeposuProvider).oyKullan(
          mesajId: id,
          secenekId: optId,
          tekSecimMi: tekli,
        );
    await _oylariYukle();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;
    final soru = (widget.mesaj.ustveri['question'] as String?) ??
        widget.mesaj.icerik ??
        'Anket';
    final quizMi = (widget.mesaj.ustveri['is_quiz'] as bool?) ?? false;
    final dogruId = widget.mesaj.ustveri['correct_option_id'] as String?;
    final secenekler = (widget.mesaj.ustveri['options'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    final toplamOy = _oylar.values.fold<int>(0, (a, b) => a + b);

    return SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                quizMi ? LucideIcons.helpCircle : LucideIcons.barChart2,
                size: 14,
                color: widget.metinRengi,
              ),
              const SizedBox(width: 6),
              Text(
                quizMi ? 'Mini Quiz' : 'Anket',
                style: TextStyle(
                  color: widget.metinRengi.withValues(alpha: 0.8),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              Text(
                '$toplamOy oy',
                style: TextStyle(
                  color: widget.metinRengi.withValues(alpha: 0.72),
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            soru,
            style: TextStyle(
              color: widget.metinRengi,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          for (final s in secenekler) ...[
            Builder(
              builder: (_) {
                final optId = s['id'] as String;
                final metin = (s['text'] as String?) ?? '';
                final oy = _oylar[optId] ?? 0;
                final oran = toplamOy == 0 ? 0.0 : oy / toplamOy;
                final secildi = _secimim == optId;
                final dogruMu = quizMi && _secimim != null && optId == dogruId;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => _oyVer(optId),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: widget.metinRengi.withValues(
                          alpha: secildi ? 0.22 : 0.1,
                        ),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: dogruMu
                              ? t.cevrimiciYesil
                              : widget.metinRengi.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              metin,
                              style: TextStyle(
                                color: widget.metinRengi,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          Text(
                            '${(oran * 100).round()}%',
                            style: TextStyle(
                              color: widget.metinRengi.withValues(alpha: 0.8),
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// M5 — Ortak Kontrol Listesi canlı tikleme kartı.
class KontrolListesiMesajKarti extends ConsumerStatefulWidget {
  /// [KontrolListesiMesajKarti] oluşturur.
  const KontrolListesiMesajKarti({
    required this.mesaj,
    required this.metinRengi,
    super.key,
  });

  final MesajModeli mesaj;
  final Color metinRengi;

  @override
  ConsumerState<KontrolListesiMesajKarti> createState() =>
      _KontrolListesiMesajKartiState();
}

class _KontrolListesiMesajKartiState
    extends ConsumerState<KontrolListesiMesajKarti> {
  List<Map<String, dynamic>> _maddeler = const [];

  @override
  void initState() {
    super.initState();
    _maddeleriYukle();
  }

  Future<void> _maddeleriYukle() async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final sonuc = await ref
        .read(etkilesimDeposuProvider)
        .kontrolListesiMaddeleriniGetir(id);
    if (!mounted) return;
    if (sonuc case Basarili<List<Map<String, dynamic>>>(:final veri)) {
      setState(() => _maddeler = veri);
    }
  }

  Future<void> _tikle(Map<String, dynamic> madde) async {
    final yeni = !(madde['is_done'] as bool? ?? false);
    setState(() => madde['is_done'] = yeni);
    await ref.read(etkilesimDeposuProvider).kontrolMaddesiGuncelle(
          maddeId: madde['id'] as String,
          tamamlandiMi: yeni,
        );
  }

  @override
  Widget build(BuildContext context) {
    final baslik = (widget.mesaj.ustveri['title'] as String?) ??
        widget.mesaj.icerik ??
        'Kontrol Listesi';
    final tamamlanan =
        _maddeler.where((m) => (m['is_done'] as bool?) ?? false).length;

    return SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.listChecks, size: 14, color: widget.metinRengi),
              const SizedBox(width: 6),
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
              Text(
                '$tamamlanan/${_maddeler.length}',
                style: TextStyle(
                  color: widget.metinRengi.withValues(alpha: 0.78),
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final m in _maddeler)
            InkWell(
              onTap: () => _tikle(m),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Icon(
                      (m['is_done'] as bool? ?? false)
                          ? LucideIcons.checkSquare
                          : LucideIcons.square,
                      size: 16,
                      color: widget.metinRengi,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        (m['label'] as String?) ?? '',
                        style: TextStyle(
                          color: widget.metinRengi,
                          fontSize: 13,
                          decoration: (m['is_done'] as bool? ?? false)
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// M5 — Etkinlik & RSVP kartı (`Katılıyorum` / `Belki` / `Hayır`).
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
  Map<String, int> _oylar = const {};
  String? _secimim;

  @override
  void initState() {
    super.initState();
    _yukle();
  }

  Future<void> _yukle() async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    final sonuc = await ref.read(etkilesimDeposuProvider).oyOzetiniGetir(id);
    if (!mounted) return;
    if (sonuc case Basarili<Map<String, int>>(:final veri)) {
      setState(() => _oylar = veri);
    }
  }

  Future<void> _yanitla(String kod) async {
    final id = widget.mesaj.sunucuId;
    if (id == null) return;
    setState(() => _secimim = kod);
    await ref.read(etkilesimDeposuProvider).oyKullan(
          mesajId: id,
          secenekId: kod,
          tekSecimMi: true,
        );
    await _yukle();
  }

  @override
  Widget build(BuildContext context) {
    final baslik = (widget.mesaj.ustveri['title'] as String?) ??
        widget.mesaj.icerik ??
        'Etkinlik';
    final konum = (widget.mesaj.ustveri['location'] as String?) ?? '';
    final baslangic = DateTime.tryParse(
      (widget.mesaj.ustveri['starts_at'] as String?) ?? '',
    );

    const durumlar = <(String, String)>[
      ('yes', 'Katılıyorum'),
      ('maybe', 'Belki'),
      ('no', 'Hayır'),
    ];

    return SizedBox(
      width: 255,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(LucideIcons.calendarDays, size: 15, color: widget.metinRengi),
              const SizedBox(width: 6),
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
            const SizedBox(height: 4),
            Text(
              TarihBicimleyici.tamTarihSaat(baslangic.toLocal()),
              style: TextStyle(
                color: widget.metinRengi.withValues(alpha: 0.8),
                fontSize: 12,
              ),
            ),
          ],
          if (konum.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              konum,
              style: TextStyle(
                color: widget.metinRengi.withValues(alpha: 0.72),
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
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: widget.metinRengi.withValues(
                            alpha: _secimim == kod ? 0.28 : 0.12,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '$etiket (${_oylar[kod] ?? 0})',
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
        ],
      ),
    );
  }
}
