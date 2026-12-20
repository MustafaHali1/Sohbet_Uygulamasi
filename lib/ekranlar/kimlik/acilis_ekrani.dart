import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/l10n/yerellestirme_uzantisi.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Ekran 1 — Minimalist Açılış / Splash Ekranı (`/splash`).
class AcilisEkrani extends StatelessWidget {
  /// [AcilisEkrani] oluşturur.
  const AcilisEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokenlar;

    return Scaffold(
      backgroundColor: t.zemin,
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
              const Spacer(),
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: t.inceKenarlik),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  'assets/ikonlar/app_icon.png',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                context.metinler.appTitle,
                style: TextStyle(
                  color: t.anaMetin,
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                context.metinler.appTagline,
                style: TextStyle(color: t.ikincilMetin, fontSize: 13),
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
                context.metinler.verifyingSession,
                textAlign: TextAlign.center,
                style: TextStyle(color: t.ikincilMetin, fontSize: 12),
              ),
            ],
          ),
        ),
        ),
      ),
    );
  }
}
