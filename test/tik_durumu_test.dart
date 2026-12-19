import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/domain/mesaj_modeli.dart';

void main() {
  group('hesaplaOdaTikDurumu — DM ve Grup Tik Kuralları', () {
    test('DM: sunucuya ulaştığında tek gri tik döner', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 0,
          okumaSayisi: 0,
          digerUyeSayisi: 1,
        ),
        MesajTikDurumu.gonderildi,
      );
    });

    test('DM: karşı cihaza ulaştığında (sohbet açılmasa bile) çift gri tik döner', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 1,
          okumaSayisi: 0,
          digerUyeSayisi: 1,
        ),
        MesajTikDurumu.iletildi,
      );
    });

    test('DM: karşı taraf sohbeti açtığında çift mavi tik döner', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 1,
          okumaSayisi: 1,
          digerUyeSayisi: 1,
        ),
        MesajTikDurumu.okundu,
      );
    });

    test('Grup (Seçenek A): tüm üyelere teslim edilmeden çift gri tik yanmaz', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 2,
          okumaSayisi: 0,
          digerUyeSayisi: 4,
        ),
        MesajTikDurumu.gonderildi,
      );
    });

    test('Grup (Seçenek A): tüm üyeler teslim alınca çift gri tik, herkes okumadan mavi olmaz', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 4,
          okumaSayisi: 2,
          digerUyeSayisi: 4,
        ),
        MesajTikDurumu.iletildi,
      );
    });

    test('Grup (Seçenek A): tüm üyeler okuyunca çift mavi tik döner', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 4,
          okumaSayisi: 4,
          digerUyeSayisi: 4,
        ),
        MesajTikDurumu.okundu,
      );
    });

    test('Odada başka üye yoksa tek gri tik döner', () {
      expect(
        hesaplaOdaTikDurumu(
          teslimSayisi: 0,
          okumaSayisi: 0,
          digerUyeSayisi: 0,
        ),
        MesajTikDurumu.gonderildi,
      );
    });
  });
}
