import 'dart:math';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/senkronizasyon_motoru.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';

class _SahteGonderici implements UzakSenkronGonderici {
  final List<String> gonderilenKimlikler = [];
  Sonuc<String> Function(String varlikKimligi)? davranis;

  @override
  Future<Sonuc<String>> gonder({
    required String varlikKimligi,
    required String varlikTuru,
    required String islem,
    required Map<String, dynamic> yuk,
  }) async {
    gonderilenKimlikler.add(varlikKimligi);
    if (davranis != null) return davranis!(varlikKimligi);
    return Basarili('sunucu_$varlikKimligi');
  }
}

void main() {
  late UygulamaVeritabani db;
  late _SahteGonderici gonderici;

  setUp(() {
    db = UygulamaVeritabani(NativeDatabase.memory());
    gonderici = _SahteGonderici();
  });

  tearDown(() async {
    await db.close();
  });

  group('Drift SQLite & FIFO Outbox SenkronizasyonMotoru', () {
    test('çevrimdışı yazılan 3 mesaj ağ gelince FIFO sırasıyla ve çift kayıtsız gönderilir', () async {
      var cevrimici = false;
      final simdi = DateTime(2026, 12, 11, 12);

      final motor = SenkronizasyonMotoru(
        veritabani: db,
        gonderici: gonderici,
        cevrimiciKontrolu: () async => cevrimici,
        saatSaglayici: () => simdi,
        rastgele: Random(42),
      );

      for (final id in ['msg-1', 'msg-2', 'msg-3']) {
        await motor.mesajKuyrugaAlVeGonder(
          yerelMesaj: YerelMesajlarCompanion.insert(
            istemciMesajId: id,
            odaId: 'oda-1',
            gonderenId: 'kullanici-1',
            icerik: Value('Merhaba $id'),
            olusturulmaZamani: simdi,
          ),
          sunucuYuku: {'client_message_id': id, 'content': 'Merhaba $id'},
        );
      }

      // Çevrimdışıyken 3 kayıt kuyrukta bekler, hiç gönderim yapılmaz
      expect(await db.bekleyenKuyrukSayisi(), 3);
      expect(gonderici.gonderilenKimlikler, isEmpty);

      // Ağ geri geldiğinde FIFO sırasıyla boşalır
      cevrimici = true;
      final islenen = await motor.kuyruguBosalt();
      expect(islenen, 3);
      expect(gonderici.gonderilenKimlikler, ['msg-1', 'msg-2', 'msg-3']);
      expect(await db.bekleyenKuyrukSayisi(), 0);

      final mesajlar = await db.odaMesajlariniIzle('oda-1').first;
      expect(mesajlar.length, 3);
      expect(mesajlar.every((m) => m.senkronDurumu == 'synced'), isTrue);
    });

    test('kalıcı yetki hatasında mesaj failed işaretlenir ve kuyruktan düşer', () async {
      gonderici.davranis = (_) => const Basarisiz(YetkiHatasi('Duyuru modu'));
      final simdi = DateTime(2026, 12, 11, 13);

      final motor = SenkronizasyonMotoru(
        veritabani: db,
        gonderici: gonderici,
        cevrimiciKontrolu: () async => true,
        saatSaglayici: () => simdi,
      );

      await motor.mesajKuyrugaAlVeGonder(
        yerelMesaj: YerelMesajlarCompanion.insert(
          istemciMesajId: 'msg-yetki',
          odaId: 'oda-duyuru',
          gonderenId: 'uye-1',
          icerik: const Value('Deneme'),
          olusturulmaZamani: simdi,
        ),
        sunucuYuku: {'client_message_id': 'msg-yetki'},
      );

      expect(await db.bekleyenKuyrukSayisi(), 0);
      final mesajlar = await db.odaMesajlariniIzle('oda-duyuru').first;
      expect(mesajlar.single.senkronDurumu, 'failed');
      expect(mesajlar.single.hataMesaji, 'Duyuru modu');
    });

    test('Logout temizliği tüm yerel kullanıcı tablolarını sıfırlar', () async {
      await db.mesajKaydet(
        YerelMesajlarCompanion.insert(
          istemciMesajId: 'msg-silinecek',
          odaId: 'oda-1',
          gonderenId: 'u-1',
          olusturulmaZamani: DateTime.now(),
        ),
      );
      await db.tumKullaniciTablolariniTemizle();

      final mesajlar = await db.odaMesajlariniIzle('oda-1').first;
      expect(mesajlar, isEmpty);
    });
  });
}
