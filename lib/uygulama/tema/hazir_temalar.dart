import 'package:flutter/material.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/kontrast_koruyucu.dart';
import 'package:sohbet_uygulamasi/uygulama/tema/uygulama_renk_tokenlari.dart';

/// Uygulamanın çevrimdışı hazır tüm tema paketlerini (Light, Dark, AMOLED ve
/// 6 Forma Desenli Takım Modu) barındıran tek kaynak deposu.
///
/// Referans: `plan/01b_tasarim_sistemi_ve_renk_kurallari.txt`
abstract final class HazirTemalar {
  /// 1. Aydınlık Mod — Direct Light
  static final UygulamaRenkTokenlari aydinlik = KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'clean_horizon',
      ad: 'Aydınlık',
      parlaklik: Brightness.light,
      desenTipi: FormaDesenTipi.duz,
      camModuMu: false,
      zemin: Color(0xFFFAFAFA),
      yuzey: Color(0xFFF1F3F5),
      gelenBalon: Color(0xFFF1F3F5),
      yukseltilmis: Color(0xFFFFFFFF),
      gidenBalon: Color(0xFF13854E),
      anaVurgu: Color(0xFF13854E),
      ikincilVurgu: Color(0xFF0E6A3D),
      rozetVurgu: Color(0xFFD62839),
      anaMetin: Color(0xFF111827),
      ikincilMetin: Color(0xFF6B7280),
      gidenBalonMetin: Color(0xFFFAFAFA),
      vurguUstuMetin: Color(0xFFFAFAFA),
      inceKenarlik: Color(0xFFE5E7EB),
    ),
  );

  /// 2. Karanlık Mod — Direct Dark
  static final UygulamaRenkTokenlari karanlik = KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'obsidian_slate',
      ad: 'Karanlık',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.duz,
      camModuMu: false,
      zemin: Color(0xFF0A0A0A),
      yuzey: Color(0xFF1C1C1E),
      gelenBalon: Color(0xFF1C1C1E),
      yukseltilmis: Color(0xFF26262A),
      gidenBalon: Color(0xFF13854E),
      anaVurgu: Color(0xFF13854E),
      ikincilVurgu: Color(0xFF0E6A3D),
      rozetVurgu: Color(0xFFD62839),
      anaMetin: Color(0xFFFAFAFA),
      ikincilMetin: Color(0xFF9CA3AF),
      gidenBalonMetin: Color(0xFFFAFAFA),
      vurguUstuMetin: Color(0xFFFAFAFA),
      inceKenarlik: Color(0xFF2C2C2E),
    ),
  );

  /// 3. AMOLED Saf Siyah Mod (Direct Varsayılan)
  static final UygulamaRenkTokenlari amoled = KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'amoled_black',
      ad: 'AMOLED Siyah',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.duz,
      camModuMu: false,
      zemin: Color(0xFF0A0A0A),
      yuzey: Color(0xFF1C1C1E),
      gelenBalon: Color(0xFF1C1C1E),
      yukseltilmis: Color(0xFF26262A),
      gidenBalon: Color(0xFF13854E),
      anaVurgu: Color(0xFF13854E),
      ikincilVurgu: Color(0xFF0E6A3D),
      rozetVurgu: Color(0xFFD62839),
      anaMetin: Color(0xFFFAFAFA),
      ikincilMetin: Color(0xFF9CA3AF),
      gidenBalonMetin: Color(0xFFFAFAFA),
      vurguUstuMetin: Color(0xFFFAFAFA),
      inceKenarlik: Color(0xFF2C2C2E),
    ),
  );

  /// 4. FC Barcelona — Çubuklu Forma + Buzlu Cam
  static final UygulamaRenkTokenlari barcelona =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_barca',
      ad: 'FC Barcelona',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.dikeyCubuklu,
      camModuMu: true,
      zemin: Color(0xFF090D18),
      yuzey: Color(0xD60B1224),
      gelenBalon: Color(0xD60F172A),
      gidenBalon: Color(0xE6003B73),
      anaVurgu: Color(0xFFBE123C),
      ikincilVurgu: Color(0xFFBE123C),
      rozetVurgu: Color(0xFFEDBB00),
      anaMetin: Color(0xFFF8FAFC),
      ikincilMetin: Color(0xFFCBD5E1),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFFFFFFFF),
      inceKenarlik: Color(0x40EDBB00),
      formaBirinciRenk: Color(0xFF004D98),
      formaIkinciRenk: Color(0xFFA50044),
    ),
  );

  /// 5. Galatasaray — Parçalı Forma + Buzlu Cam
  static final UygulamaRenkTokenlari galatasaray =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_gs',
      ad: 'Galatasaray',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.parcali,
      camModuMu: true,
      zemin: Color(0xFF140B0D),
      yuzey: Color(0xDB140B0D),
      gelenBalon: Color(0xDB180E11),
      gidenBalon: Color(0xEB8B0329),
      anaVurgu: Color(0xFFFDB912),
      ikincilVurgu: Color(0xFFFDB912),
      rozetVurgu: Color(0xFFFDB912),
      anaMetin: Color(0xFFF8FAFC),
      ikincilMetin: Color(0xFFD6C3C7),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFF1F070C),
      inceKenarlik: Color(0x4DFDB912),
      formaBirinciRenk: Color(0xFFA90432),
      formaIkinciRenk: Color(0xFFFDB912),
    ),
  );

  /// 6. Fenerbahçe — Çubuklu Forma + Buzlu Cam
  static final UygulamaRenkTokenlari fenerbahce =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_fb',
      ad: 'Fenerbahçe',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.dikeyCubuklu,
      camModuMu: true,
      zemin: Color(0xFF080F1E),
      yuzey: Color(0xDB0D1830),
      gelenBalon: Color(0xDB0F1D3A),
      gidenBalon: Color(0xEB153E82),
      anaVurgu: Color(0xFFFACC15),
      ikincilVurgu: Color(0xFFFACC15),
      rozetVurgu: Color(0xFFFACC15),
      anaMetin: Color(0xFFF8FAFC),
      ikincilMetin: Color(0xFFCBD5E1),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFF0A1B42),
      inceKenarlik: Color(0x4DFACC15),
      formaBirinciRenk: Color(0xFF0D255B),
      formaIkinciRenk: Color(0xFFFACC15),
    ),
  );

  /// 7. Beşiktaş — Çubuklu Siyah-Beyaz Forma + Buzlu Cam
  static final UygulamaRenkTokenlari besiktas =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_bjk',
      ad: 'Beşiktaş',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.dikeyCubuklu,
      camModuMu: true,
      zemin: Color(0xFF09090B),
      yuzey: Color(0xE016161B),
      gelenBalon: Color(0xE01C1C22),
      gidenBalon: Color(0xEB27272F),
      anaVurgu: Color(0xFFDC2626),
      ikincilVurgu: Color(0xFFDC2626),
      rozetVurgu: Color(0xFFF4F4F5),
      anaMetin: Color(0xFFF8FAFC),
      ikincilMetin: Color(0xFFA1A1AA),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFFFFFFFF),
      inceKenarlik: Color(0x40F4F4F5),
      formaBirinciRenk: Color(0xFF111114),
      formaIkinciRenk: Color(0xFFE4E4E7),
    ),
  );

  /// 8. Trabzonspor — Çubuklu Bordo-Mavi Forma + Buzlu Cam
  static final UygulamaRenkTokenlari trabzonspor =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_ts',
      ad: 'Trabzonspor',
      parlaklik: Brightness.dark,
      desenTipi: FormaDesenTipi.dikeyCubuklu,
      camModuMu: true,
      zemin: Color(0xFF100A0D),
      yuzey: Color(0xDB1A0E14),
      gelenBalon: Color(0xDB24141C),
      gidenBalon: Color(0xEB681630),
      anaVurgu: Color(0xFF38BDF8),
      ikincilVurgu: Color(0xFF38BDF8),
      rozetVurgu: Color(0xFF7DD3FC),
      anaMetin: Color(0xFFF8FAFC),
      ikincilMetin: Color(0xFFCBD5E1),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFF081C2E),
      inceKenarlik: Color(0x4D38BDF8),
      formaBirinciRenk: Color(0xFF7C1D3A),
      formaIkinciRenk: Color(0xFF38BDF8),
    ),
  );

  /// 9. Real Madrid — Kraliyet Beyazı & Altın Şerit
  static final UygulamaRenkTokenlari realMadrid =
      KontrastKoruyucu.guvenliHaleGetir(
    const UygulamaRenkTokenlari(
      kimlik: 'takim_rm',
      ad: 'Real Madrid',
      parlaklik: Brightness.light,
      desenTipi: FormaDesenTipi.kraliyetAltinSerit,
      camModuMu: true,
      zemin: Color(0xFFF6F4EF),
      yuzey: Color(0xE6FFFFFF),
      gelenBalon: Color(0xE6F1ECE1),
      gidenBalon: Color(0xF01E3A8A),
      anaVurgu: Color(0xFF1E3A8A),
      ikincilVurgu: Color(0xFFB48C1E),
      rozetVurgu: Color(0xFFC9A227),
      anaMetin: Color(0xFF0F172A),
      ikincilMetin: Color(0xFF475569),
      gidenBalonMetin: Color(0xFFFFFFFF),
      vurguUstuMetin: Color(0xFFFFFFFF),
      inceKenarlik: Color(0x55C9A227),
      formaBirinciRenk: Color(0xFFF6F4EF),
      formaIkinciRenk: Color(0xFFD4AF37),
    ),
  );

  /// Tüm hazır temaların tam listesi.
  static final List<UygulamaRenkTokenlari> tumu = [
    aydinlik,
    karanlik,
    amoled,
    barcelona,
    galatasaray,
    fenerbahce,
    besiktas,
    trabzonspor,
    realMadrid,
  ];

  /// Kimliğe göre hazır temayı bulur; bulunamazsa varsayılan karanlık temayı döner.
  static UygulamaRenkTokenlari kimlikleBul(String kimlik) {
    return tumu.firstWhere(
      (t) => t.kimlik == kimlik,
      orElse: () => karanlik,
    );
  }
}
