import 'package:sohbet_uygulamasi/cekirdek/hata/uygulama_hatasi.dart';

/// Sohbet odası türleri (`rooms.type`).
enum OdaTuru {
  /// Birden fazla kayıtlı kişinin katıldığı sohbet odası (sohbet dosyası).
  grup,

  /// İki kayıtlı kullanıcı arası birebir mesajlaşma.
  birebir,

  /// Kullanıcının yalnızca kendine ait "Kayıtlı Mesajlarım" kasası.
  kayitliMesajlar,
}

/// Grup içi üye yetki rolleri (`room_members.role`).
enum OdaRolu {
  /// Oda sahibi (tam yetki).
  sahip,

  /// Yönetici (moderasyon, üye ekleme/çıkarma, mesaj sabitleme).
  yonetici,

  /// Standart üye.
  uye,
}

/// Sohbet odası alan modeli (%100 saf Dart).
class OdaModeli {
  /// [OdaModeli] oluşturur.
  const OdaModeli({
    required this.id,
    required this.tur,
    required this.ad,
    this.aciklama = '',
    this.avatarUrl,
    this.davetKodu,
    this.duyuruModuMu = false,
    this.katilimOnayiGerekliMi = false,
    this.altTartismaAcikMi = true,
    this.herkeseAcikMi = false,
    this.kategori = 'genel',
    this.ortakArkaPlanUrl,
    this.seriSayaci = 0,
    this.xpPuani = 0,
    this.seviye = 1,
    this.sabitliMi = false,
    this.arsivliMi = false,
    this.okunmamisSayisi = 0,
    this.sonMesajOnizleme,
    required this.guncellenmeZamani,
  });

  /// Oda UUID kimliği.
  final String id;

  /// Oda türü.
  final OdaTuru tur;

  /// Oda adı.
  final String ad;

  /// Oda açıklaması.
  final String aciklama;

  /// Oda kapak görseli.
  final String? avatarUrl;

  /// 8 karakterli davet kodu (`A7K9-M2P4`).
  final String? davetKodu;

  /// Yalnızca yöneticiler yazabilsin modu.
  final bool duyuruModuMu;

  /// Davet koduyla gelenlerin yönetici onayı beklemesi gerekir mi.
  final bool katilimOnayiGerekliMi;

  /// Grup içinde Alt Tartışma (Thread) özelliği açık mı (yalnızca sahip/yönetici değiştirir).
  final bool altTartismaAcikMi;

  /// Herkese açık (Keşfet listesinde görünür) oda mı.
  final bool herkeseAcikMi;

  /// Oda kategorisi (`genel`, `yazilim`, `oyun`, `spor`, `egitim`, `muzik`, `sohbet`).
  final String kategori;

  /// Paylaşımlı oda arka planı (odadaki herkes görür).
  final String? ortakArkaPlanUrl;

  /// Günlük grup serisi (Streak).
  final int seriSayaci;

  /// Oda XP puanı.
  final int xpPuani;

  /// Oda seviyesi (`1..50`).
  final int seviye;

  /// Kullanıcının sabitli odası mı.
  final bool sabitliMi;

  /// Kullanıcının arşivli odası mı.
  final bool arsivliMi;

  /// Okunmamış mesaj sayısı.
  final int okunmamisSayisi;

  /// Son mesaj önizlemesi.
  final String? sonMesajOnizleme;

  /// Son aktivite zamanı.
  final DateTime guncellenmeZamani;
}

/// Oda, DM, davet kodu ve üye yönetimi depo sözleşmesi.
abstract interface class OdaDeposu {
  /// Arşivli/aktif odaları yerel Drift veritabanından reaktif izler.
  Stream<List<OdaModeli>> odalariIzle({required bool arsivli});

  /// Yeni grup odası oluşturur ve oda kimliğini döner.
  Future<Sonuc<String>> grupOdasiOlustur({
    required String ad,
    String aciklama = '',
    List<String> ilkUyeKimlikleri = const [],
  });

  /// 8 haneli davet koduyla gruba atomik katılır (`rpc_join_room_by_invite_code`).
  Future<Sonuc<String>> davetKoduylaKatil(String davetKodu);

  /// Yarış koşulsuz birebir DM bulur veya oluşturur (`rpc_get_or_create_dm`).
  Future<Sonuc<String>> birebirSohbetBaslat(String hedefKullaniciId);

  /// Oda içi kişi etiketini (Member Tag) günceller.
  Future<Sonuc<void>> kisiEtiketiGuncelle({
    required String odaId,
    required String hedefKullaniciId,
    required String? etiketMetni,
    required String? etiketRenkHex,
  });
}

