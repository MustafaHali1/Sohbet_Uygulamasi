import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:path/path.dart' as p;
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/medya_gorunurlugu_yoneticisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/yardimcilar/tarih_bicimleyici.dart';
import 'package:sohbet_uygulamasi/uygulama/yonlendirici/uygulama_yonlendirici.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('tr_TR');
  });

  group('GoRouter 5-Adımlı Yönlendirme Kararı', () {
    test('oturum yüklenirken /splash ekranına yönlendirir', () {
      final sonuc = yonlendirmeKarariVer(
        hedefYol: '/rooms/oda-1',
        oturumYukleniyorMu: true,
        oturumAcikMi: false,
        biyometrikKilitAktifMi: false,
        uygulamaKilitliMi: false,
      );
      expect(sonuc, UygulamaRotalari.acilis);
    });

    test('misafir kullanıcıyı hedef Deep Linki saklayarak /auth/login e atar', () {
      final sonuc = yonlendirmeKarariVer(
        hedefYol: '/rooms/oda-1?msg=m99',
        oturumYukleniyorMu: false,
        oturumAcikMi: false,
        biyometrikKilitAktifMi: false,
        uygulamaKilitliMi: false,
      );
      expect(sonuc, startsWith('/auth/login?next='));
      expect(Uri.decodeComponent(sonuc!), contains('/rooms/oda-1?msg=m99'));
    });

    test('biyometrik kilitliyken /lock ekranına yönlendirir ve Deep Linki korur', () {
      final sonuc = yonlendirmeKarariVer(
        hedefYol: '/rooms/oda-1?msg=m99',
        oturumYukleniyorMu: false,
        oturumAcikMi: true,
        biyometrikKilitAktifMi: true,
        uygulamaKilitliMi: true,
      );
      expect(sonuc, startsWith('/lock?next='));
      expect(Uri.decodeComponent(sonuc!), contains('/rooms/oda-1?msg=m99'));
    });

    test('oturum açık ve kilit açıkken hedef sohbet odasına izin verir', () {
      final sonuc = yonlendirmeKarariVer(
        hedefYol: '/rooms/oda-1?msg=m99',
        oturumYukleniyorMu: false,
        oturumAcikMi: true,
        biyometrikKilitAktifMi: true,
        uygulamaKilitliMi: false,
      );
      expect(sonuc, isNull);
    });

    test('oturum açıkken /auth/login isteyen kullanıcıyı /home a yönlendirir', () {
      final sonuc = yonlendirmeKarariVer(
        hedefYol: UygulamaRotalari.giris,
        oturumYukleniyorMu: false,
        oturumAcikMi: true,
        biyometrikKilitAktifMi: false,
        uygulamaKilitliMi: false,
      );
      expect(sonuc, UygulamaRotalari.anaSayfa);
    });
  });

  group('Medya Görünürlüğü & .nomedia Özel Önbellek', () {
    test('oda ezmesi global ayarı öncelikli olarak ezer', () {
      expect(
        MedyaGorunurluguYoneticisi.etkinGorunurlukHesapla(
          odaEzmesi: false,
          globalVarsayilan: true,
        ),
        isFalse,
      );
      expect(
        MedyaGorunurluguYoneticisi.etkinGorunurlukHesapla(
          odaEzmesi: true,
          globalVarsayilan: false,
        ),
        isTrue,
      );
      expect(
        MedyaGorunurluguYoneticisi.etkinGorunurlukHesapla(
          odaEzmesi: null,
          globalVarsayilan: true,
        ),
        isTrue,
      );
    });

    test('.nomedia dosyası oluşturulur ve eksik .part indirmesi reddedilir', () async {
      final geciciKok = await Directory.systemTemp.createTemp('sohbet_cache_');
      addTearDown(() => geciciKok.delete(recursive: true));

      final yonetici = OzelMedyaOnbellekYoneticisi(
        kokDizinSaglayici: () async => geciciKok,
        azamiBayt: 1024,
      );

      final kok = await yonetici.ozelMedyaKokDiziniHazirla();
      expect(File(p.join(kok.path, '.nomedia')).existsSync(), isTrue);

      final hedef = await yonetici.hedefDosyaYolu(
        odaId: 'oda-1',
        ekId: 'ek-1',
        uzanti: 'pdf',
      );
      final partDosya = File('${hedef.path}.part');
      await partDosya.writeAsBytes([1, 2, 3]);

      final eksikSonuc = await yonetici.atomikTamamla(
        geciciPartDosyasi: partDosya,
        hedefDosya: hedef,
        beklenenBoyutBayt: 100,
      );
      expect(eksikSonuc, isA<Basarisiz<File>>());
      expect(partDosya.existsSync(), isFalse);
    });
  });

  group('TarihBicimleyici (tr_TR)', () {
    test('milisaniyeyi 0:24 biçimine çevirir', () {
      expect(TarihBicimleyici.sureBicimle(24000), '0:24');
      expect(TarihBicimleyici.sureBicimle(125000), '2:05');
    });

    test('bugün ve dün etiketlerini doğru üretir', () {
      final simdi = DateTime(2026, 12, 11, 16, 30);
      expect(TarihBicimleyici.gunAyirici(simdi, simdi: simdi), 'Bugün');
      expect(
        TarihBicimleyici.gunAyirici(
          DateTime(2026, 12, 10, 9),
          simdi: simdi,
        ),
        'Dün',
      );
    });
  });
}
