import 'dart:convert';
import 'dart:math';

import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';
import 'package:sohbet_uygulamasi/cekirdek/log/uygulama_loglayici.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/uygulama_veritabani.dart';

/// Outbox kuyruğundaki bir kaydı uzak sunucuya ileten soyut gönderici sözleşmesi.
///
/// Bu soyutlama sayesinde [SenkronizasyonMotoru] Supabase'e doğrudan bağımlı
/// olmadan bellek içi SQLite üzerinde %100 deterministik test edilebilir.
abstract interface class UzakSenkronGonderici {
  /// Verilen kuyruk kaydını sunucuya idempotent olarak iletir.
  ///
  /// Başarılı olursa sunucu kaydının UUID kimliğini döner.
  Future<Sonuc<String>> gonder({
    required String varlikKimligi,
    required String varlikTuru,
    required String islem,
    required Map<String, dynamic> yuk,
  });
}

/// Algoritma 1: Offline-First Idempotent FIFO Outbox Senkronizasyon Motoru.
///
/// - Ağ geldiğinde kuyruktaki işlemleri FIFO sırasıyla işler.
/// - Kalıcı hatalarda (400/403/422: [YetkiHatasi], [DogrulamaHatasi]) tekrar
///   denemez ve mesajı `failed` işaretler.
/// - Geçici ağ hatalarında Exponential Backoff + Jitter (`2s..32s`, maks. 5
///   deneme) uygular.
class SenkronizasyonMotoru {
  /// [SenkronizasyonMotoru] oluşturur.
  SenkronizasyonMotoru({
    required UygulamaVeritabani veritabani,
    required UzakSenkronGonderici gonderici,
    required Future<bool> Function() cevrimiciKontrolu,
    DateTime Function()? saatSaglayici,
    Random? rastgele,
  })  : _veritabani = veritabani,
        _gonderici = gonderici,
        _cevrimiciKontrolu = cevrimiciKontrolu,
        _saat = saatSaglayici ?? DateTime.now,
        _rastgele = rastgele ?? Random();

  static const int _azamiDenemeSayisi = 5;

  final UygulamaVeritabani _veritabani;
  final UzakSenkronGonderici _gonderici;
  final Future<bool> Function() _cevrimiciKontrolu;
  final DateTime Function() _saat;
  final Random _rastgele;

  bool _calisiyorMu = false;

  /// Yerel mesajı anında Drift'e yazar, Outbox kuyruğuna alır ve ağ varsa
  /// senkronizasyonu tetikler.
  Future<void> mesajKuyrugaAlVeGonder({
    required YerelMesajlarCompanion yerelMesaj,
    required Map<String, dynamic> sunucuYuku,
  }) async {
    final simdi = _saat();
    final istemciId = yerelMesaj.istemciMesajId.value;

    await _veritabani.transaction(() async {
      await _veritabani.mesajKaydet(yerelMesaj);
      await _veritabani.kuyrugaEkle(
        BekleyenKuyrukCompanion.insert(
          varlikKimligi: istemciId,
          varlikTuru: 'message',
          islem: 'UPSERT',
          yukJson: jsonEncode(sunucuYuku),
          sonrakiDenemeZamani: simdi,
          olusturulmaZamani: simdi,
        ),
      );
    });

    await kuyruguBosalt();
  }

  /// Zamanı gelmiş tüm kuyruk kayıtlarını FIFO sırasıyla sunucuya iletir.
  Future<int> kuyruguBosalt() async {
    if (_calisiyorMu) return 0;
    if (!await _cevrimiciKontrolu()) return 0;

    _calisiyorMu = true;
    var islenenAdet = 0;

    try {
      while (true) {
        final kayit = await _veritabani.siradakiKuyrukKaydi(_saat());
        if (kayit == null) break;

        final yuk = jsonDecode(kayit.yukJson) as Map<String, dynamic>;
        final sonuc = await _gonderici.gonder(
          varlikKimligi: kayit.varlikKimligi,
          varlikTuru: kayit.varlikTuru,
          islem: kayit.islem,
          yuk: yuk,
        );

        switch (sonuc) {
          case Basarili<String>(:final veri):
            await _veritabani.transaction(() async {
              if (kayit.varlikTuru == 'message') {
                await _veritabani.mesajiSenkronIsaretle(
                  istemciMesajId: kayit.varlikKimligi,
                  sunucuId: veri,
                );
              }
              await _veritabani.kuyrukKaydiSil(kayit.id);
            });
            islenenAdet++;

          case Basarisiz<String>(:final hata):
            final kaliciMi = _kaliciHataMi(hata);
            final yeniDeneme = kayit.denemeSayisi + 1;

            if (kaliciMi || yeniDeneme > _azamiDenemeSayisi) {
              await _veritabani.transaction(() async {
                if (kayit.varlikTuru == 'message') {
                  await _veritabani.mesajiHataliIsaretle(
                    istemciMesajId: kayit.varlikKimligi,
                    hataMesaji: hata.kullaniciMesaji,
                  );
                }
                await _veritabani.kuyrukKaydiSil(kayit.id);
              });
              UygulamaLoglayici.uyari(
                'Kuyruk kaydı kalıcı olarak durduruldu: ${kayit.varlikKimligi}',
                kaynak: 'SenkronizasyonMotoru',
              );
            } else {
              final gecikmeSaniye = min(32, pow(2, yeniDeneme).toInt());
              final jitterMs = _rastgele.nextInt(500);
              final sonrakiZaman = _saat().add(
                Duration(seconds: gecikmeSaniye, milliseconds: jitterMs),
              );
              await _veritabani.kuyrukKaydiErtele(
                kuyrukId: kayit.id,
                yeniDenemeSayisi: yeniDeneme,
                sonrakiDenemeZamani: sonrakiZaman,
              );
              // FIFO sırasını korumak için geçici hatada döngüyü durdur
              break;
            }
        }
      }
    } finally {
      _calisiyorMu = false;
    }

    return islenenAdet;
  }

  bool _kaliciHataMi(UygulamaHatasi hata) {
    return switch (hata) {
      YetkiHatasi() || DogrulamaHatasi() || CakismaHatasi() => true,
      _ => false,
    };
  }
}
