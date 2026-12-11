import 'package:drift/drift.dart';

/// Yerel önbellekte tutulan sohbet odaları (Grup, DM ve Kayıtlı Mesajlarım).
///
/// Katman 3: UI her zaman bu Drift tablolarının reaktif akışlarını izler.
class YerelOdalar extends Table {
  /// Sunucu UUID oda kimliği.
  TextColumn get id => text()();

  /// Oda türü: `group`, `direct`, `saved`.
  TextColumn get tur => text()();

  /// Oda adı (DM için karşı kullanıcının görünen adı önbelleklenir).
  TextColumn get ad => text().nullable()();

  /// Oda açıklaması.
  TextColumn get aciklama => text().withDefault(const Constant(''))();

  /// Oda profil görseli yolu.
  TextColumn get avatarYolu => text().nullable()();

  /// Grup davet kodu (`A7K9-M2P4`).
  TextColumn get davetKodu => text().nullable()();

  /// Yalnızca yöneticiler yazabilir modu.
  BoolColumn get duyuruModuMu => boolean().withDefault(const Constant(false))();

  /// Paylaşımlı oda arka planı (odadaki herkes görür).
  TextColumn get ortakArkaPlanUrl => text().nullable()();

  /// Günlük grup serisi (Streak) sayacı.
  IntColumn get seriSayaci => integer().withDefault(const Constant(0))();

  /// Oda deneyim puanı (XP).
  IntColumn get xpPuani => integer().withDefault(const Constant(0))();

  /// Oda seviyesi (1..50).
  IntColumn get seviye => integer().withDefault(const Constant(1))();

  /// Kullanıcının bu odayı sabitleyip sabitlemediği.
  BoolColumn get sabitliMi => boolean().withDefault(const Constant(false))();

  /// Kullanıcının bu odayı arşivleyip arşivlemediği.
  BoolColumn get arsivliMi => boolean().withDefault(const Constant(false))();

  /// Oda bazlı Medya Görünürlüğü ezmesi (null: global ayarı kullan).
  BoolColumn get medyaGorunurluguEzmesi => boolean().nullable()();

  /// Okunmamış mesaj sayısı.
  IntColumn get okunmamisSayisi => integer().withDefault(const Constant(0))();

  /// Son mesaj önizleme metni.
  TextColumn get sonMesajOnizleme => text().nullable()();

  /// Son güncellenme zamanı (sıralama için).
  DateTimeColumn get guncellenmeZamani => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Oda üyeleri, rolleri, grup içi kişi etiketleri (Member Tags) ve süreli durumlar.
class YerelOdaUyeleri extends Table {
  /// Oda kimliği.
  TextColumn get odaId => text()();

  /// Kullanıcı kimliği.
  TextColumn get kullaniciId => text()();

  /// Rol: `owner`, `admin`, `member`.
  TextColumn get rol => text().withDefault(const Constant('member'))();

  /// Görünen ad.
  TextColumn get gorunenAd => text()();

  /// Benzersiz kullanıcı adı (`@username`).
  TextColumn get kullaniciAdi => text()();

  /// Grup içi özel kişi etiketi (ör. `Backend`, `Kaptan`).
  TextColumn get kisiEtiketiMetin => text().nullable()();

  /// Grup içi kişi etiketi HEX rengi.
  TextColumn get kisiEtiketiRenk => text().nullable()();

  /// Odaya özel süreli durum metni.
  TextColumn get odaDurumMetni => text().nullable()();

  /// Süreli durumun bitiş zamanı.
  DateTimeColumn get odaDurumBitis => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {odaId, kullaniciId};
}

/// Yerel mesaj akışı (Offline-First SSOT + Optimistic UI).
class YerelMesajlar extends Table {
  /// Offline idempotency anahtarı (UUIDv4 — birincil yerel anahtar).
  TextColumn get istemciMesajId => text()();

  /// Sunucu tarafından atanan kesin UUID (henüz senkronize olmadıysa null).
  TextColumn get sunucuId => text().nullable()();

  /// Mesajın ait olduğu oda kimliği.
  TextColumn get odaId => text()();

  /// Gönderen kullanıcı kimliği.
  TextColumn get gonderenId => text()();

  /// Mesaj türü (`text`, `media`, `voice`, `video_note`, `file`, `poll`, ...).
  TextColumn get tur => text().withDefault(const Constant('text'))();

  /// Mesaj metni (Markdown + kod bloğu içerebilir).
  TextColumn get icerik => text().nullable()();

  /// Yanıtlanan mesaj kimliği.
  TextColumn get yanitlananId => text().nullable()();

  /// Alt tartışma (Thread) kök mesaj kimliği.
  TextColumn get altTartismaKokId => text().nullable()();

