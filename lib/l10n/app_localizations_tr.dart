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
  String get savedMessages => 'Kendime Mesaj';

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
  String get requestRejectedMsg => 'İstek reddedildi.';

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

  @override
  String get vaultEmptyMessage => 'Bu kasada henüz paylaşılan dosya yok';

  @override
  String get mainMessageLabel => 'Ana Mesaj';

  @override
  String mainMessageByAuthor(String author) {
    return 'Ana Mesaj • $author';
  }

  @override
  String get themeLightName => 'Aydınlık';

  @override
  String get themeDarkName => 'Karanlık';

  @override
  String get themeAmoledName => 'AMOLED Siyah';

  @override
  String get aiPromptSample1 => 'Kareli Barcelona forması';

  @override
  String get aiPromptSample2 => 'Gece ışıklı çam ağacı ormanı fotoğrafı';

  @override
  String get aiPromptSample3 => 'Messi stadyum gecesi';

  @override
  String get aiPromptSample4 => 'Çapraz çizgili siberpunk neon';

  @override
  String get catAll => 'Tümü';

  @override
  String get catGeneral => 'Genel';

  @override
  String get catSoftware => 'Yazılım';

  @override
  String get catGaming => 'Oyun';

  @override
  String get catSports => 'Spor';

  @override
  String get catEducation => 'Eğitim';

  @override
  String get catMusic => 'Müzik';

  @override
  String get catChat => 'Sohbet';

  @override
  String get sendOptionsTitle => 'Özel Gönderim Seçenekleri';

  @override
  String get messageEffectLabel => 'Mesaj Efekti';

  @override
  String get spoilerHideTitle => 'Spoiler Gizleme';

  @override
  String get spoilerHideSubtitle => 'Metin dokunulana kadar bulanık görünür';

  @override
  String get silentSendTitle => 'Sessiz Gönder';

  @override
  String get silentSendSubtitle => 'Alıcıya bildirim sesi çalmadan iletilir';

  @override
  String get addScheduledSend => 'Zamanlanmış Gönderim Ekle';

  @override
  String scheduledFor(String date) {
    return 'Planlandı: $date';
  }

  @override
  String get sendWithThisSetting => 'Bu Ayarla Gönder';

  @override
  String get scheduleAndSend => 'Zamanla ve Gönder';

  @override
  String get selectLiveStatusTitle => 'Canlı Oda Durumunu Seç';

  @override
  String nudgeWithStatus(String status) {
    return 'Dürt • $status';
  }

  @override
  String get memberTypingActivity => 'Bir üye yazıyor...';

  @override
  String get memberRecordingVoiceActivity =>
      'Bir üye sesli mesaj kaydediyor...';

  @override
  String get memberRecordingVideoActivity => 'Bir üye video notu kaydediyor...';

  @override
  String get memberUploadingFileActivity => 'Bir üye dosya yüklüyor...';

  @override
  String get filesTabLabel => 'Dosyalar';

  @override
  String get messageActionLabel => 'Mesaj';

  @override
  String get aboutLabel => 'Hakkında';

  @override
  String get personFallback => 'Kişi';

  @override
  String get chatRoomFallback => 'Sohbet Odası';

  @override
  String streakDaysBadge(int count) {
    return '$count Gün Seri';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Seviye $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Medya Görünürlüğü';

  @override
  String get mediaVisibilityDmSubtitle =>
      'Açıkken bu sohbetteki medyalar telefon galerisine kaydedilir';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'Açıkken bu odadaki medyalar telefon galerisine kaydedilir';

  @override
  String get archiveChatAction => 'Sohbeti Arşivle';

  @override
  String blockPersonAction(String name) {
    return '$name kişisini engelle';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name engellendi.';
  }

  @override
  String get blockUserAction => 'Kullanıcıyı Engelle';

  @override
  String get cancelBtn => 'Vazgeç';

  @override
  String get groupInfoUpdatedMsg => 'Grup bilgileri güncellendi.';

  @override
  String get pickGroupPhotoFromGallery => 'Galeriden Grup Fotoğrafı Seç';

  @override
  String get removeGroupPhoto => 'Grup Fotoğrafını Kaldır';

  @override
  String get groupPhotoUpdatedMsg => 'Grup fotoğrafı güncellendi.';

  @override
  String get groupPhotoRemovedMsg => 'Grup fotoğrafı kaldırıldı.';

  @override
  String get addMemberToRoomTitle => 'Odaya Üye Ekle';

  @override
  String get searchMinCharsHint => 'Aramak için en az 2 karakter yazın';

  @override
  String groupInviteSentMsg(String name) {
    return '$name kullanıcısına grup daveti gönderildi.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name zaten bu odanın üyesi.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Kişi Etiketi';
  }

  @override
  String get transferAndLeaveGroupTitle => 'Sahipliği Devret ve Ayrıl';

  @override
  String get leaveGroupTitle => 'Gruptan Ayrıl';

  @override
  String get leaveLastMemberWarning =>
      'Odadaki son üyesin. Ayrıldığında bu grup ve mesajları otomatik olarak silinecek.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Gruptan ayrılmadan önce yeni kurucuyu seç:';

  @override
  String get confirmLeaveGroup => 'Bu gruptan ayrılmak istediğine emin misin?';

  @override
  String get leaveSilentlyLabel => 'Sessizce ayrıl (sistem mesajı gönderme)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Davet kodu kopyalandı: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Bekleyen Katılım İstekleri ($count)';
  }

  @override
  String get addMemberBtn => 'Üye Ekle';

  @override
  String memberRemovedMsg(String name) {
    return '$name odadan çıkarıldı.';
  }

  @override
  String get editPersonTagAction => 'Kişi Etiketini Düzenle';

  @override
  String get removeAdminAction => 'Yöneticilikten Al';

  @override
  String get makeAdminAction => 'Yönetici Yap';

  @override
  String get removeFromRoomAction => 'Odadan Çıkar';

  @override
  String get publicRoomToggleTitle => 'Herkese Açık (Public) Oda';

  @override
  String get publicRoomToggleSubtitle =>
      'Keşfet listesinde görünür; kapalıysa yalnızca davet koduyla girilir';

  @override
  String get joinApprovalToggleTitle => 'Katılım Onayı (İstekle Giriş)';

  @override
  String get joinApprovalToggleSubtitle =>
      'Davet kodunu girenler yönetici onayladıktan sonra odaya alınır';

  @override
  String get threadsToggleTitle => 'Alt Tartışmalar (Thread)';

  @override
  String get threadsToggleSubtitle =>
      'Açıkken üyeler mesajların altında alt tartışma başlatabilir';

  @override
  String get announcementModeSubtitle =>
      'Yalnızca sahip ve yöneticiler mesaj gönderebilir';

  @override
  String get disappearingMessagesTitle => 'Süreli Mesajlar';

  @override
  String get disappearingMessagesSubtitle =>
      'Yeni mesajlar seçilen süre sonunda otomatik silinir';

  @override
  String get disappearing24Hours => '24 Saat';

  @override
  String get roomNotificationsTitle => 'Oda Bildirimleri';

  @override
  String get roomNotificationsSubtitle =>
      'Bu odadan gelen sesli bildirimleri geçici veya kalıcı sustur';

  @override
  String get mute8Hours => '8 Saat Sessiz';

  @override
  String get mute1Week => '1 Hafta Sessiz';

  @override
  String get transferOwnershipAndLeave => 'Sahipliği Devret ve Gruptan Ayrıl';

  @override
  String get deleteGroupForEveryone => 'Grubu Herkes İçin Kalıcı Sil';

  @override
  String get deleteGroupConfirmTitle => 'Grubu Kalıcı Sil?';

  @override
  String get deleteGroupConfirmBody =>
      'Bu grup ve içindeki tüm mesajlar herkes için kalıcı olarak silinecek.';

  @override
  String get nudgeReceivedMsg => 'Bir oda üyesi seni dürttü!';

  @override
  String get messageScheduledMsg => 'Mesaj belirlenen tarih için zamanlandı.';

  @override
  String get reminderSet1HourMsg => '1 saat sonrası için hatırlatma kuruldu.';

  @override
  String get messageUnpinnedMsg => 'Mesajın sabitlemesi kaldırıldı.';

  @override
  String get messageAddedToStarredMsg => 'Mesaj Yıldızlılar listesine eklendi.';

  @override
  String forwardedPrefix(String text) {
    return 'İletilen: $text';
  }

  @override
  String get mediaFallbackLabel => 'Medya';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Mesaj \"$room\" odasına iletildi.';
  }

  @override
  String get nudgeSentMsg => 'Dürtme gönderildi.';

  @override
  String get brushPen => 'Kalem';

  @override
  String get brushNeon => 'Neon';

  @override
  String get brushHighlighter => 'Fosfor';

  @override
  String get brushEraser => 'Silgi';

  @override
  String get sendBtn => 'Gönder';

  @override
  String get pausedLabel => 'Duraklatıldı';

  @override
  String get noCameraAvailable => 'Cihazda kullanılabilir kamera yok.';

  @override
  String cameraInitFailed(String error) {
    return 'Kamera başlatılamadı: $error';
  }

  @override
  String get viewOnceBadge => '1 Kez Görüntüle';

  @override
  String get screenshotProtectionActive => 'Ekran görüntüsü koruması aktif';

  @override
  String get fullscreenMediaPreview => 'Tam ekran medya önizlemesi';

  @override
  String get pollResultsTitle => 'Anket Sonuçları';

  @override
  String get noVotesYet => 'Henüz oy yok';

  @override
  String get selectOneOrMore => 'Bir veya daha fazla seç';

  @override
  String get selectSingleOption => 'Tek seçenek seç';

  @override
  String get eventResponsesTitle => 'Etkinlik Yanıtları';

  @override
  String get createPollTitle => 'Anket Oluştur';

  @override
  String get optionsLabel => 'Seçenekler';

  @override
  String optionNumberHint(int num) {
    return '+ Seçenek $num';
  }

  @override
  String get allowMultipleAnswers => 'Birden fazla yanıta izin ver';

  @override
  String get createEventTitle => 'Etkinlik Oluştur';

  @override
  String get eventNameHint => 'Etkinlik adı (ör. Akşam Kahvesi)';

  @override
  String get descriptionOptionalHint => 'Açıklama (isteğe bağlı)';

  @override
  String get locationOrVenueHint => 'Konum veya mekan adı';

  @override
  String get messageActionsSemantic => 'Mesaj Aksiyonları';

  @override
  String get mediaOrFileMessage => 'Medya / Dosya mesajı';

  @override
  String get mediaOrSpecialMessage => 'Medya / Özel Mesaj';

  @override
  String operationFailed(String error) {
    return 'İşlem tamamlanamadı: $error';
  }

  @override
  String get resetPasswordHint =>
      'Kayıtlı e-posta adresini yaz, yenileme bağlantısını hemen gönderelim.';

  @override
  String get userFallback => 'Kullanıcı';

  @override
  String memberAddedMsg(String name) {
    return '$name odaya eklendi.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Davet Kodu: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name odaya kabul edildi.';
  }

  @override
  String get roomCategoryLabel => 'Oda Kategorisi';

  @override
  String get announcementModeTitle => 'Duyuru Modu';

  @override
  String get drawingLabel => 'Çizim';

  @override
  String get voiceMessageLabel => 'Sesli mesaj';

  @override
  String get videoNoteLabel => 'Dairesel video notu';

  @override
  String get fileLabel => 'Dosya';

  @override
  String get newMessageLabel => 'Yeni mesaj';

  @override
  String get selfChatSubtitle => 'Sadece sana özel not, dosya ve medya alanı';

  @override
  String get galleryPhotoVideoTitle => 'Galeri (Fotoğraf & Video)';

  @override
  String get galleryPhotoVideoSubtitle => 'Telefondan fotoğraf veya video seç';

  @override
  String get cameraCaptureTitle => 'Kamera';

  @override
  String get cameraCaptureSubtitle => 'Fotoğraf çek veya video kaydet';

  @override
  String get mediaPreviewTitle => 'Medya Gönder';

  @override
  String get captionHint => 'Açıklama veya not ekle (isteğe bağlı)...';

  @override
  String get viewOnceSubtitle => 'Karşı taraf açtıktan sonra kaybolur';

  @override
  String get viewOncePhotoLabel => '1 Kez Görüntüle • Fotoğraf';

  @override
  String get viewOnceVideoLabel => '1 Kez Görüntüle • Video';

  @override
  String get viewOnceOpenedLabel => 'Açıldı';

  @override
  String get photoLabel => 'Fotoğraf';

  @override
  String get videoLabel => 'Video';

  @override
  String get saveToGalleryTooltip => 'Galeriye Kaydet';

  @override
  String get savedToGalleryMsg => 'Galeriye kaydedildi.';

  @override
  String get aiSourceLabel => 'Görsel Kaynağı';

  @override
  String get aiSourceAuto => 'Otomatik';

  @override
  String get aiSourceWeb => 'İnternetten Bul';

  @override
  String get aiSourceAi => 'AI ile Üret';

  @override
  String get aiBadgeWebFound => 'İnternetten Bulundu';

  @override
  String get aiBadgeAiGenerated => 'AI ile Üretildi';

  @override
  String get confirmLogoutTitle => 'Çıkış Yap?';

  @override
  String get confirmLogoutBody =>
      'Oturumun kapatılacak ve cihazdaki yerel önbellek temizlenecek.';

  @override
  String get confirmDeleteMsgTitle => 'Mesajı Sil?';

  @override
  String get confirmDeleteMsgBody =>
      'Bu mesaj herkes için kalıcı olarak silinecek.';

  @override
  String confirmBlockUserBody(String name) {
    return '$name engellenecek. Engellenen kişiden mesaj almazsın.';
  }

  @override
  String get confirmRemoveMemberTitle => 'Üyeyi Çıkar?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name bu odadan çıkarılacak.';
  }

  @override
  String get confirmAdminChangeTitle => 'Yetkiyi Değiştir?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name oda yöneticisi yapılacak.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return '$name yöneticilikten alınacak.';
  }

  @override
  String get confirmRemovePhotoTitle => 'Fotoğrafı Kaldır?';

  @override
  String get confirmRemovePhotoBody => 'Mevcut fotoğraf kaldırılacak.';

  @override
  String get confirmArchiveTitle => 'Sohbeti Arşivle?';

  @override
  String get confirmArchiveBody =>
      'Bu sohbet ana listeden gizlenip Arşiv\'e taşınacak.';

  @override
  String get confirmAiQuotaTitle => 'Günlük Hak Kullanılsın mı?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'Bu işlem günlük 1 hak kullanır (kalan: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Günlük limitin bitti • $time sonra geri açılır';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Kalan günlük hak: $remaining/5';
  }

  @override
  String get confirmBtn => 'Onayla';

  @override
  String get deleteBtn => 'Sil';

  @override
  String get unarchiveChatAction => 'Arşivden Çıkar';

  @override
  String get confirmUnarchiveTitle => 'Arşivden Çıkar?';

  @override
  String get confirmUnarchiveBody =>
      'Bu sohbet tekrar ana sohbet listene taşınacak.';

  @override
  String get chatUnarchivedMsg => 'Sohbet arşivden çıkarıldı.';

  @override
  String get unblockUserAction => 'Engeli Kaldır';

  @override
  String unblockPersonAction(String name) {
    return '$name engelini kaldır';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return '$name adlı kullanıcının engeli kaldırılacak. Tekrar mesajlaşabilirsiniz.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name engeli kaldırıldı.';
  }

  @override
  String get blockedUsersTitle => 'Engellenen Kullanıcılar';

  @override
  String get blockedUsersSubtitle =>
      'Engellediğin kişileri görüntüle veya engeli kaldır';

  @override
  String get noBlockedUsers => 'Engellenen kullanıcı yok.';

  @override
  String get chooseDeleteOptionTitle => 'Mesajı Sil';

  @override
  String get deleteForMeAction => 'Benden Sil';

  @override
  String get deleteForEveryoneAction => 'Herkesten Sil';

  @override
  String get confirmDeleteForMeTitle => 'Benden Silinsin mi?';

  @override
  String get confirmDeleteForMeBody =>
      'Bu mesaj sadece senin için silinecek. Diğer kişiler görmeye devam eder.';
}
