import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/guvenli_depo.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/etiket_rozeti.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 12 — Tam Ekran Medya & `FLAG_SECURE` Korumalı Bir Kez Görüntüle Ekranı.
class MedyaOnizlemeEkrani extends StatefulWidget {
  /// [MedyaOnizlemeEkrani] oluşturur.
  const MedyaOnizlemeEkrani({
    required this.baslik,
    this.tekSeferlikMi = false,
    super.key,
  });

  final String baslik;
  final bool tekSeferlikMi;

  @override
  State<MedyaOnizlemeEkrani> createState() => _MedyaOnizlemeEkraniState();
}

class _MedyaOnizlemeEkraniState extends State<MedyaOnizlemeEkrani> {
  final _ekranGuvenligi = const EkranGuvenligiServisi();

  @override
  void initState() {
    super.initState();
    if (widget.tekSeferlikMi) {
      _ekranGuvenligi.korumaAc();
    }
  }

  @override
  void dispose() {
    if (widget.tekSeferlikMi) {
      _ekranGuvenligi.korumaKapat();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      appBar: AppBar(
        backgroundColor: Colors.black.withValues(alpha: 0.7),
        foregroundColor: Colors.white,
        title: Text(widget.baslik, style: const TextStyle(fontSize: 15)),
        actions: [
          if (widget.tekSeferlikMi)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: EtiketRozeti(
                  metin: context.metinler.viewOnceBadge,
                  renk: t.rozetVurgu,
                  ikon: LucideIcons.eyeOff,
                  kucukMu: true,
                ),
              ),
            ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.tekSeferlikMi ? LucideIcons.shieldAlert : LucideIcons.image,
              size: 48,
              color: Colors.white70,
            ),
            const SizedBox(height: 12),
            Text(
              widget.tekSeferlikMi
                  ? context.metinler.screenshotProtectionActive
                  : context.metinler.fullscreenMediaPreview,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