  /// Mesaj efekti (`none`, `confetti`, `gift`, `whisper`, `shout`).
  TextColumn get efekt => text().withDefault(const Constant('none'))();

  /// Spoiler / gizli mesaj bayrağı.
  BoolColumn get spoilerMi => boolean().withDefault(const Constant(false))();

  /// Bir kez görüntüle bayrağı.
  BoolColumn get tekSeferlikMi => boolean().withDefault(const Constant(false))();

  /// Sessiz gönderim bayrağı.
  BoolColumn get sessizMi => boolean().withDefault(const Constant(false))();

  /// Sabitli mesaj bayrağı.
  BoolColumn get sabitliMi => boolean().withDefault(const Constant(false))();

  /// Mesaj tipine özel JSON üstverisi (waveform, anket, etkinlik vb.).
  TextColumn get ustveriJson => text().withDefault(const Constant('{}'))();

  /// Senkronizasyon durumu: `uploading`, `pending`, `synced`, `failed`.
  TextColumn get senkronDurumu => text().withDefault(const Constant('pending'))();

  /// Hata durumunda kullanıcıya gösterilecek kısa Türkçe gerekçe.
  TextColumn get hataMesaji => text().nullable()();

  /// Düzenlenme zamanı.
  DateTimeColumn get duzenlenmeZamani => dateTime().nullable()();

  /// Soft-delete silinme zamanı.
  DateTimeColumn get silinmeZamani => dateTime().nullable()();

  /// Oluşturulma zamanı (cursor pagination anahtarı).
  DateTimeColumn get olusturulmaZamani => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {istemciMesajId};
}

/// Yerel dosya eki üstverileri (binary içerik BLOB olarak ASLA tutulmaz).
class YerelEkler extends Table {
  /// Ek kimliği.
  TextColumn get id => text()();

  /// Bağlı olduğu yerel mesaj kimliği.
  TextColumn get istemciMesajId => text()();

  /// Oda kimliği.
  TextColumn get odaId => text()();

  /// Dosya adı.
  TextColumn get dosyaAdi => text()();

  /// Doğrulanmış MIME tipi.
  TextColumn get mimeTipi => text()();

  /// Dosya boyutu (bayt).
  IntColumn get dosyaBoyutuBayt => integer()();

  /// Sunucu Private Storage yolu.
  TextColumn get depolamaYolu => text().nullable()();

  /// Cihazdaki gizli önbellek dosya yolu (`.nomedia` dizini).
  TextColumn get yerelOnbellekYolu => text().nullable()();

  /// TUS devam ettirme bağlantısı (ağ kopmasında kaldığı yerden devam).
  TextColumn get tusYuklemeUrl => text().nullable()();

  /// Yükleme ilerlemesi (`0.0..1.0`).
  RealColumn get yuklemeYuzdesi => real().withDefault(const Constant(0.0))();

  /// Evrensel serbest `#etiket` listesi (JSON dizi).
  TextColumn get etiketlerJson => text().withDefault(const Constant('[]'))();

  /// Dosya Kasasında yıldızlı olup olmadığı.
  BoolColumn get kasadaYildizliMi =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Çevrimdışı gönderim kuyruğu (FIFO Outbox).
class BekleyenKuyruk extends Table {
  /// Kuyruk kayıt kimliği (FIFO sıralama için artan tam sayı).
  IntColumn get id => integer().autoIncrement()();

  /// İlişkili istemci mesaj/varlık kimliği.
  TextColumn get varlikKimligi => text().unique()();

  /// Varlık türü: `message`, `reaction`, `checklist`, `vote`.
  TextColumn get varlikTuru => text()();

  /// İşlem: `UPSERT`, `UPDATE`, `DELETE`.
  TextColumn get islem => text()();

  /// Sunucuya gönderilecek JSON yükü.
  TextColumn get yukJson => text()();

  /// Başarısız deneme sayısı (maks. 5).
  IntColumn get denemeSayisi => integer().withDefault(const Constant(0))();

  /// Bir sonraki deneme zamanı (Exponential Backoff + Jitter).
  DateTimeColumn get sonrakiDenemeZamani => dateTime()();

  /// Kuyruğa eklenme zamanı.
  DateTimeColumn get olusturulmaZamani => dateTime()();
}

/// Delta senkronizasyon imleçleri (`updated_at > sonSenkronZamani`).
class SenkronImlecleri extends Table {
  /// Kapsam anahtarı (ör. `rooms_list`, `room:<id>`).
  TextColumn get kapsamAnahtari => text()();

  /// Son başarılı senkronizasyon zaman damgası.
  DateTimeColumn get sonSenkronZamani => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {kapsamAnahtari};
}
