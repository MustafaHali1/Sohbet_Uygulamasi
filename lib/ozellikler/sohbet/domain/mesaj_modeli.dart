import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';

/// Desteklenen tüm sohbet mesajı türleri.
enum MesajTuru {
  metin,
  medya,
  sesliMesaj,
  goruntuluMesaj,
  dosya,
  anket,
  etkinlik,
  cizim,
  sistem,
}

/// Mesaj gönderim animasyon efektleri.
enum MesajEfekti { yok, konfeti, hediye, fisilti, vurgu }

/// Mesajın çevrimdışı/bulut senkronizasyon durumu.
enum SenkronDurumu { yukleniyor, bekliyor, senkronize, hatali }

/// Gerçek teslim ve okunma tik durumu (Saat / Tek Tik / Gri Çift Tik / Mavi Çift Tik).
enum MesajTikDurumu { bekliyor, gonderildi, iletildi, okundu, hatali }

/// WhatsApp standardına göre oda/DM mesaj tik durumunu hesaplar.
///
/// Hem DM (`digerUyeSayisi == 1`) hem grup odalarında tüm diğer üyeler teslim
/// almadan [MesajTikDurumu.iletildi] (Çift Gri Tik) ve tüm diğer üyeler
/// okumadan [MesajTikDurumu.okundu] (Çift Mavi Tik) dönmez.
MesajTikDurumu hesaplaOdaTikDurumu({
  required int teslimSayisi,
  required int okumaSayisi,
  required int digerUyeSayisi,
}) {
  if (digerUyeSayisi <= 0) return MesajTikDurumu.gonderildi;
  if (okumaSayisi > 0 && okumaSayisi >= digerUyeSayisi) {
    return MesajTikDurumu.okundu;
  }
  if (teslimSayisi > 0 && teslimSayisi >= digerUyeSayisi) {
    return MesajTikDurumu.iletildi;
  }
  return MesajTikDurumu.gonderildi;
}

/// Bir mesaj için üye bazlı teslim ve okunma detayı ("Mesaj Bilgisi" ekranı).
class MesajTikDetayi {
  /// [MesajTikDetayi] oluşturur.
  const MesajTikDetayi({
    required this.kullaniciId,
    required this.gorunenAd,
    required this.kullaniciAdi,
    this.avatarUrl,
    this.iletildiTarihi,
    this.okunduTarihi,
  });

  final String kullaniciId;
  final String gorunenAd;
  final String kullaniciAdi;
  final String? avatarUrl;
  final DateTime? iletildiTarihi;
  final DateTime? okunduTarihi;
}

/// Sohbet mesajı alan modeli (%100 saf Dart).
class MesajModeli {
  /// [MesajModeli] oluşturur.
  const MesajModeli({
    required this.istemciMesajId,
    required this.odaId,
    required this.gonderenId,
    required this.tur,
    required this.olusturulmaZamani,
    this.sunucuId,
    this.icerik,
    this.yanitlananId,
    this.altTartismaKokId,
    this.efekt = MesajEfekti.yok,
    this.spoilerMi = false,
    this.tekSeferlikMi = false,
    this.sessizMi = false,
    this.sabitliMi = false,
    this.senkronDurumu = SenkronDurumu.bekliyor,
    this.hataMesaji,
    this.ustveri = const {},
    this.duzenlenmeZamani,
    this.silinmeZamani,
  });

  /// Offline idempotency kimliği (UUIDv4).
  final String istemciMesajId;

  /// Sunucu tarafından verilen UUID.
  final String? sunucuId;

  /// Ait olduğu oda kimliği.
  final String odaId;

  /// Gönderen kullanıcı kimliği.
  final String gonderenId;

  /// Mesaj türü.
  final MesajTuru tur;

  /// Metin içeriği (Markdown/kod bloğu içerebilir).
  final String? icerik;

  /// Yanıtlanan mesaj kimliği.
  final String? yanitlananId;

  /// Alt tartışma (Thread) kök mesaj kimliği.
  final String? altTartismaKokId;

  /// Gönderim efekti.
  final MesajEfekti efekt;

  /// Spoiler (dokununca açılan) bayrağı.
  final bool spoilerMi;

  /// Bir kez görüntüle bayrağı.
  final bool tekSeferlikMi;

  /// Sessiz gönderim bayrağı.
  final bool sessizMi;

  /// Oda tepesine sabitli mi.
  final bool sabitliMi;

  /// Yerel/bulut senkronizasyon durumu.
  final SenkronDurumu senkronDurumu;

  /// Hata durumunda kısa Türkçe mesaj.
  final String? hataMesaji;

  /// Mesaj türüne özel JSONB üstveri sözleşmesi.
  final Map<String, dynamic> ustveri;

  /// Oluşturulma zamanı.
  final DateTime olusturulmaZamani;

  /// Son düzenlenme zamanı.
  final DateTime? duzenlenmeZamani;

  /// Herkesten silinme (soft delete) zamanı.
  final DateTime? silinmeZamani;
}

/// Gerçek zamanlı mesajlaşma ve offline gönderim depo sözleşmesi.
abstract interface class SohbetDeposu {
  /// Bir odanın ana akış mesajlarını yerel Drift'ten reaktif izler.
  Stream<List<MesajModeli>> mesajlariIzle(String odaId, {int limit = 30});

  /// Yeni metin mesajını anında yerel önbelleğe yazıp Outbox'a ekler.
  Future<Sonuc<String>> metinMesajiGonder({
    required String odaId,
    required String gonderenId,
    required String icerik,
    String? yanitlananId,
    String? altTartismaKokId,
    MesajEfekti efekt = MesajEfekti.yok,
    bool spoilerMi = false,
    bool sessizMi = false,
    DateTime? zamanlanmisTarih,
  });

  /// Yukarı kaydırıldıkça eski 30 mesajı sunucudan çekip yerel önbelleğe ekler.
  Future<Sonuc<bool>> dahaEskiMesajlariYukle(String odaId);
}
