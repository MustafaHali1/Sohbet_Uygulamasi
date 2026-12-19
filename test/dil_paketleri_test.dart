import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/l10n/app_localizations.dart';
import 'package:sohbet_uygulamasi/uygulama/dil/dil_denetleyici.dart';

void main() {
  group('Dil Paketleri & Telefon Dili Testleri', () {
    test('7 ARB dosyasının tamamı aynı anahtarlara sahiptir', () {
      final diller = ['tr', 'en', 'ar', 'es', 'ru', 'fr', 'de'];
      Set<String>? referansAnahtarlar;

      for (final kod in diller) {
        final dosya = File('lib/l10n/app_$kod.arb');
        expect(dosya.existsSync(), isTrue, reason: 'app_$kod.arb eksik');
        final harita =
            jsonDecode(dosya.readAsStringSync()) as Map<String, dynamic>;
        final anahtarlar =
            harita.keys.where((k) => !k.startsWith('@')).toSet();
        if (referansAnahtarlar == null) {
          referansAnahtarlar = anahtarlar;
        } else {
          expect(
            anahtarlar,
            equals(referansAnahtarlar),
            reason: 'app_$kod.arb anahtarları app_tr.arb ile uyuşmuyor',
          );
        }
      }
    });

    test('DilDenetleyici varsayılan olarak Telefon Dili (system) kullanır', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final baslangic = container.read(dilDenetleyiciProvider);
      expect(baslangic.secilenKod, 'system');
      expect(baslangic.seciliLocale, isNull);

      await container.read(dilDenetleyiciProvider.notifier).dilSec('ar');
      final arapca = container.read(dilDenetleyiciProvider);
      expect(arapca.secilenKod, 'ar');
      expect(arapca.seciliLocale, const Locale('ar'));

      await container.read(dilDenetleyiciProvider.notifier).dilSec('system');
      final tekrarSistem = container.read(dilDenetleyiciProvider);
      expect(tekrarSistem.seciliLocale, isNull);
    });

    test('cihazDiliniCoz telefon dilini eşler veya desteklenmiyorsa en yedeğine düşer', () {
      expect(
        DilDenetleyici.cihazDiliniCoz(
          const Locale('ar', 'SA'),
          UygulamaMetinleri.supportedLocales,
        ).languageCode,
        'ar',
      );
      expect(
        DilDenetleyici.cihazDiliniCoz(
          const Locale('ru', 'RU'),
          UygulamaMetinleri.supportedLocales,
        ).languageCode,
        'ru',
      );
      expect(
        DilDenetleyici.cihazDiliniCoz(
          const Locale('ja', 'JP'),
          UygulamaMetinleri.supportedLocales,
        ).languageCode,
        'en',
      );
    });
  });
}
