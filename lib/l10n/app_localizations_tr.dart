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

  @override
  String get phoneVisibilityTitle => 'Telefon Numarası Görünürlüğü';

  @override
  String get phoneVisibilitySubtitle => 'Kimler telefon numaranı görebilir?';

  @override
  String get visibilityEveryone => 'Herkes';

  @override
  String get visibilitySharedRooms => 'Ortak Odalar';

  @override
  String get visibilityNobody => 'Hiç Kimse';

  @override
  String get groupAddPolicyTitle => 'Gruplara Kimler Ekleyebilir?';

  @override
  String get groupAddPolicySubtitle =>
      'Biri seni bir gruba eklemek istediğinde ne olsun?';

  @override
  String get policyApprovalRequired => 'Önce İzin İste';

  @override
  String get policyEveryone => 'Herkes Ekleyebilir';

  @override
  String get notifSettingsTitle => 'Bildirim Ayarları';

  @override
  String get notifDirectTitle => 'Birebir Mesajlar';

  @override
  String get notifDirectSubtitle =>
      'Özel sohbetlerden gelen mesaj bildirimleri';

  @override
  String get notifGroupTitle => 'Grup Mesajları ve Alt Tartışmalar';

  @override
  String get notifGroupSubtitle => 'Grup sohbetleri ve alt tartışma yanıtları';

  @override
  String get notifMentionsTitle => '@Bahsetmeler ve Dürtme';

  @override
  String get notifMentionsSubtitle =>
      'Biri senden bahsettiğinde veya dürttüğünde';

  @override
  String get notifReactionsTitle => 'Emoji Tepkileri';

  @override
  String get notifReactionsSubtitle => 'Mesajına emoji tepkisi bırakıldığında';

  @override
  String get notifInvitesTitle => 'Grup Davetleri ve Katılım İstekleri';

  @override
  String get notifInvitesSubtitle =>
      'Yeni grup daveti, katılım isteği ve onaylar';

  @override
  String get notifRemindersTitle => 'Hatırlatmalar (Bana Hatırlat)';

  @override
  String get notifRemindersSubtitle =>
      'İşaretlediğin mesajların zamanı geldiğinde';

  @override
  String get notifOverrideMuteTitle => 'Sessiz Odada Bile @Bahsetmeleri Bildir';

  @override
  String get notifOverrideMuteSubtitle =>
      'Oda sessize alınsa bile @bahsetmelerde bildirim al';

  @override
  String get hideLockscreenTitle => 'Kilit Ekranında Mesaj İçeriğini Gizle';

  @override
  String get hideLockscreenSubtitle =>
      'Bildirimlerde yalnızca \"Yeni bildirim\" yazar';

  @override
  String get notifSoundTitle => 'Bildirim Sesi ve Titreşim';

  @override
  String get notifSoundSubtitle => 'Kapatıldığında bildirimler sessiz düşer';

  @override
  String get notifSaveButton => 'Bildirim Ayarlarını Kaydet';

  @override
  String get notifSaved => 'Bildirim ayarları kaydedildi.';

  @override
  String get notifSaveFailed => 'Bildirim ayarları kaydedilemedi.';

  @override
  String get biometricLockTitle => 'Biyometrik Uygulama Kilidi';

  @override
  String get biometricLockSubtitle =>
      'Uygulama kapatılıp açıldığında parmak izi veya cihaz şifresi ister';

  @override
  String get biometricEnabled => 'Biyometrik uygulama kilidi aktif edildi.';

  @override
  String get biometricDisabled => 'Biyometrik uygulama kilidi kapatıldı.';

  @override
  String get biometricFailed =>
      'Biyometrik doğrulama iptal edildi veya cihazda ekran kilidi tanımlı değil.';

  @override
  String get cacheLimitTitle => 'Yerel Önbellek Sınırı (500 MB LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Otomatik temizleme aktif; bulut ve galeri dosyaları korunur.';

  @override
  String get standardModesTitle => 'Standart Modlar';

  @override
  String get teamJerseyModesTitle => 'Forma Desenli Takım Modları';

  @override
  String get aiTeamCardTitle => 'Kendi Takımını AI ile Üret';

  @override
  String get aiTeamCardSubtitle =>
      'Dünyadaki herhangi bir takım veya stil için WCAG kontrast korumalı özel tema oluştur.';

  @override
  String get openAiThemeStudio => 'AI Tema Stüdyosunu Aç';

  @override
  String get themeDeviceOnlyNote =>
      'Seçtiğin tema yalnızca senin cihazında tüm sayfalarda görünür.';

  @override
  String get wcagProtected => 'WCAG Korumalı';

  @override
  String get liveChatPreview => 'Canlı Sohbet Önizlemesi';

  @override
  String get previewMsgIncoming => 'Bu yeni tema çok şık duruyor!';

  @override
  String get previewMsgOutgoing => '5 saniyede AI ile ürettim.';

  @override
  String get describeTheme => 'Temanı Tarif Et';

  @override
  String get describeThemeHint =>
      'Örn: Liverpool çubuklu, göz yormayan gece teması';

  @override
  String get aiGenerateAndApply => 'AI ile Tema Üret ve Uygula';

  @override
  String get pickPhotoBackground => 'Galeriden Fotoğraf Arka Planı Seç';

  @override
  String get aiThemeApplied => 'AI teması WCAG doğrulamasıyla uygulandı.';

  @override
  String get archivedChatsTitle => 'Arşivlenmiş Sohbetler';

  @override
  String get starredMessagesTitle => 'Yıldızlı Mesajlar';

  @override
  String get noArchivedChats => 'Arşivlenmiş sohbet bulunmuyor';

  @override
  String get noStarredMessages => 'Yıldızlı mesaj bulunmuyor';

  @override
  String incomingInvitesTab(int count) {
    return 'Gelen Davetler ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Oda İstekleri ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'Bekleyen grup davetin yok';

  @override
  String get noPendingInvitesDesc =>
      'Biri seni bir gruba davet ettiğinde burada görünecek ve onayına sunulacak.';

  @override
  String get noPendingRequestsTitle => 'Bekleyen katılım isteği yok';

  @override
  String get noPendingRequestsDesc =>
      'Yöneticisi olduğun odalara gelen katılım istekleri burada listelenir.';

  @override
  String get accept => 'Kabul Et';

  @override
  String get reject => 'Reddet';

  @override
  String get approve => 'Onayla';

  @override
  String get newChatTitle => 'Yeni Sohbet';

  @override
  String get tabSearchPeople => 'Kişi Ara';

  @override
  String get tabCreateRoom => 'Oda Kur';

  @override
  String get tabJoinCode => 'Kod';

  @override
  String get tabDiscover => 'Keşfet';

  @override
  String get searchPeopleHint => '@kullanici_adi, ad veya telefon ara...';

  @override
  String get fileVaultTitle => 'Dosya Kasası';

  @override
  String get tabDocs => 'Belgeler';

  @override
  String get tabMedia => 'Medya';

  @override
  String get tabLinks => 'Bağlantılar';

  @override
  String get threadTitle => 'Alt Tartışma';

  @override
  String get threadReplyHint => 'Alt tartışmaya yanıt yaz...';

  @override
  String get tapToStartChat => 'Sohbeti başlatmak için dokun';

  @override
  String daysStreak(int count) {
    return '$count Gün';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Seviye $level • $days gün seri';
  }

  @override
  String get editMessage => 'Mesajı Düzenle';

  @override
  String get roomNameHint => 'Oda Adı (ör. Proje Ekibi)';

  @override
  String get roomDescHint => 'Kısa açıklama (isteğe bağlı)';

  @override
  String get createRoomButton => 'Sohbet Odası Oluştur';

  @override
  String get inviteCodeHint => 'Örn: A7K9-M2P4';

  @override
  String get joinRoomButton => 'Odaya Katıl';

  @override
  String get discoverRoomsHint => 'Herkese açık oda ara...';

  @override
  String get bioHint => 'Hakkında / Biyografi';

  @override
  String get phoneHint => 'Telefon (+905XXXXXXXXX)';

  @override
  String get sendResetLink => 'Sıfırlama Bağlantısı Gönder';

  @override
  String get offOption => 'Kapalı';

  @override
  String get codeCopied => 'Kod bloğu kopyalandı.';

  @override
  String get sendPoll => 'Anketi Gönder';

  @override
  String get sendEvent => 'Etkinliği Gönder';

  @override
  String get appTagline => 'Güvenli Sohbet & Dosya Kasası';

  @override
  String get verifyingSession => 'Güvenli oturum doğrulanıyor...';

  @override
  String get membersOnlyNote => 'Yalnızca kayıtlı üyeler erişebilir';

  @override
  String get authSubtitle => 'Sohbet odaları ve dosya kasasına güvenli erişim';

  @override
  String get phoneOptionalHint => 'Telefon (+905XXXXXXXXX — isteğe bağlı)';

  @override
  String get resetLinkSent =>
      'Sıfırlama bağlantısı e-posta adresinize gönderildi.';

  @override
  String get biometricActiveNote => 'Biyometrik oturum koruması aktif';

  @override
  String get photoBgApplied =>
      'Seçtiğin fotoğraf uygulama arka planı olarak uygulandı.';

  @override
  String get avatarUpdated => 'Profil fotoğrafı güncellendi.';

  @override
  String get avatarRemoved => 'Profil fotoğrafı kaldırıldı.';

  @override
  String get pickFromGallery => 'Galeriden Fotoğraf Seç';

  @override
  String get removeAvatar => 'Profil Fotoğrafını Kaldır';

  @override
  String get openRoom => 'Odayı Aç';

  @override
  String inviteAcceptedMsg(String room) {
    return '\"$room\" odasına katıldın!';
  }

  @override
  String get inviteRejectedMsg => 'Grup daveti reddedildi.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user, \"$room\" odasına kabul edildi.';
  }

  @override
  String get requestRejectedMsg => 'Katılım isteği reddedildi.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) seni davet etti';
  }

  @override
  String get publicRoomTitle => 'Herkese Açık (Public) Oda';

  @override
  String get publicRoomSubtitle =>
      'Keşfet sekmesinde görünür ve arama sonuçlarında çıkar';

  @override
  String get categoryLabel => 'Kategori';

  @override
  String get approvalRequiredTitle => 'Katılım Onayı Gerekli';

  @override
  String get approvalRequiredSubtitle =>
      'Yeni katılmak isteyenler yönetici onayı bekler';

  @override
  String get joinWithCodeTitle => 'Davet Koduyla Gruba Katıl';

  @override
  String get noPublicRoomsTitle => 'Bu kategoride herkese açık oda yok';

  @override
  String get noPublicRoomsSubtitle =>
      'Oda Kur sekmesinden ilk herkese açık topluluğu sen başlatabilirsin.';

  @override
  String get openBtn => 'Aç';

  @override
  String get pendingBtn => 'Bekliyor';

  @override
  String get sendRequestBtn => 'İstek Gönder';

  @override
  String get joinBtn => 'Katıl';

  @override
  String joinRequestSentMsg(String room) {
    return '\"$room\" odasına katılım isteğin gönderildi. Yönetici onayladığında ekleneceksin.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members üye • Seviye $level';
  }

  @override
  String get approvedBadge => 'Onaylı';

  @override
  String get starredEmptySubtitle =>
      'Sohbet içinde herhangi bir mesaja uzun basıp Yıldızla seçtiğinde burada listelenir.';

  @override
  String get firstReplyPrompt => 'Bu konuya ilk yanıtı sen yaz';

  @override
  String get threadEmptySubtitle => 'Odaklanmış alt tartışma';

  @override
  String get threadInputHint => 'Bu konuya yanıt yaz...';

  @override
  String get onlyStarredTooltip => 'Sadece Yıldızlılar';

  @override
  String get undoTooltip => 'Geri Al';

  @override
  String get drawOnPhotoTooltip => 'Fotoğraf Üstüne Çiz';

  @override
  String get changeBgTooltip => 'Zemin Rengini Değiştir';

  @override
  String get cancelRecordTooltip => 'Kaydı İptal Et';

  @override
  String get statusAvailable => 'Müsait';

  @override
  String get statusWorking => 'Çalışıyor';

  @override
  String get statusBreak => 'Molada';

  @override
  String get statusBusy => 'Meşgul';

  @override
  String get noOtherOnlineMembers => 'Odada şu an başka çevrimiçi üye yok';

  @override
  String get nudgeAction => 'Dürt';

  @override
  String get effectStandard => 'Standart';

  @override
  String get effectConfetti => 'Konfeti';

  @override
  String get effectGift => 'Hediye';

  @override
  String get effectWhisper => 'Fısıltı';

  @override
  String get effectEmphasis => 'Vurgu';

  @override
  String get spoilerLabel => 'Spoiler';

  @override
  String get silentLabel => 'Sessiz';

  @override
  String get scheduleLabel => 'Zamanla';

  @override
  String get pinnedBadge => 'Sabitli';

  @override
  String get editedLabel => 'düzenlendi';

  @override
  String get deletedMessageText => 'Bu mesaj silindi';

  @override
  String threadRepliesLink(int count) {
    return '$count yanıt • Alt tartışmayı gör';
  }

  @override
  String get pickAnyEmojiTitle => 'Klavyeden Herhangi Bir Emoji Seç';

  @override
  String get pickAnyEmojiHint => 'Klavyendeki herhangi bir emojiye bas...';

  @override
  String get fileLinkNotFound => 'Dosya bağlantısı bulunamadı.';

  @override
  String downloadingPercent(int percent) {
    return 'İndiriliyor... %$percent';
  }

  @override
  String get tapToOpenFile => 'Açmak için dokun';

  @override
  String get drawingFailed => 'Çizim yüklenemedi';

  @override
  String get drawingShared => 'Çizim paylaşıldı';

  @override
  String get startChatPrompt => 'İlk mesajı göndererek sohbeti başlat';

  @override
  String get announcementOnlyBanner =>
      'Duyuru Modu açık • Yalnızca kurucu ve yöneticiler yazabilir';

  @override
  String get pinnedMessageTitle => 'Sabitlenen Mesaj';

  @override
  String get pinnedContentFallback => 'Sabitlenen içerik';

  @override
  String get replyingFallback => 'Mesaj yanıtlanıyor';

  @override
  String get viewVotes => 'Oyları Gör';

  @override
  String votesCount(int count) {
    return '$count oy';
  }

  @override
  String get rsvpGoing => 'Gidiyorum';

  @override
  String get rsvpMaybe => 'Belki';

  @override
  String get rsvpNotGoing => 'Gidemiyorum';

  @override
  String get viewAttendees => 'Katılımcıları Gör';

  @override
  String get editGroupInfoTitle => 'Grup Bilgilerini Düzenle';

  @override
  String get groupNameLabel => 'Grup Adı';

  @override
  String get groupDescLabel => 'Grup Açıklaması';

  @override
  String get addBtn => 'Ekle';

  @override
  String get memberTagHint => 'Ör. Backend, Tasarımcı, Kaptan';

  @override
  String get disappearing7Days => '7 Gün';

  @override
  String get disappearing30Days => '30 Gün';

  @override
  String get muteOpen => 'Açık';

  @override
  String get muteAlways => 'Her Zaman Sessiz';

  @override
  String get transferAndLeave => 'Devret ve Ayrıl';

  @override
  String get leaveBtn => 'Ayrıl';

  @override
  String get roleOwner => 'Kurucu';

  @override
  String get roleAdmin => 'Yönetici';

  @override
  String get roleMember => 'Üye';
}
