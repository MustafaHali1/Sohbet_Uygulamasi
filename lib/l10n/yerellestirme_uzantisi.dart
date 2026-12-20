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

  /// Sohbet listesindeki son mesaj önizleme etiketlerini aktif dile çevirir.
  String sonMesajOnizlemesi(String? ham) {
    final m = metinler;
    if (ham == null || ham.trim().isEmpty) return m.tapToStartChat;
    final metin = ham.trim();
    if (metin == 'Çizim') return m.drawingLabel;
    if (metin == 'Çizim paylaşıldı') return m.drawingShared;
    if (metin == 'Sesli mesaj') return m.voiceMessageLabel;
    if (metin == 'Dairesel video notu') return m.videoNoteLabel;
    if (metin == 'Dosya') return m.fileLabel;
    if (metin.startsWith('Dosya: ')) {
      return '${m.fileLabel}: ${metin.substring(7)}';
    }
    if (metin == 'Anket') return m.pollTitle;
    if (metin.startsWith('Anket: ')) {
      return '${m.pollTitle}: ${metin.substring(7)}';
    }
    if (metin == 'Etkinlik') return m.eventTitle;
    if (metin.startsWith('Etkinlik: ')) {
      return '${m.eventTitle}: ${metin.substring(10)}';
    }
    if (metin == 'Fotoğraf') return m.photoLabel;
    if (metin == 'Video') return m.videoLabel;
    if (metin == 'Yeni mesaj') return m.newMessageLabel;
    return metin;
  }
}
