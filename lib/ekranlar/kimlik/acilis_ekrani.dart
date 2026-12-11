import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 1 — Minimalist Açılış / Splash Ekranı (`/splash`).
///
/// Kural 18: AI görseli yerine saf geometrik vektör logo çerçevesi kullanır.
class AcilisEkrani extends StatelessWidget {
  /// [AcilisEkrani] oluşturur.
  const AcilisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return UygulamaIskeleti(
      govde: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: t.yuzey,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: t.inceKenarlik),
                ),
                child: Icon(
                  LucideIcons.messageSquare,
                  size: 34,
                  color: t.anaVurgu,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Sohbet',
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 140,
                child: LinearProgressIndicator(
                  minHeight: 3,
                  borderRadius: BorderRadius.circular(4),
                  color: t.anaVurgu,
                  backgroundColor: t.inceKenarlik,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Güvenli oturum doğrulanıyor...',
                style: TextStyle(color: t.ikincilMetin, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