/// Bir odadaki üyenin profil, rol ve kişi etiketi (Member Tag) bilgisi.
class OdaUyesiModeli {
  /// [OdaUyesiModeli] oluşturur.
  const OdaUyesiModeli({
    required this.kullaniciId,
    required this.gorunenAd,
    required this.kullaniciAdi,
    required this.rol,
    this.avatarUrl,
    this.biyografi = '',
    this.telefonE164,
    this.etiketMetni,
    this.etiketRenkHex,
  });

  final String kullaniciId;
  final String gorunenAd;
  final String kullaniciAdi;
  final OdaRolu rol;
  final String? avatarUrl;
  final String biyografi;
  final String? telefonE164;
  final String? etiketMetni;
  final String? etiketRenkHex;
}

/// Bir odanın kazandığı rozet kaydı (`room_badges`).
class OdaRozetiModeli {
  /// [OdaRozetiModeli] oluşturur.
  const OdaRozetiModeli({
    required this.kod,
    required this.kazanilmaZamani,
  });

  final String kod;
  final DateTime kazanilmaZamani;

  /// Rozet kodunun Türkçe başlığını döner.
  String get baslik => switch (kod) {
        'streak_7' => '7 Gün Seri',
        'streak_30' => '30 Gün Seri',
        'streak_100' => '100 Gün Seri',
        'msgs_1000' => '1.000 Mesaj',
        'level_10' => 'Seviye 10',
        _ => kod,
      };
}

/// Davet koduyla odaya katılmak için onay bekleyen kullanıcı isteği.
class KatilimIstegiModeli {
  /// [KatilimIstegiModeli] oluşturur.
  const KatilimIstegiModeli({
    required this.id,
    required this.kullaniciId,
    required this.gorunenAd,
    required this.kullaniciAdi,
    required this.olusturulmaZamani,
  });

  final String id;
  final String kullaniciId;
  final String gorunenAd;
  final String kullaniciAdi;
  final DateTime olusturulmaZamani;
}

/// Herkese açık odalar için sabit kategori sözlüğü.
abstract final class OdaKategorileri {
  /// Kategori kodu → Türkçe görünen etiket eşlemesi.
  static const Map<String, String> etiketler = {
    'genel': 'Genel',
    'yazilim': 'Yazılım',
    'oyun': 'Oyun',
    'spor': 'Spor',
    'egitim': 'Eğitim',
    'muzik': 'Müzik',
    'sohbet': 'Sohbet',
  };

  /// Verilen kategori kodunun Türkçe etiketini döner.
  static String etiket(String kod) => etiketler[kod.toLowerCase()] ?? 'Genel';
}

/// Kullanıcıya gelen bekleyen grup daveti (`room_invitations`).
class GrupDavetiModeli {
  /// [GrupDavetiModeli] oluşturur.
  const GrupDavetiModeli({
    required this.davetId,
    required this.odaId,
    required this.odaAdi,
    this.odaAvatarUrl,
    required this.davetEdenAd,
    required this.davetEdenKullaniciAdi,
    required this.olusturulmaZamani,
  });

  final String davetId;
  final String odaId;
  final String odaAdi;
  final String? odaAvatarUrl;
  final String davetEdenAd;
  final String davetEdenKullaniciAdi;
  final DateTime olusturulmaZamani;
}

/// Kullanıcının yönetici/kurucu olduğu odalara gelen katılım isteği özeti.
class YonetilenIstekModeli {
  /// [YonetilenIstekModeli] oluşturur.
  const YonetilenIstekModeli({
    required this.istekId,
    required this.odaId,
    required this.odaAdi,
    required this.kullaniciId,
    required this.gorunenAd,
    required this.kullaniciAdi,
    required this.olusturulmaZamani,
  });

  final String istekId;
  final String odaId;
  final String odaAdi;
  final String kullaniciId;
  final String gorunenAd;
  final String kullaniciAdi;
  final DateTime olusturulmaZamani;
}

/// Keşfet sekmesinde listelenen herkese açık (Public) oda özeti.
class PublicOdaOzetModeli {
  /// [PublicOdaOzetModeli] oluşturur.
  const PublicOdaOzetModeli({
    required this.id,
    required this.ad,
    required this.aciklama,
    this.avatarUrl,
    required this.kategori,
    required this.katilimOnayiGerekliMi,
    required this.seriSayaci,
    required this.seviye,
    required this.uyeSayisi,
    required this.uyeMi,
    required this.bekleyenIstegiVarMi,
  });

  final String id;
  final String ad;
  final String aciklama;
  final String? avatarUrl;
  final String kategori;
  final bool katilimOnayiGerekliMi;
  final int seriSayaci;
  final int seviye;
  final int uyeSayisi;
  final bool uyeMi;
  final bool bekleyenIstegiVarMi;
}
