import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sohbet_uygulamasi/cekirdek/ag/supabase_hata_esleyici.dart';
import 'package:sohbet_uygulamasi/cekirdek/bildirim/bildirim_servisi.dart';
import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/medya/ses_ve_video_notu_motoru.dart';
import 'package:sohbet_uygulamasi/ozellikler/dosya_kasasi/veri/dosya_kasasi_deposu.dart';
import 'package:sohbet_uygulamasi/ozellikler/sohbet/veri/realtime_oda_yoneticisi.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  group('SupabaseHataEsleyici — Türkçe Deterministik Hata Eşleme', () {
    test('PostgreSQL 42501 RLS ihlali YetkiHatasi na eşlenir', () {
      final hata = SupabaseHataEsleyici.esle(
        const PostgrestException(message: 'permission denied', code: '42501'),
      );
      expect(hata, isA<YetkiHatasi>());
    });

    test('PostgreSQL 23505 benzersizlik ihlali CakismaHatasi na eşlenir', () {
      final hata = SupabaseHataEsleyici.esle(
        const PostgrestException(message: 'duplicate key', code: '23505'),
      );
      expect(hata, isA<CakismaHatasi>());
    });

    test('SocketException AgHatasi na eşlenir', () {
      final hata = SupabaseHataEsleyici.esle(const SocketException('offline'));
      expect(hata, isA<AgHatasi>());
    });
  });

  group('DalgaFormuCikarici — 40 Bar Normalize Ses Dalgası', () {
    test('boş veya uzun genlik dizisini her zaman tam 40 bara indirger', () {
      final bos = DalgaFormuCikarici.normalizeEt(const []);
      expect(bos.length, 40);

      final uzun = DalgaFormuCikarici.normalizeEt(
        List.generate(250, (i) => -60.0 + (i % 60)),
      );
      expect(uzun.length, 40);
      expect(uzun.every((v) => v >= 0.05 && v <= 1.0), isTrue);
    });
  });

  group('DurtmeBeklemeSuresi — 10 Saniye Anti-Spam Cooldown', () {
    test('10 saniye dolmadan ikinci dürtmeyi KotaAsimHatasi ile engeller', () {
      var simdi = DateTime(2026, 12, 11, 17);
      final sayac = DurtmeBeklemeSuresi(saatSaglayici: () => simdi);

      expect(sayac.kontrolEtVeKaydet(), isA<Basarili<void>>());

      simdi = simdi.add(const Duration(seconds: 4));
      expect(sayac.kontrolEtVeKaydet(), isA<Basarisiz<void>>());

      simdi = simdi.add(const Duration(seconds: 7));
      expect(sayac.kontrolEtVeKaydet(), isA<Basarili<void>>());
    });
  });

  group('EtiketNormalizatoru — Evrensel Serbest #Etiket Doğrulama', () {
    test('etiketleri küçük harfe çevirip # ile standartlaştırır ve tekilleştirir', () {
      final sonuc = EtiketNormalizatoru.hazirla(['API', '#api', ' Sunum ']);
      expect(sonuc, isA<Basarili<List<String>>>());
      expect((sonuc as Basarili<List<String>>).veri, ['#api', '#sunum']);
    });

    test('5 ten fazla etiket eklendiğinde DogrulamaHatasi döner', () {
      final sonuc = EtiketNormalizatoru.hazirla(
        ['a', 'b', 'c', 'd', 'e', 'f'],
      );
      expect(sonuc, isA<Basarisiz<List<String>>>());
    });
  });

  group('BildirimKararMotoru — Aktif Oda Bastırma & Deep Link', () {
    test('kullanıcı aynı odadaysa ön plan bildirimini bastırır', () {
      expect(
        BildirimKararMotoru.onPlandaGosterilsinMi(
          aktifOdaId: 'oda-1',
          gelenOdaId: 'oda-1',
        ),
        isFalse,
      );
      expect(
        BildirimKararMotoru.onPlandaGosterilsinMi(
          aktifOdaId: 'oda-1',
          gelenOdaId: 'oda-2',
        ),
        isTrue,
      );
    });

    test('FCM data yükünden doğru GoRouter Deep Link yolunu üretir', () {
      final yol = BildirimKararMotoru.derinBaglantiYoluUret({
        'room_id': 'oda-42',
        'message_id': 'msg-99',
      });
      expect(yol, '/rooms/oda-42?msg=msg-99');
    });
  });
}
