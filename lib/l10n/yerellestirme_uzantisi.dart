import 'package:flutter/widgets.dart';
import 'package:sohbet_uygulamasi/l10n/app_localizations.dart';

/// Widget'larda yerelleştirilmiş metinlere kısa erişim (`context.metinler`).
extension YerellestirmeContextUzantisi on BuildContext {
  /// Aktif dildeki [UygulamaMetinleri] örneği.
  UygulamaMetinleri get metinler => UygulamaMetinleri.of(this)!;

  /// Oda kategori kodunu aktif dildeki etikete çevirir.
  String odaKategorisiEtiketi(String kod) {
    final m = metinler;
    return switch (kod.toLowerCase()) {
      'tumu' => m.catAll,
      'genel' => m.catGeneral,
      'yazilim' => m.catSoftware,
      'oyun' => m.catGaming,
      'spor' => m.catSports,
      'egitim' => m.catEducation,
      'muzik' => m.catMusic,
      'sohbet' => m.catChat,
      _ => m.catGeneral,
    };
  }

  /// Standart tema kimliklerini aktif dildeki adına çevirir.
  String temaAdi(String kimlik, String varsayilan) {
    final m = metinler;
    return switch (kimlik) {
      'clean_horizon' => m.themeLightName,
      'obsidian_slate' => m.themeDarkName,
      'amoled_black' => m.themeAmoledName,
      _ => varsayilan,
    };
  }

  /// Canlı durum kodunu veya eski Türkçe sabitini aktif dildeki etikete çevirir.
  String canliDurumEtiketi(String kod) {
    final m = metinler;
    return switch (kod) {
      'available' || 'Müsait' => m.statusAvailable,
      'working' || 'Çalışıyor' => m.statusWorking,
      'break' || 'Molada' => m.statusBreak,
      'busy' || 'Meşgul' => m.statusBusy,
      _ => kod,
    };
  }
}
