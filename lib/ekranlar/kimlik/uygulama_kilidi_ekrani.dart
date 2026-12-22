import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/sunum/uygulama_kilidi_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 4 — Biyometrik / PIN Uygulama Kilidi Ekranı (`/lock`).
class UygulamaKilidiEkrani extends ConsumerStatefulWidget {
  /// [UygulamaKilidiEkrani] oluşturur.
  const UygulamaKilidiEkrani({this.hedefYol, super.key});

  /// Kilit açıldığında yönlendirilecek saklı Deep Link adresi.
  final String? hedefYol;

  @override
  ConsumerState<UygulamaKilidiEkrani> createState() =>
      _UygulamaKilidiEkraniState();
}

class _UygulamaKilidiEkraniState extends ConsumerState<UygulamaKilidiEkrani> {
  bool _deniyor = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _kilidiAc());
  }

  Future<void> _kilidiAc() async {
    if (_deniyor) return;
    setState(() => _deniyor = true);
    final acildi =
        await ref.read(uygulamaKilidiProvider.notifier).kilidiAc();
    if (!mounted) return;
    setState(() => _deniyor = false);
    if (acildi) {
      context.go(widget.hedefYol ?? UygulamaRotalari.anaSayfa);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      ortamIsigiGoster: true,
      govde: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: t.yuzey,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: t.anaVurgu.withValues(alpha: 0.45),
                    width: 2,
                  ),
                ),
                child: Icon(
                  LucideIcons.fingerprintPattern,
                  size: 38,
                  color: t.anaVurgu,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                context.metinler.lockTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                context.metinler.lockSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
              ),
              const SizedBox(height: 28),
              AnaButon(
                etiket: context.metinler.lockUnlockButton,
                ikon: LucideIcons.shieldCheck,
                yukleniyorMu: _deniyor,
                tiklandiginda: _kilidiAc,
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.shieldCheck, size: 14, color: t.ikincilMetin),
                  const SizedBox(width: 6),
                  Text(
                    context.metinler.biometricActiveNote,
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
}
