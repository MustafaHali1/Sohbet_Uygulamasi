import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:sohbet_uygulamasi/cekirdek/veritabani/yerel_tablolar.dart';

part 'uygulama_veritabani.g.dart';

/// Uygulamanın Offline-First tek gerçeklik kaynağı (SSOT) olan Drift SQLite
/// veritabanı sınıfı.
///
/// Katman 3: Açılışta WAL modu, yabancı anahtar koruması ve 5 sn busy timeout
/// etkinleştirilir. Logout anında [tumKullaniciTablolariniTemizle] çağrılır.
@DriftDatabase(
  tables: [
    YerelOdalar,
    YerelOdaUyeleri,
    YerelMesajlar,
    YerelEkler,
    BekleyenKuyruk,
    SenkronImlecleri,
  ],
)
class UygulamaVeritabani extends _$UygulamaVeritabani {
  /// Üretim ortamı için disk tabanlı veritabanı oluşturur.
  UygulamaVeritabani([QueryExecutor? yurutucu])
      : super(yurutucu ?? _varsayilanBaglantiAc());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
        },
        beforeOpen: (detaylar) async {
          await customStatement('PRAGMA journal_mode = WAL;');
          await customStatement('PRAGMA foreign_keys = ON;');
          await customStatement('PRAGMA busy_timeout = 5000;');
        },
      );

  static QueryExecutor _varsayilanBaglantiAc() {
    return driftDatabase(name: 'sohbet_uygulamasi_yerel');
  }

  // ---------------------------------------------------------------------------
  // ODA SORGULARI
  // ---------------------------------------------------------------------------

  /// Arşiv durumuna göre sabitli + son mesaja göre sıralı oda listesini izler.
  Stream<List<YerelOdalarData>> odalariIzle({required bool arsivli}) {
    final sorgu = select(yerelOdalar)
      ..where((t) => t.arsivliMi.equals(arsivli))
      ..orderBy([
        (t) => OrderingTerm.desc(t.sabitliMi),
        (t) => OrderingTerm.desc(t.guncellenmeZamani),
      ]);
    return sorgu.watch();
  }

  /// Birden çok odayı tek transaction içinde ekler veya günceller.
  Future<void> odalariKaydet(List<YerelOdalarCompanion> odalar) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(yerelOdalar, odalar);
    });
  }

  /// Kullanıcının ayrıldığı veya silinen bir odayı ve tüm yerel mesajlarını siler.
  Future<void> odayiYereldenSil(String odaId) async {
    await transaction(() async {
      await (delete(yerelMesajlar)..where((t) => t.odaId.equals(odaId))).go();
      await (delete(yerelOdaUyeleri)..where((t) => t.odaId.equals(odaId))).go();
      await (delete(yerelEkler)..where((t) => t.odaId.equals(odaId))).go();
      await (delete(yerelOdalar)..where((t) => t.id.equals(odaId))).go();
    });
  }

  /// Sunucudaki aktif oda listesinde artık bulunmayan (atılan/silinen) odaları
  /// yerel önbellekten temizler.
  Future<void> sunucudaOlmayanOdalariTemizle(Set<String> gecerliOdaIdleri) async {
    final mevcutlar = await select(yerelOdalar).get();
    for (final oda in mevcutlar) {
      if (!gecerliOdaIdleri.contains(oda.id)) {
        await odayiYereldenSil(oda.id);
      }
    }
  }

  // ---------------------------------------------------------------------------
  // MESAJ & CURSOR SAYFALAMA SORGULARI
  // ---------------------------------------------------------------------------

  /// Bir odanın son [limit] adet ana akış mesajını reaktif olarak izler.
  Stream<List<YerelMesajlarData>> odaMesajlariniIzle(
    String odaId, {
    int limit = 30,
  }) {
    final sorgu = select(yerelMesajlar)
      ..where(
        (t) => t.odaId.equals(odaId) & t.altTartismaKokId.isNull(),
      )
      ..orderBy([(t) => OrderingTerm.desc(t.olusturulmaZamani)])
      ..limit(limit);
    return sorgu.watch();
  }

  /// Tek bir yerel mesajı ekler veya günceller (Optimistic UI).
  Future<void> mesajKaydet(YerelMesajlarCompanion mesaj) async {
    await into(yerelMesajlar).insertOnConflictUpdate(mesaj);
  }

  /// Sunucu kimliğiyle eşleşen yerel mesajı kalıcı olarak siler ("Benden Sil").
  Future<void> yerelMesajiSil(String sunucuId) async {
    await (delete(yerelMesajlar)..where((t) => t.sunucuId.equals(sunucuId)))
        .go();
  }

  /// Sunucu kimliğiyle eşleşen yerel mesajı "Herkesten Silindi" olarak işaretler.
  Future<void> yerelMesajiHerkestenSilindiIsaretle(
    String sunucuId,
    DateTime silinmeZamani,
  ) async {
    await (update(yerelMesajlar)..where((t) => t.sunucuId.equals(sunucuId)))
        .write(
      YerelMesajlarCompanion(
        silinmeZamani: Value(silinmeZamani),
        icerik: const Value(null),
      ),
    );
  }

  /// Toplu mesaj bloğunu (sayfalama / delta sync) tek seferde işler.
  Future<void> mesajlariTopluKaydet(List<YerelMesajlarCompanion> mesajlar) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(yerelMesajlar, mesajlar);
    });
  }

  /// Mesajın sunucuyla senkronize olduğunu işaretler.
  Future<void> mesajiSenkronIsaretle({
    required String istemciMesajId,
    required String sunucuId,
    DateTime? sunucuZamani,
  }) async {
    await (update(yerelMesajlar)
          ..where((t) => t.istemciMesajId.equals(istemciMesajId)))
        .write(
      YerelMesajlarCompanion(
        sunucuId: Value(sunucuId),
        senkronDurumu: const Value('synced'),
        hataMesaji: const Value(null),
        olusturulmaZamani: sunucuZamani != null
            ? Value(sunucuZamani)
            : const Value.absent(),
      ),
    );
  }

  /// Mesajın kalıcı olarak başarısız olduğunu işaretler.
  Future<void> mesajiHataliIsaretle({
    required String istemciMesajId,
    required String hataMesaji,
  }) async {
    await (update(yerelMesajlar)
          ..where((t) => t.istemciMesajId.equals(istemciMesajId)))
        .write(
      YerelMesajlarCompanion(
        senkronDurumu: const Value('failed'),
        hataMesaji: Value(hataMesaji),
      ),
    );
  }

  /// Odadaki en eski yerel mesajın zamanını döner (cursor pagination için).
  Future<DateTime?> enEskiMesajZamani(String odaId) async {
    final sorgu = select(yerelMesajlar)
      ..where((t) => t.odaId.equals(odaId) & t.altTartismaKokId.isNull())
      ..orderBy([(t) => OrderingTerm.asc(t.olusturulmaZamani)])
      ..limit(1);
    final kayit = await sorgu.getSingleOrNull();
    return kayit?.olusturulmaZamani;
  }

  // ---------------------------------------------------------------------------
  // OUTBOX (ÇEVRİMDIŞI KUYRUK) SORGULARI
  // ---------------------------------------------------------------------------

  /// Çevrimdışı kuyruğa yeni bir işlem ekler (idempotent `varlikKimligi`).
  Future<void> kuyrugaEkle(BekleyenKuyrukCompanion kayit) async {
    await into(bekleyenKuyruk).insertOnConflictUpdate(kayit);
  }

  /// Zamanı gelmiş en eski kuyruk kaydını (FIFO) getirir.
  Future<BekleyenKuyrukData?> siradakiKuyrukKaydi(DateTime simdi) async {
    final sorgu = select(bekleyenKuyruk)
      ..where((t) => t.sonrakiDenemeZamani.isSmallerOrEqualValue(simdi))
      ..orderBy([(t) => OrderingTerm.asc(t.id)])
      ..limit(1);
    return sorgu.getSingleOrNull();
  }

  /// Kuyruk kaydını siler.
  Future<void> kuyrukKaydiSil(int kuyrukId) async {
    await (delete(bekleyenKuyruk)..where((t) => t.id.equals(kuyrukId))).go();
  }

  /// Kuyruk kaydını yeni deneme sayısı ve sonraki zamanla erteler.
  Future<void> kuyrukKaydiErtele({
    required int kuyrukId,
    required int yeniDenemeSayisi,
    required DateTime sonrakiDenemeZamani,
  }) async {
    await (update(bekleyenKuyruk)..where((t) => t.id.equals(kuyrukId))).write(
      BekleyenKuyrukCompanion(
        denemeSayisi: Value(yeniDenemeSayisi),
        sonrakiDenemeZamani: Value(sonrakiDenemeZamani),
      ),
    );
  }

  /// Bekleyen kuyruk eleman sayısını döndürür.
  Future<int> bekleyenKuyrukSayisi() async {
    final satirlar = await select(bekleyenKuyruk).get();
    return satirlar.length;
  }

  // ---------------------------------------------------------------------------
  // GÜVENLİ ÇIKIŞ (LOGOUT) TEMİZLİĞİ
  // ---------------------------------------------------------------------------

  /// Kural 10: Çıkış yapıldığında tüm yerel kullanıcı verilerini sıfırlar.
  Future<void> tumKullaniciTablolariniTemizle() async {
    await transaction(() async {
      await delete(bekleyenKuyruk).go();
      await delete(yerelEkler).go();
      await delete(yerelMesajlar).go();
      await delete(yerelOdaUyeleri).go();
      await delete(yerelOdalar).go();
      await delete(senkronImlecleri).go();
    });
  }
}
