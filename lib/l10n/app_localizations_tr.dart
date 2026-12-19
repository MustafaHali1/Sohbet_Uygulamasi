// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class UygulamaMetinleriTr extends UygulamaMetinleri {
  UygulamaMetinleriTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Sohbet';

  @override
  String get tabChats => 'Sohbetler';

  @override
  String get tabStarred => 'Yıldızlılar';

  @override
  String get tabSettings => 'Ayarlar';

  @override
  String get cancel => 'Vazgeç';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get edit => 'Düzenle';

  @override
  String get send => 'Gönder';

  @override
  String get close => 'Kapat';

  @override
  String get ok => 'Tamam';

  @override
  String get search => 'Ara';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get authLogin => 'Giriş Yap';

  @override
  String get authRegister => 'Kayıt Ol';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authUsername => 'Kullanıcı Adı';

  @override
  String get authDisplayName => 'Görünen Ad';

  @override
  String get authForgotPassword => 'Şifremi Unuttum';

  @override
  String get authResetPasswordTitle => 'Şifre Sıfırlama';

  @override
  String get lockTitle => 'Uygulama Kilitli';

  @override
  String get lockSubtitle => 'Devam etmek için biyometrik doğrulamayı kullanın';

  @override
  String get lockUnlockButton => 'Kilidi Aç';

  @override
  String get chatsTitle => 'Sohbetler';

  @override
  String get filterAll => 'Tümü';

  @override
  String get filterUnread => 'Okunmamış';

  @override
  String get filterGroups => 'Gruplar';

  @override
  String get filterPeople => 'Kişiler';

  @override
  String get savedMessages => 'Kayıtlı Mesajlarım';

  @override
  String get archive => 'Arşiv';

  @override
  String get emptyChatsTitle => 'Henüz aktif sohbetin yok';

  @override
  String get emptyChatsSubtitle =>
      'Sağ üstteki + butonundan yeni oda kurabilir, davet koduyla katılabilir veya kişi arayabilirsin.';

  @override
  String get newChatOrRoom => 'Yeni Sohbet / Oda';

  @override
  String get requestsAndInvites => 'İstekler ve Davetler';

  @override
  String get onlineStatus => 'Çevrimiçi';

  @override
  String get yesterday => 'Dün';

  @override
  String get today => 'Bugün';

  @override
  String get messageHint => 'Mesaj yaz... (```kod``` veya *kalın*)';

  @override
  String get reply => 'Yanıtla';

  @override
  String get thread => 'Alt Tartışma';

  @override
  String get remindMe => '1 Saat Hatırlat';

  @override
  String get star => 'Yıldızla';

  @override
  String get pin => 'Sabitle';

  @override
  String get unpin => 'Sabitlemeyi Kaldır';

  @override
  String get forward => 'İlet';

  @override
  String get messageInfo => 'Mesaj Bilgisi';

  @override
  String readByCount(int count) {
    return 'Okuyanlar ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'İletilenler ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Henüz İletilmedi ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'Henüz teslim bilgisi bulunmuyor.';

  @override
  String get someoneNudgedYou => 'Bir oda üyesi seni dürttü!';

  @override
  String get nudgeSent => 'Dürtme gönderildi.';

  @override
  String get addContentToRoom => 'Odaya İçerik Ekle';

  @override
  String get uploadFileTitle => 'Dosya Yükle (500 MB)';

  @override
  String get uploadFileSubtitle => 'PDF, ZIP, APK, kod veya medya paylaş';

  @override
  String get pollTitle => 'Anket';

  @override
  String get pollSubtitle => 'WhatsApp tarzı tek veya çoklu oy anketi';

  @override
  String get eventTitle => 'Etkinlik';

  @override
  String get eventSubtitle => 'Tarih, konum ve katılım durumu kartı';

  @override
  String get drawingTitle => 'Çizim Tahtası';

  @override
  String get drawingSubtitle => 'Instagram tarzı fırçalı ve neon çizim';

  @override
  String get roomInfoTitle => 'Oda Bilgisi';

  @override
  String membersCount(int count) {
    return 'Üyeler ($count)';
  }

  @override
  String get mediaVisibility => 'Oda Medya Görünürlüğü';

  @override
  String get leaveRoom => 'Odadan Çık';

  @override
  String get deleteRoom => 'Odayı Sil';

  @override
  String get accountAndPrivacy => 'Hesap ve Gizlilik';

  @override
  String get accountAndPrivacySubtitle =>
      'Telefon görünürlüğü, son görülme, mavi tik, yeşil nokta';

  @override
  String get appearanceAndThemes => 'Görünüm ve Forma Modları';

  @override
  String get appearanceAndThemesSubtitle =>
      'Aydınlık, Karanlık, AMOLED ve 6 Takım Forma Modu';

  @override
  String get aiThemeStudio => 'AI Tema Stüdyosu';

  @override
  String get aiThemeStudioSubtitle =>
      'İstediğin takımı veya stili yapay zeka ile anında üret';

  @override
  String get notifications => 'Bildirimler';

  @override
  String get notificationsSubtitle =>
      'Mesaj, bahsetme, tepki, davet ve kilit ekranı gizliliği';

  @override
  String get storageAndSecurity => 'Depolama ve Güvenlik';

  @override
  String get storageAndSecuritySubtitle =>
      'Önbellek temizliği, kilit ekranı gizliliği, biyometrik kilit';

  @override
  String get appLanguage => 'Uygulama Dili';

  @override
  String get phoneLanguage => 'Telefon Dili';

  @override
  String get phoneLanguageDesc => 'Cihaz dilini otomatik takip eder';

  @override
  String get languageChanged => 'Uygulama dili güncellendi.';

  @override
  String get readReceiptsTitle => 'Okundu Bilgisi (Mavi Tik)';

  @override
  String get onlineDotTitle => 'Çevrimiçi Durumu (Yeşil Nokta)';

  @override
  String get onlineDotSubtitle =>
      'Kapatırsan uygulamayı açtığında kimse yeşil nokta görmez';

  @override
  String get saveChanges => 'Değişiklikleri Kaydet';

  @override
  String get settingsSaved => 'Profil ve gizlilik ayarları kaydedildi.';

  @override
  String get safeLogout => 'Güvenli Çıkış Yap';

  @override
  String get safeLogoutSubtitle =>
      'Yerel önbellek ve bildirim tokenı temizlenir';
}
