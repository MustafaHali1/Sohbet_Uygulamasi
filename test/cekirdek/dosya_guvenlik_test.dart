import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/guvenlik/dosya_guvenlik_dogrulayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yapilandirma/ortam_degiskenleri.dart';

void main() {
  const dogrulayici = DosyaGuvenlikDogrulayici();

  group('DosyaGuvenlikDogrulayici — 500 MB & Magic Byte Koruması', () {
    test('geçerli PDF dosyası (%PDF imzası) kabul edilir', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'rapor.pdf',
        dosyaBoyutuBayt: 1024 * 500,
        baslikBaytlari: Uint8List.fromList([0x25, 0x50, 0x44, 0x46, 0x2D]),
      );

      expect(sonuc, isA<Basarili<String>>());
      expect((sonuc as Basarili<String>).veri, 'application/pdf');
    });

    test('500 MB üstü dosya ağa çıkmadan reddedilir', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'buyuk.pdf',
        dosyaBoyutuBayt: UygulamaSinirlari.azamiDosyaBoyutuBayt + 1,
        baslikBaytlari: Uint8List.fromList([0x25, 0x50, 0x44, 0x46]),
      );

      expect(sonuc, isA<Basarisiz<String>>());
      expect((sonuc as Basarisiz<String>).hata, isA<DogrulamaHatasi>());
    });

    test('uzantısı .pdf yapılmış .exe (MZ imzası) Magic Byte ile yakalanır', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'sahte_not.pdf',
        dosyaBoyutuBayt: 2048,
        baslikBaytlari: Uint8List.fromList([0x4D, 0x5A, 0x90, 0x00]),
      );

      expect(sonuc, isA<Basarisiz<String>>());
      expect((sonuc as Basarisiz<String>).hata, isA<DogrulamaHatasi>());
    });

    test('geçerli .apk (ZIP/PK imzası) kabul edilir', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'uygulama.apk',
        dosyaBoyutuBayt: 4096,
        baslikBaytlari: Uint8List.fromList([0x50, 0x4B, 0x03, 0x04]),
      );

      expect(sonuc, isA<Basarili<String>>());
      expect(
        (sonuc as Basarili<String>).veri,
        'application/vnd.android.package-archive',
      );
    });

    test('yasaklı .sh betik dosyası doğrudan reddedilir', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'betik.sh',
        dosyaBoyutuBayt: 512,
        baslikBaytlari: Uint8List.fromList([0x23, 0x21, 0x2F, 0x62]),
      );

      expect(sonuc, isA<Basarisiz<String>>());
    });

    test('geçerli PNG imzası kabul edilir', () {
      final sonuc = dogrulayici.dogrula(
        dosyaAdi: 'ekran.png',
        dosyaBoyutuBayt: 4096,
        baslikBaytlari: Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D]),
      );

      expect(sonuc, isA<Basarili<String>>());
      expect((sonuc as Basarili<String>).veri, 'image/png');
    });
  });
}
