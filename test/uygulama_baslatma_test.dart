import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/main.dart';

void main() {
  testWidgets('Faz 0 kök uygulaması hatasız açılır', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SohbetUygulamasi(),
      ),
    );

    expect(find.text('Sohbet — Altyapı Hazırlanıyor'), findsOneWidget);
  });

  test('Uygulama teknik sınır sabitleri mimariyle birebir eşleşir', () {
    expect(UygulamaSinirlari.azamiDosyaBoyutuBayt, 52428800);
    expect(UygulamaSinirlari.tusParcaBoyutuBayt, 6291456);
    expect(UygulamaSinirlari.azamiYerelOnbellekBayt, 524288000);
    expect(UygulamaSinirlari.mesajSayfaBoyutu, 30);
    expect(UygulamaSinirlari.gunlukAiTemaLimiti, 5);
  });
}
