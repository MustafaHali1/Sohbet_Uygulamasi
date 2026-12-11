import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/bilesenler/uygulama_iskeleti.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/hazir_temalar.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/kontrast_koruyucu.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/tema_denetleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

void main() {
  group('KontrastKoruyucu — WCAG 2.1 Matematiksel Garanti', () {
    test('hazır 9 temanın tamamı WCAG AA (>= 4.5:1) kontrastını sağlar', () {
      for (final tema in HazirTemalar.tumu) {
        final gelenOpak = Color.alphaBlend(tema.gelenBalon, tema.zemin);
        final gidenOpak = Color.alphaBlend(tema.gidenBalon, tema.zemin);

        final gelenKontrast =
            KontrastKoruyucu.kontrastOrani(tema.anaMetin, gelenOpak);
        final gidenKontrast =
            KontrastKoruyucu.kontrastOrani(tema.gidenBalonMetin, gidenOpak);

        expect(
          gelenKontrast,
          greaterThanOrEqualTo(4.5),
          reason: '${tema.ad} gelen balon kontrastı yetersiz: $gelenKontrast',
        );
        expect(
          gidenKontrast,
          greaterThanOrEqualTo(4.5),
          reason: '${tema.ad} giden balon kontrastı yetersiz: $gidenKontrast',
        );
      }
    });

    test('AI Tema Stüdyosu bozuk/okunmayan renk döndürse bile otomatik düzeltilir', () {
      final konteyner = ProviderContainer();
      addTearDown(konteyner.dispose);

      // Kötü AI çıktısı: açık sarı giden balon üstüne beyaz metin + beyaz zemin üstüne açık gri metin
      konteyner.read(temaDenetleyiciProvider.notifier).aiTemasiUygula(
        {
          'pattern': 'verticalStripes',
          'is_glass_mode': true,
          'stripe_primary': '#0D255B',
          'stripe_secondary': '#FACC15',
          'tokens': {
            'bgCanvas': '#FFFFFF',
            'bgSurface': '#FFFFFF',
            'bubbleIncoming': '#F1F5F9',
            'bubbleOutgoing': '#FACC15',
            'accentPrimary': '#FACC15',
            'accentSecondary': '#0D255B',
            'accentHighlight': '#FACC15',
            'textPrimary': '#EEEEEE', // Okunmayan çok açık gri!
            'textSecondary': '#64748B',
            'borderSubtle': '#E2E8F0',
          },
        },
        ad: 'AI Test Takımı',
      );

      final sonuc = konteyner.read(temaDenetleyiciProvider);
      expect(sonuc.desenTipi, FormaDesenTipi.dikeyCubuklu);
      expect(
        KontrastKoruyucu.kontrastOrani(sonuc.anaMetin, sonuc.zemin),
        greaterThanOrEqualTo(7.0),
      );
      expect(
        KontrastKoruyucu.kontrastOrani(sonuc.gidenBalonMetin, sonuc.gidenBalon),
        greaterThanOrEqualTo(4.5),
      );
    });
  });

  testWidgets('UygulamaIskeleti takım forma modunda FormaDesenCizici ile çizilir',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: TemaDenetleyici.materialTemaUret(HazirTemalar.barcelona),
        home: const UygulamaIskeleti(
          govde: Center(child: Text('Blaugrana Test')),
        ),
      ),
    );

    expect(find.text('Blaugrana Test'), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });
}
