import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';
import 'package:sohbet_uygulamasi/ekranlar/kimlik/giris_kayit_ekrani.dart';
import 'package:sohbet_uygulamasi/main.dart';

void main() {
  testWidgets('Kök uygulama GoRouter ile Giriş ekranında hatasız açılır',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: SohbetUygulamasi(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(GirisKayitEkrani), findsOneWidget);
    expect(find.text('Sign In'), findsWidgets);
  });

  test('Uygulama teknik sınır sabitleri mimariyle birebir eşleşir', () {
    expect(UygulamaSinirlari.azamiDosyaBoyutuBayt, 524288000);
    expect(UygulamaSinirlari.tusParcaBoyutuBayt, 6291456);
    expect(UygulamaSinirlari.azamiYerelOnbellekBayt, 524288000);
    expect(UygulamaSinirlari.mesajSayfaBoyutu, 30);
    expect(UygulamaSinirlari.gunlukAiTemaLimiti, 5);
  });
}
