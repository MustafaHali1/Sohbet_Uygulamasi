import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/ekranlar/bilesenler/tema_butonu.dart';
import 'package:sohbet_uygulamasi/ozellikler/kimlik/sunum/uygulama_kilidi_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

/// Ekran 4 — Biyometrik / PIN Uygulama Kilidi Ekranı (`/lock`).
class UygulamaKilidiEkrani extends ConsumerWidget {
  /// [UygulamaKilidiEkrani] oluşturur.
  const UygulamaKilidiEkrani({this.hedefYol, super.key});

  /// Kilit açıldığında yönlendirilecek saklı Deep Link adresi.
  final String? hedefYol;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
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
                'Sohbet Kilitli',
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Devam etmek için parmak izi veya cihaz PIN kodunu doğrula.',
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
              ),
              const SizedBox(height: 28),
              AnaButon(
                etiket: 'Kilidi Aç',
                ikon: LucideIcons.shieldCheck,
                tiklandiginda: () async {
                  final acildi = await ref
                      .read(uygulamaKilidiProvider.notifier)
                      .kilidiAc();
                  if (acildi && context.mounted) {
                    context.go(hedefYol ?? UygulamaRotalari.anaSayfa);
                  }
                },
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.eyeOff, size: 14, color: t.ikincilMetin),
                  const SizedBox(width: 6),
                  Text(
                    'Ekran görüntüsü koruması aktif',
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
