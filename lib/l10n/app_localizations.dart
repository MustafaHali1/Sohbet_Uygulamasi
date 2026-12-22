import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of UygulamaMetinleri
/// returned by `UygulamaMetinleri.of(context)`.
///
/// Applications need to include `UygulamaMetinleri.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: UygulamaMetinleri.localizationsDelegates,
///   supportedLocales: UygulamaMetinleri.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the UygulamaMetinleri.supportedLocales
/// property.
abstract class UygulamaMetinleri {
  UygulamaMetinleri(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static UygulamaMetinleri? of(BuildContext context) {
    return Localizations.of<UygulamaMetinleri>(context, UygulamaMetinleri);
  }

  static const LocalizationsDelegate<UygulamaMetinleri> delegate =
      _UygulamaMetinleriDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ru'),
    Locale('tr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet'**
  String get appTitle;

  /// No description provided for @tabChats.
  ///
  /// In tr, this message translates to:
  /// **'Sohbetler'**
  String get tabChats;

  /// No description provided for @tabStarred.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlılar'**
  String get tabStarred;

  /// No description provided for @tabSettings.
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get tabSettings;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In tr, this message translates to:
  /// **'Düzenle'**
  String get edit;

  /// No description provided for @send.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get send;

  /// No description provided for @close.
  ///
  /// In tr, this message translates to:
  /// **'Kapat'**
  String get close;

  /// No description provided for @ok.
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get ok;

  /// No description provided for @search.
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get search;

  /// No description provided for @loading.
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor...'**
  String get loading;

  /// No description provided for @authLogin.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get authLogin;

  /// No description provided for @authRegister.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get authRegister;

  /// No description provided for @authEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get authPassword;

  /// No description provided for @authUsername.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcı Adı'**
  String get authUsername;

  /// No description provided for @authDisplayName.
  ///
  /// In tr, this message translates to:
  /// **'Görünen Ad'**
  String get authDisplayName;

  /// No description provided for @authForgotPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi Unuttum'**
  String get authForgotPassword;

  /// No description provided for @authResetPasswordTitle.
  ///
  /// In tr, this message translates to:
  /// **'Şifre Sıfırlama'**
  String get authResetPasswordTitle;

  /// No description provided for @lockTitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Kilitli'**
  String get lockTitle;

  /// No description provided for @lockSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için biyometrik doğrulamayı kullanın'**
  String get lockSubtitle;

  /// No description provided for @lockUnlockButton.
  ///
  /// In tr, this message translates to:
  /// **'Kilidi Aç'**
  String get lockUnlockButton;

  /// No description provided for @chatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbetler'**
  String get chatsTitle;

  /// No description provided for @filterAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get filterAll;

  /// No description provided for @filterUnread.
  ///
  /// In tr, this message translates to:
  /// **'Okunmamış'**
  String get filterUnread;

  /// No description provided for @filterGroups.
  ///
  /// In tr, this message translates to:
  /// **'Gruplar'**
  String get filterGroups;

  /// No description provided for @filterPeople.
  ///
  /// In tr, this message translates to:
  /// **'Kişiler'**
  String get filterPeople;

  /// No description provided for @savedMessages.
  ///
  /// In tr, this message translates to:
  /// **'Kendime Mesaj'**
  String get savedMessages;

  /// No description provided for @archive.
  ///
  /// In tr, this message translates to:
  /// **'Arşiv'**
  String get archive;

  /// No description provided for @emptyChatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Henüz aktif sohbetin yok'**
  String get emptyChatsTitle;

  /// No description provided for @emptyChatsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sağ üstteki + butonundan yeni oda kurabilir, davet koduyla katılabilir veya kişi arayabilirsin.'**
  String get emptyChatsSubtitle;

  /// No description provided for @newChatOrRoom.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Sohbet / Oda'**
  String get newChatOrRoom;

  /// No description provided for @requestsAndInvites.
  ///
  /// In tr, this message translates to:
  /// **'İstekler ve Davetler'**
  String get requestsAndInvites;

  /// No description provided for @onlineStatus.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimiçi'**
  String get onlineStatus;

  /// No description provided for @yesterday.
  ///
  /// In tr, this message translates to:
  /// **'Dün'**
  String get yesterday;

  /// No description provided for @today.
  ///
  /// In tr, this message translates to:
  /// **'Bugün'**
  String get today;

  /// No description provided for @messageHint.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj yaz... (```kod``` veya *kalın*)'**
  String get messageHint;

  /// No description provided for @reply.
  ///
  /// In tr, this message translates to:
  /// **'Yanıtla'**
  String get reply;

  /// No description provided for @thread.
  ///
  /// In tr, this message translates to:
  /// **'Alt Tartışma'**
  String get thread;

  /// No description provided for @remindMe.
  ///
  /// In tr, this message translates to:
  /// **'1 Saat Hatırlat'**
  String get remindMe;

  /// No description provided for @star.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızla'**
  String get star;

  /// No description provided for @pin.
  ///
  /// In tr, this message translates to:
  /// **'Sabitle'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In tr, this message translates to:
  /// **'Sabitlemeyi Kaldır'**
  String get unpin;

  /// No description provided for @forward.
  ///
  /// In tr, this message translates to:
  /// **'İlet'**
  String get forward;

  /// No description provided for @messageInfo.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj Bilgisi'**
  String get messageInfo;

  /// No description provided for @readByCount.
  ///
  /// In tr, this message translates to:
  /// **'Okuyanlar ({count})'**
  String readByCount(int count);

  /// No description provided for @deliveredToCount.
  ///
  /// In tr, this message translates to:
  /// **'İletilenler ({count})'**
  String deliveredToCount(int count);

  /// No description provided for @pendingDeliveryCount.
  ///
  /// In tr, this message translates to:
  /// **'Henüz İletilmedi ({count})'**
  String pendingDeliveryCount(int count);

  /// No description provided for @noDeliveryInfoYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz teslim bilgisi bulunmuyor.'**
  String get noDeliveryInfoYet;

  /// No description provided for @someoneNudgedYou.
  ///
  /// In tr, this message translates to:
  /// **'Bir oda üyesi seni dürttü!'**
  String get someoneNudgedYou;

  /// No description provided for @nudgeSent.
  ///
  /// In tr, this message translates to:
  /// **'Dürtme gönderildi.'**
  String get nudgeSent;

  /// No description provided for @addContentToRoom.
  ///
  /// In tr, this message translates to:
  /// **'Odaya İçerik Ekle'**
  String get addContentToRoom;

  /// No description provided for @uploadFileTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dosya Yükle (500 MB)'**
  String get uploadFileTitle;

  /// No description provided for @uploadFileSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'PDF, ZIP, APK, kod veya medya paylaş'**
  String get uploadFileSubtitle;

  /// No description provided for @pollTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anket'**
  String get pollTitle;

  /// No description provided for @pollSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'WhatsApp tarzı tek veya çoklu oy anketi'**
  String get pollSubtitle;

  /// No description provided for @eventTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik'**
  String get eventTitle;

  /// No description provided for @eventSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Tarih, konum ve katılım durumu kartı'**
  String get eventSubtitle;

  /// No description provided for @drawingTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çizim Tahtası'**
  String get drawingTitle;

  /// No description provided for @drawingSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Instagram tarzı fırçalı ve neon çizim'**
  String get drawingSubtitle;

  /// No description provided for @roomInfoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Oda Bilgisi'**
  String get roomInfoTitle;

  /// No description provided for @membersCount.
  ///
  /// In tr, this message translates to:
  /// **'Üyeler ({count})'**
  String membersCount(int count);

  /// No description provided for @mediaVisibility.
  ///
  /// In tr, this message translates to:
  /// **'Oda Medya Görünürlüğü'**
  String get mediaVisibility;

  /// No description provided for @leaveRoom.
  ///
  /// In tr, this message translates to:
  /// **'Odadan Çık'**
  String get leaveRoom;

  /// No description provided for @deleteRoom.
  ///
  /// In tr, this message translates to:
  /// **'Odayı Sil'**
  String get deleteRoom;

  /// No description provided for @accountAndPrivacy.
  ///
  /// In tr, this message translates to:
  /// **'Hesap ve Gizlilik'**
  String get accountAndPrivacy;

  /// No description provided for @accountAndPrivacySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Telefon görünürlüğü, son görülme, mavi tik, yeşil nokta'**
  String get accountAndPrivacySubtitle;

  /// No description provided for @appearanceAndThemes.
  ///
  /// In tr, this message translates to:
  /// **'Görünüm ve Forma Modları'**
  String get appearanceAndThemes;

  /// No description provided for @appearanceAndThemesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlık, Karanlık, AMOLED ve 6 Takım Forma Modu'**
  String get appearanceAndThemesSubtitle;

  /// No description provided for @aiThemeStudio.
  ///
  /// In tr, this message translates to:
  /// **'AI Tema Stüdyosu'**
  String get aiThemeStudio;

  /// No description provided for @aiThemeStudioSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'İstediğin takımı veya stili yapay zeka ile anında üret'**
  String get aiThemeStudioSubtitle;

  /// No description provided for @notifications.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj, bahsetme, tepki, davet ve kilit ekranı gizliliği'**
  String get notificationsSubtitle;

  /// No description provided for @storageAndSecurity.
  ///
  /// In tr, this message translates to:
  /// **'Depolama ve Güvenlik'**
  String get storageAndSecurity;

  /// No description provided for @storageAndSecuritySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Önbellek temizliği, kilit ekranı gizliliği, biyometrik kilit'**
  String get storageAndSecuritySubtitle;

  /// No description provided for @appLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama Dili'**
  String get appLanguage;

  /// No description provided for @phoneLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Telefon Dili'**
  String get phoneLanguage;

  /// No description provided for @phoneLanguageDesc.
  ///
  /// In tr, this message translates to:
  /// **'Cihaz dilini otomatik takip eder'**
  String get phoneLanguageDesc;

  /// No description provided for @languageChanged.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama dili güncellendi.'**
  String get languageChanged;

  /// No description provided for @readReceiptsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Okundu Bilgisi (Mavi Tik)'**
  String get readReceiptsTitle;

  /// No description provided for @onlineDotTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çevrimiçi Durumu (Yeşil Nokta)'**
  String get onlineDotTitle;

  /// No description provided for @onlineDotSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kapatırsan uygulamayı açtığında kimse yeşil nokta görmez'**
  String get onlineDotSubtitle;

  /// No description provided for @saveChanges.
  ///
  /// In tr, this message translates to:
  /// **'Değişiklikleri Kaydet'**
  String get saveChanges;

  /// No description provided for @settingsSaved.
  ///
  /// In tr, this message translates to:
  /// **'Profil ve gizlilik ayarları kaydedildi.'**
  String get settingsSaved;

  /// No description provided for @safeLogout.
  ///
  /// In tr, this message translates to:
  /// **'Güvenli Çıkış Yap'**
  String get safeLogout;

  /// No description provided for @safeLogoutSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yerel önbellek ve bildirim tokenı temizlenir'**
  String get safeLogoutSubtitle;

  /// No description provided for @phoneVisibilityTitle.
  ///
  /// In tr, this message translates to:
  /// **'Telefon Numarası Görünürlüğü'**
  String get phoneVisibilityTitle;

  /// No description provided for @phoneVisibilitySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kimler telefon numaranı görebilir?'**
  String get phoneVisibilitySubtitle;

  /// No description provided for @visibilityEveryone.
  ///
  /// In tr, this message translates to:
  /// **'Herkes'**
  String get visibilityEveryone;

  /// No description provided for @visibilitySharedRooms.
  ///
  /// In tr, this message translates to:
  /// **'Ortak Odalar'**
  String get visibilitySharedRooms;

  /// No description provided for @visibilityNobody.
  ///
  /// In tr, this message translates to:
  /// **'Hiç Kimse'**
  String get visibilityNobody;

  /// No description provided for @groupAddPolicyTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gruplara Kimler Ekleyebilir?'**
  String get groupAddPolicyTitle;

  /// No description provided for @groupAddPolicySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Biri seni bir gruba eklemek istediğinde ne olsun?'**
  String get groupAddPolicySubtitle;

  /// No description provided for @policyApprovalRequired.
  ///
  /// In tr, this message translates to:
  /// **'Önce İzin İste'**
  String get policyApprovalRequired;

  /// No description provided for @policyEveryone.
  ///
  /// In tr, this message translates to:
  /// **'Herkes Ekleyebilir'**
  String get policyEveryone;

  /// No description provided for @notifSettingsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Ayarları'**
  String get notifSettingsTitle;

  /// No description provided for @notifDirectTitle.
  ///
  /// In tr, this message translates to:
  /// **'Birebir Mesajlar'**
  String get notifDirectTitle;

  /// No description provided for @notifDirectSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Özel sohbetlerden gelen mesaj bildirimleri'**
  String get notifDirectSubtitle;

  /// No description provided for @notifGroupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Grup Mesajları ve Alt Tartışmalar'**
  String get notifGroupTitle;

  /// No description provided for @notifGroupSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Grup sohbetleri ve alt tartışma yanıtları'**
  String get notifGroupSubtitle;

  /// No description provided for @notifMentionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'@Bahsetmeler ve Dürtme'**
  String get notifMentionsTitle;

  /// No description provided for @notifMentionsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Biri senden bahsettiğinde veya dürttüğünde'**
  String get notifMentionsSubtitle;

  /// No description provided for @notifReactionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Emoji Tepkileri'**
  String get notifReactionsTitle;

  /// No description provided for @notifReactionsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Mesajına emoji tepkisi bırakıldığında'**
  String get notifReactionsSubtitle;

  /// No description provided for @notifInvitesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Grup Davetleri ve Katılım İstekleri'**
  String get notifInvitesTitle;

  /// No description provided for @notifInvitesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni grup daveti, katılım isteği ve onaylar'**
  String get notifInvitesSubtitle;

  /// No description provided for @notifRemindersTitle.
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatmalar (Bana Hatırlat)'**
  String get notifRemindersTitle;

  /// No description provided for @notifRemindersSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'İşaretlediğin mesajların zamanı geldiğinde'**
  String get notifRemindersSubtitle;

  /// No description provided for @notifOverrideMuteTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz Odada Bile @Bahsetmeleri Bildir'**
  String get notifOverrideMuteTitle;

  /// No description provided for @notifOverrideMuteSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Oda sessize alınsa bile @bahsetmelerde bildirim al'**
  String get notifOverrideMuteSubtitle;

  /// No description provided for @hideLockscreenTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kilit Ekranında Mesaj İçeriğini Gizle'**
  String get hideLockscreenTitle;

  /// No description provided for @hideLockscreenSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimlerde yalnızca \"Yeni bildirim\" yazar'**
  String get hideLockscreenSubtitle;

  /// No description provided for @notifSoundTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Sesi ve Titreşim'**
  String get notifSoundTitle;

  /// No description provided for @notifSoundSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Kapatıldığında bildirimler sessiz düşer'**
  String get notifSoundSubtitle;

  /// No description provided for @notifSaveButton.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Ayarlarını Kaydet'**
  String get notifSaveButton;

  /// No description provided for @notifSaved.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim ayarları kaydedildi.'**
  String get notifSaved;

  /// No description provided for @notifSaveFailed.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim ayarları kaydedilemedi.'**
  String get notifSaveFailed;

  /// No description provided for @biometricLockTitle.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik Uygulama Kilidi'**
  String get biometricLockTitle;

  /// No description provided for @biometricLockSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Uygulama kapatılıp açıldığında parmak izi veya cihaz şifresi ister'**
  String get biometricLockSubtitle;

  /// No description provided for @biometricEnabled.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik uygulama kilidi aktif edildi.'**
  String get biometricEnabled;

  /// No description provided for @biometricDisabled.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik uygulama kilidi kapatıldı.'**
  String get biometricDisabled;

  /// No description provided for @biometricFailed.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik doğrulama iptal edildi veya cihazda ekran kilidi tanımlı değil.'**
  String get biometricFailed;

  /// No description provided for @cacheLimitTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yerel Önbellek Sınırı (500 MB LRU)'**
  String get cacheLimitTitle;

  /// No description provided for @cacheLimitSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik temizleme aktif; bulut ve galeri dosyaları korunur.'**
  String get cacheLimitSubtitle;

  /// No description provided for @standardModesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Standart Modlar'**
  String get standardModesTitle;

  /// No description provided for @teamJerseyModesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Forma Desenli Takım Modları'**
  String get teamJerseyModesTitle;

  /// No description provided for @aiTeamCardTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kendi Takımını AI ile Üret'**
  String get aiTeamCardTitle;

  /// No description provided for @aiTeamCardSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Dünyadaki herhangi bir takım veya stil için WCAG kontrast korumalı özel tema oluştur.'**
  String get aiTeamCardSubtitle;

  /// No description provided for @openAiThemeStudio.
  ///
  /// In tr, this message translates to:
  /// **'AI Tema Stüdyosunu Aç'**
  String get openAiThemeStudio;

  /// No description provided for @themeDeviceOnlyNote.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin tema yalnızca senin cihazında tüm sayfalarda görünür.'**
  String get themeDeviceOnlyNote;

  /// No description provided for @wcagProtected.
  ///
  /// In tr, this message translates to:
  /// **'WCAG Korumalı'**
  String get wcagProtected;

  /// No description provided for @liveChatPreview.
  ///
  /// In tr, this message translates to:
  /// **'Canlı Sohbet Önizlemesi'**
  String get liveChatPreview;

  /// No description provided for @previewMsgIncoming.
  ///
  /// In tr, this message translates to:
  /// **'Bu yeni tema çok şık duruyor!'**
  String get previewMsgIncoming;

  /// No description provided for @previewMsgOutgoing.
  ///
  /// In tr, this message translates to:
  /// **'5 saniyede AI ile ürettim.'**
  String get previewMsgOutgoing;

  /// No description provided for @describeTheme.
  ///
  /// In tr, this message translates to:
  /// **'Temanı Tarif Et'**
  String get describeTheme;

  /// No description provided for @describeThemeHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: Liverpool çubuklu, göz yormayan gece teması'**
  String get describeThemeHint;

  /// No description provided for @aiGenerateAndApply.
  ///
  /// In tr, this message translates to:
  /// **'AI ile Tema Üret ve Uygula'**
  String get aiGenerateAndApply;

  /// No description provided for @pickPhotoBackground.
  ///
  /// In tr, this message translates to:
  /// **'Galeriden Fotoğraf Arka Planı Seç'**
  String get pickPhotoBackground;

  /// No description provided for @aiThemeApplied.
  ///
  /// In tr, this message translates to:
  /// **'AI teması WCAG doğrulamasıyla uygulandı.'**
  String get aiThemeApplied;

  /// No description provided for @archivedChatsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Arşivlenmiş Sohbetler'**
  String get archivedChatsTitle;

  /// No description provided for @starredMessagesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlı Mesajlar'**
  String get starredMessagesTitle;

  /// No description provided for @noArchivedChats.
  ///
  /// In tr, this message translates to:
  /// **'Arşivlenmiş sohbet bulunmuyor'**
  String get noArchivedChats;

  /// No description provided for @noStarredMessages.
  ///
  /// In tr, this message translates to:
  /// **'Yıldızlı mesaj bulunmuyor'**
  String get noStarredMessages;

  /// No description provided for @incomingInvitesTab.
  ///
  /// In tr, this message translates to:
  /// **'Gelen Davetler ({count})'**
  String incomingInvitesTab(int count);

  /// No description provided for @roomRequestsTab.
  ///
  /// In tr, this message translates to:
  /// **'Oda İstekleri ({count})'**
  String roomRequestsTab(int count);

  /// No description provided for @noPendingInvitesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bekleyen grup davetin yok'**
  String get noPendingInvitesTitle;

  /// No description provided for @noPendingInvitesDesc.
  ///
  /// In tr, this message translates to:
  /// **'Biri seni bir gruba davet ettiğinde burada görünecek ve onayına sunulacak.'**
  String get noPendingInvitesDesc;

  /// No description provided for @noPendingRequestsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bekleyen katılım isteği yok'**
  String get noPendingRequestsTitle;

  /// No description provided for @noPendingRequestsDesc.
  ///
  /// In tr, this message translates to:
  /// **'Yöneticisi olduğun odalara gelen katılım istekleri burada listelenir.'**
  String get noPendingRequestsDesc;

  /// No description provided for @accept.
  ///
  /// In tr, this message translates to:
  /// **'Kabul Et'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In tr, this message translates to:
  /// **'Reddet'**
  String get reject;

  /// No description provided for @approve.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get approve;

  /// No description provided for @newChatTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Sohbet'**
  String get newChatTitle;

  /// No description provided for @tabSearchPeople.
  ///
  /// In tr, this message translates to:
  /// **'Kişi Ara'**
  String get tabSearchPeople;

  /// No description provided for @tabCreateRoom.
  ///
  /// In tr, this message translates to:
  /// **'Oda Kur'**
  String get tabCreateRoom;

  /// No description provided for @tabJoinCode.
  ///
  /// In tr, this message translates to:
  /// **'Kod'**
  String get tabJoinCode;

  /// No description provided for @tabDiscover.
  ///
  /// In tr, this message translates to:
  /// **'Keşfet'**
  String get tabDiscover;

  /// No description provided for @searchPeopleHint.
  ///
  /// In tr, this message translates to:
  /// **'@kullanici_adi, ad veya telefon ara...'**
  String get searchPeopleHint;

  /// No description provided for @fileVaultTitle.
  ///
  /// In tr, this message translates to:
  /// **'Dosya Kasası'**
  String get fileVaultTitle;

  /// No description provided for @tabDocs.
  ///
  /// In tr, this message translates to:
  /// **'Belgeler'**
  String get tabDocs;

  /// No description provided for @tabMedia.
  ///
  /// In tr, this message translates to:
  /// **'Medya'**
  String get tabMedia;

  /// No description provided for @tabLinks.
  ///
  /// In tr, this message translates to:
  /// **'Bağlantılar'**
  String get tabLinks;

  /// No description provided for @threadTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alt Tartışma'**
  String get threadTitle;

  /// No description provided for @threadReplyHint.
  ///
  /// In tr, this message translates to:
  /// **'Alt tartışmaya yanıt yaz...'**
  String get threadReplyHint;

  /// No description provided for @tapToStartChat.
  ///
  /// In tr, this message translates to:
  /// **'Sohbeti başlatmak için dokun'**
  String get tapToStartChat;

  /// No description provided for @daysStreak.
  ///
  /// In tr, this message translates to:
  /// **'{count} Gün'**
  String daysStreak(int count);

  /// No description provided for @levelAndStreak.
  ///
  /// In tr, this message translates to:
  /// **'Seviye {level} • {days} gün seri'**
  String levelAndStreak(int level, int days);

  /// No description provided for @editMessage.
  ///
  /// In tr, this message translates to:
  /// **'Mesajı Düzenle'**
  String get editMessage;

  /// No description provided for @roomNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Oda Adı (ör. Proje Ekibi)'**
  String get roomNameHint;

  /// No description provided for @roomDescHint.
  ///
  /// In tr, this message translates to:
  /// **'Kısa açıklama (isteğe bağlı)'**
  String get roomDescHint;

  /// No description provided for @createRoomButton.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet Odası Oluştur'**
  String get createRoomButton;

  /// No description provided for @inviteCodeHint.
  ///
  /// In tr, this message translates to:
  /// **'Örn: A7K9-M2P4'**
  String get inviteCodeHint;

  /// No description provided for @joinRoomButton.
  ///
  /// In tr, this message translates to:
  /// **'Odaya Katıl'**
  String get joinRoomButton;

  /// No description provided for @discoverRoomsHint.
  ///
  /// In tr, this message translates to:
  /// **'Herkese açık oda ara...'**
  String get discoverRoomsHint;

  /// No description provided for @bioHint.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında / Biyografi'**
  String get bioHint;

  /// No description provided for @phoneHint.
  ///
  /// In tr, this message translates to:
  /// **'Telefon (+905XXXXXXXXX)'**
  String get phoneHint;

  /// No description provided for @sendResetLink.
  ///
  /// In tr, this message translates to:
  /// **'Sıfırlama Bağlantısı Gönder'**
  String get sendResetLink;

  /// No description provided for @offOption.
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get offOption;

  /// No description provided for @codeCopied.
  ///
  /// In tr, this message translates to:
  /// **'Kod bloğu kopyalandı.'**
  String get codeCopied;

  /// No description provided for @sendPoll.
  ///
  /// In tr, this message translates to:
  /// **'Anketi Gönder'**
  String get sendPoll;

  /// No description provided for @sendEvent.
  ///
  /// In tr, this message translates to:
  /// **'Etkinliği Gönder'**
  String get sendEvent;

  /// No description provided for @appTagline.
  ///
  /// In tr, this message translates to:
  /// **'Güvenli Sohbet & Dosya Kasası'**
  String get appTagline;

  /// No description provided for @verifyingSession.
  ///
  /// In tr, this message translates to:
  /// **'Güvenli oturum doğrulanıyor...'**
  String get verifyingSession;

  /// No description provided for @membersOnlyNote.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca kayıtlı üyeler erişebilir'**
  String get membersOnlyNote;

  /// No description provided for @authSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet odaları ve dosya kasasına güvenli erişim'**
  String get authSubtitle;

  /// No description provided for @phoneOptionalHint.
  ///
  /// In tr, this message translates to:
  /// **'Telefon (+905XXXXXXXXX — isteğe bağlı)'**
  String get phoneOptionalHint;

  /// No description provided for @resetLinkSent.
  ///
  /// In tr, this message translates to:
  /// **'Sıfırlama bağlantısı e-posta adresinize gönderildi.'**
  String get resetLinkSent;

  /// No description provided for @biometricActiveNote.
  ///
  /// In tr, this message translates to:
  /// **'Biyometrik oturum koruması aktif'**
  String get biometricActiveNote;

  /// No description provided for @photoBgApplied.
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin fotoğraf uygulama arka planı olarak uygulandı.'**
  String get photoBgApplied;

  /// No description provided for @avatarUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Profil fotoğrafı güncellendi.'**
  String get avatarUpdated;

  /// No description provided for @avatarRemoved.
  ///
  /// In tr, this message translates to:
  /// **'Profil fotoğrafı kaldırıldı.'**
  String get avatarRemoved;

  /// No description provided for @pickFromGallery.
  ///
  /// In tr, this message translates to:
  /// **'Galeriden Fotoğraf Seç'**
  String get pickFromGallery;

  /// No description provided for @removeAvatar.
  ///
  /// In tr, this message translates to:
  /// **'Profil Fotoğrafını Kaldır'**
  String get removeAvatar;

  /// No description provided for @openRoom.
  ///
  /// In tr, this message translates to:
  /// **'Odayı Aç'**
  String get openRoom;

  /// No description provided for @inviteAcceptedMsg.
  ///
  /// In tr, this message translates to:
  /// **'\"{room}\" odasına katıldın!'**
  String inviteAcceptedMsg(String room);

  /// No description provided for @inviteRejectedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Grup daveti reddedildi.'**
  String get inviteRejectedMsg;

  /// No description provided for @requestApprovedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{user}, \"{room}\" odasına kabul edildi.'**
  String requestApprovedMsg(String user, String room);

  /// No description provided for @requestRejectedMsg.
  ///
  /// In tr, this message translates to:
  /// **'İstek reddedildi.'**
  String get requestRejectedMsg;

  /// No description provided for @invitedYouMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} (@{username}) seni davet etti'**
  String invitedYouMsg(String name, String username);

  /// No description provided for @publicRoomTitle.
  ///
  /// In tr, this message translates to:
  /// **'Herkese Açık (Public) Oda'**
  String get publicRoomTitle;

  /// No description provided for @publicRoomSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Keşfet sekmesinde görünür ve arama sonuçlarında çıkar'**
  String get publicRoomSubtitle;

  /// No description provided for @categoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kategori'**
  String get categoryLabel;

  /// No description provided for @approvalRequiredTitle.
  ///
  /// In tr, this message translates to:
  /// **'Katılım Onayı Gerekli'**
  String get approvalRequiredTitle;

  /// No description provided for @approvalRequiredSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni katılmak isteyenler yönetici onayı bekler'**
  String get approvalRequiredSubtitle;

  /// No description provided for @joinWithCodeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet Koduyla Gruba Katıl'**
  String get joinWithCodeTitle;

  /// No description provided for @noPublicRoomsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bu kategoride herkese açık oda yok'**
  String get noPublicRoomsTitle;

  /// No description provided for @noPublicRoomsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Oda Kur sekmesinden ilk herkese açık topluluğu sen başlatabilirsin.'**
  String get noPublicRoomsSubtitle;

  /// No description provided for @openBtn.
  ///
  /// In tr, this message translates to:
  /// **'Aç'**
  String get openBtn;

  /// No description provided for @pendingBtn.
  ///
  /// In tr, this message translates to:
  /// **'Bekliyor'**
  String get pendingBtn;

  /// No description provided for @sendRequestBtn.
  ///
  /// In tr, this message translates to:
  /// **'İstek Gönder'**
  String get sendRequestBtn;

  /// No description provided for @joinBtn.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get joinBtn;

  /// No description provided for @joinRequestSentMsg.
  ///
  /// In tr, this message translates to:
  /// **'\"{room}\" odasına katılım isteğin gönderildi. Yönetici onayladığında ekleneceksin.'**
  String joinRequestSentMsg(String room);

  /// No description provided for @publicRoomMeta.
  ///
  /// In tr, this message translates to:
  /// **'{members} üye • Seviye {level}'**
  String publicRoomMeta(int members, int level);

  /// No description provided for @approvedBadge.
  ///
  /// In tr, this message translates to:
  /// **'Onaylı'**
  String get approvedBadge;

  /// No description provided for @starredEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet içinde herhangi bir mesaja uzun basıp Yıldızla seçtiğinde burada listelenir.'**
  String get starredEmptySubtitle;

  /// No description provided for @firstReplyPrompt.
  ///
  /// In tr, this message translates to:
  /// **'Bu konuya ilk yanıtı sen yaz'**
  String get firstReplyPrompt;

  /// No description provided for @threadEmptySubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Odaklanmış alt tartışma'**
  String get threadEmptySubtitle;

  /// No description provided for @threadInputHint.
  ///
  /// In tr, this message translates to:
  /// **'Bu konuya yanıt yaz...'**
  String get threadInputHint;

  /// No description provided for @onlyStarredTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Sadece Yıldızlılar'**
  String get onlyStarredTooltip;

  /// No description provided for @undoTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Geri Al'**
  String get undoTooltip;

  /// No description provided for @drawOnPhotoTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf Üstüne Çiz'**
  String get drawOnPhotoTooltip;

  /// No description provided for @changeBgTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Zemin Rengini Değiştir'**
  String get changeBgTooltip;

  /// No description provided for @cancelRecordTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Kaydı İptal Et'**
  String get cancelRecordTooltip;

  /// No description provided for @statusAvailable.
  ///
  /// In tr, this message translates to:
  /// **'Müsait'**
  String get statusAvailable;

  /// No description provided for @statusWorking.
  ///
  /// In tr, this message translates to:
  /// **'Çalışıyor'**
  String get statusWorking;

  /// No description provided for @statusBreak.
  ///
  /// In tr, this message translates to:
  /// **'Molada'**
  String get statusBreak;

  /// No description provided for @statusBusy.
  ///
  /// In tr, this message translates to:
  /// **'Meşgul'**
  String get statusBusy;

  /// No description provided for @noOtherOnlineMembers.
  ///
  /// In tr, this message translates to:
  /// **'Odada şu an başka çevrimiçi üye yok'**
  String get noOtherOnlineMembers;

  /// No description provided for @nudgeAction.
  ///
  /// In tr, this message translates to:
  /// **'Dürt'**
  String get nudgeAction;

  /// No description provided for @effectStandard.
  ///
  /// In tr, this message translates to:
  /// **'Standart'**
  String get effectStandard;

  /// No description provided for @effectConfetti.
  ///
  /// In tr, this message translates to:
  /// **'Konfeti'**
  String get effectConfetti;

  /// No description provided for @effectGift.
  ///
  /// In tr, this message translates to:
  /// **'Hediye'**
  String get effectGift;

  /// No description provided for @effectWhisper.
  ///
  /// In tr, this message translates to:
  /// **'Fısıltı'**
  String get effectWhisper;

  /// No description provided for @effectEmphasis.
  ///
  /// In tr, this message translates to:
  /// **'Vurgu'**
  String get effectEmphasis;

  /// No description provided for @spoilerLabel.
  ///
  /// In tr, this message translates to:
  /// **'Spoiler'**
  String get spoilerLabel;

  /// No description provided for @silentLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz'**
  String get silentLabel;

  /// No description provided for @scheduleLabel.
  ///
  /// In tr, this message translates to:
  /// **'Zamanla'**
  String get scheduleLabel;

  /// No description provided for @pinnedBadge.
  ///
  /// In tr, this message translates to:
  /// **'Sabitli'**
  String get pinnedBadge;

  /// No description provided for @editedLabel.
  ///
  /// In tr, this message translates to:
  /// **'düzenlendi'**
  String get editedLabel;

  /// No description provided for @deletedMessageText.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesaj silindi'**
  String get deletedMessageText;

  /// No description provided for @threadRepliesLink.
  ///
  /// In tr, this message translates to:
  /// **'{count} yanıt • Alt tartışmayı gör'**
  String threadRepliesLink(int count);

  /// No description provided for @pickAnyEmojiTitle.
  ///
  /// In tr, this message translates to:
  /// **'Klavyeden Herhangi Bir Emoji Seç'**
  String get pickAnyEmojiTitle;

  /// No description provided for @pickAnyEmojiHint.
  ///
  /// In tr, this message translates to:
  /// **'Klavyendeki herhangi bir emojiye bas...'**
  String get pickAnyEmojiHint;

  /// No description provided for @fileLinkNotFound.
  ///
  /// In tr, this message translates to:
  /// **'Dosya bağlantısı bulunamadı.'**
  String get fileLinkNotFound;

  /// No description provided for @downloadingPercent.
  ///
  /// In tr, this message translates to:
  /// **'İndiriliyor... %{percent}'**
  String downloadingPercent(int percent);

  /// No description provided for @tapToOpenFile.
  ///
  /// In tr, this message translates to:
  /// **'Açmak için dokun'**
  String get tapToOpenFile;

  /// No description provided for @drawingFailed.
  ///
  /// In tr, this message translates to:
  /// **'Çizim yüklenemedi'**
  String get drawingFailed;

  /// No description provided for @drawingShared.
  ///
  /// In tr, this message translates to:
  /// **'Çizim paylaşıldı'**
  String get drawingShared;

  /// No description provided for @startChatPrompt.
  ///
  /// In tr, this message translates to:
  /// **'İlk mesajı göndererek sohbeti başlat'**
  String get startChatPrompt;

  /// No description provided for @announcementOnlyBanner.
  ///
  /// In tr, this message translates to:
  /// **'Duyuru Modu açık • Yalnızca kurucu ve yöneticiler yazabilir'**
  String get announcementOnlyBanner;

  /// No description provided for @pinnedMessageTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sabitlenen Mesaj'**
  String get pinnedMessageTitle;

  /// No description provided for @pinnedContentFallback.
  ///
  /// In tr, this message translates to:
  /// **'Sabitlenen içerik'**
  String get pinnedContentFallback;

  /// No description provided for @replyingFallback.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj yanıtlanıyor'**
  String get replyingFallback;

  /// No description provided for @viewVotes.
  ///
  /// In tr, this message translates to:
  /// **'Oyları Gör'**
  String get viewVotes;

  /// No description provided for @votesCount.
  ///
  /// In tr, this message translates to:
  /// **'{count} oy'**
  String votesCount(int count);

  /// No description provided for @rsvpGoing.
  ///
  /// In tr, this message translates to:
  /// **'Gidiyorum'**
  String get rsvpGoing;

  /// No description provided for @rsvpMaybe.
  ///
  /// In tr, this message translates to:
  /// **'Belki'**
  String get rsvpMaybe;

  /// No description provided for @rsvpNotGoing.
  ///
  /// In tr, this message translates to:
  /// **'Gidemiyorum'**
  String get rsvpNotGoing;

  /// No description provided for @viewAttendees.
  ///
  /// In tr, this message translates to:
  /// **'Katılımcıları Gör'**
  String get viewAttendees;

  /// No description provided for @editGroupInfoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Grup Bilgilerini Düzenle'**
  String get editGroupInfoTitle;

  /// No description provided for @groupNameLabel.
  ///
  /// In tr, this message translates to:
  /// **'Grup Adı'**
  String get groupNameLabel;

  /// No description provided for @groupDescLabel.
  ///
  /// In tr, this message translates to:
  /// **'Grup Açıklaması'**
  String get groupDescLabel;

  /// No description provided for @addBtn.
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get addBtn;

  /// No description provided for @memberTagHint.
  ///
  /// In tr, this message translates to:
  /// **'Ör. Backend, Tasarımcı, Kaptan'**
  String get memberTagHint;

  /// No description provided for @disappearing7Days.
  ///
  /// In tr, this message translates to:
  /// **'7 Gün'**
  String get disappearing7Days;

  /// No description provided for @disappearing30Days.
  ///
  /// In tr, this message translates to:
  /// **'30 Gün'**
  String get disappearing30Days;

  /// No description provided for @muteOpen.
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get muteOpen;

  /// No description provided for @muteAlways.
  ///
  /// In tr, this message translates to:
  /// **'Her Zaman Sessiz'**
  String get muteAlways;

  /// No description provided for @transferAndLeave.
  ///
  /// In tr, this message translates to:
  /// **'Devret ve Ayrıl'**
  String get transferAndLeave;

  /// No description provided for @leaveBtn.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıl'**
  String get leaveBtn;

  /// No description provided for @roleOwner.
  ///
  /// In tr, this message translates to:
  /// **'Kurucu'**
  String get roleOwner;

  /// No description provided for @roleAdmin.
  ///
  /// In tr, this message translates to:
  /// **'Yönetici'**
  String get roleAdmin;

  /// No description provided for @roleMember.
  ///
  /// In tr, this message translates to:
  /// **'Üye'**
  String get roleMember;

  /// No description provided for @vaultEmptyMessage.
  ///
  /// In tr, this message translates to:
  /// **'Bu kasada henüz paylaşılan dosya yok'**
  String get vaultEmptyMessage;

  /// No description provided for @mainMessageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Ana Mesaj'**
  String get mainMessageLabel;

  /// No description provided for @mainMessageByAuthor.
  ///
  /// In tr, this message translates to:
  /// **'Ana Mesaj • {author}'**
  String mainMessageByAuthor(String author);

  /// No description provided for @themeLightName.
  ///
  /// In tr, this message translates to:
  /// **'Aydınlık'**
  String get themeLightName;

  /// No description provided for @themeDarkName.
  ///
  /// In tr, this message translates to:
  /// **'Karanlık'**
  String get themeDarkName;

  /// No description provided for @themeAmoledName.
  ///
  /// In tr, this message translates to:
  /// **'AMOLED Siyah'**
  String get themeAmoledName;

  /// No description provided for @aiPromptSample1.
  ///
  /// In tr, this message translates to:
  /// **'Kareli Barcelona forması'**
  String get aiPromptSample1;

  /// No description provided for @aiPromptSample2.
  ///
  /// In tr, this message translates to:
  /// **'Gece ışıklı çam ağacı ormanı fotoğrafı'**
  String get aiPromptSample2;

  /// No description provided for @aiPromptSample3.
  ///
  /// In tr, this message translates to:
  /// **'Messi stadyum gecesi'**
  String get aiPromptSample3;

  /// No description provided for @aiPromptSample4.
  ///
  /// In tr, this message translates to:
  /// **'Çapraz çizgili siberpunk neon'**
  String get aiPromptSample4;

  /// No description provided for @catAll.
  ///
  /// In tr, this message translates to:
  /// **'Tümü'**
  String get catAll;

  /// No description provided for @catGeneral.
  ///
  /// In tr, this message translates to:
  /// **'Genel'**
  String get catGeneral;

  /// No description provided for @catSoftware.
  ///
  /// In tr, this message translates to:
  /// **'Yazılım'**
  String get catSoftware;

  /// No description provided for @catGaming.
  ///
  /// In tr, this message translates to:
  /// **'Oyun'**
  String get catGaming;

  /// No description provided for @catSports.
  ///
  /// In tr, this message translates to:
  /// **'Spor'**
  String get catSports;

  /// No description provided for @catEducation.
  ///
  /// In tr, this message translates to:
  /// **'Eğitim'**
  String get catEducation;

  /// No description provided for @catMusic.
  ///
  /// In tr, this message translates to:
  /// **'Müzik'**
  String get catMusic;

  /// No description provided for @catChat.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet'**
  String get catChat;

  /// No description provided for @sendOptionsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Özel Gönderim Seçenekleri'**
  String get sendOptionsTitle;

  /// No description provided for @messageEffectLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj Efekti'**
  String get messageEffectLabel;

  /// No description provided for @spoilerHideTitle.
  ///
  /// In tr, this message translates to:
  /// **'Spoiler Gizleme'**
  String get spoilerHideTitle;

  /// No description provided for @spoilerHideSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Metin dokunulana kadar bulanık görünür'**
  String get spoilerHideSubtitle;

  /// No description provided for @silentSendTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz Gönder'**
  String get silentSendTitle;

  /// No description provided for @silentSendSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Alıcıya bildirim sesi çalmadan iletilir'**
  String get silentSendSubtitle;

  /// No description provided for @addScheduledSend.
  ///
  /// In tr, this message translates to:
  /// **'Zamanlanmış Gönderim Ekle'**
  String get addScheduledSend;

  /// No description provided for @scheduledFor.
  ///
  /// In tr, this message translates to:
  /// **'Planlandı: {date}'**
  String scheduledFor(String date);

  /// No description provided for @sendWithThisSetting.
  ///
  /// In tr, this message translates to:
  /// **'Bu Ayarla Gönder'**
  String get sendWithThisSetting;

  /// No description provided for @scheduleAndSend.
  ///
  /// In tr, this message translates to:
  /// **'Zamanla ve Gönder'**
  String get scheduleAndSend;

  /// No description provided for @selectLiveStatusTitle.
  ///
  /// In tr, this message translates to:
  /// **'Canlı Oda Durumunu Seç'**
  String get selectLiveStatusTitle;

  /// No description provided for @nudgeWithStatus.
  ///
  /// In tr, this message translates to:
  /// **'Dürt • {status}'**
  String nudgeWithStatus(String status);

  /// No description provided for @memberTypingActivity.
  ///
  /// In tr, this message translates to:
  /// **'Bir üye yazıyor...'**
  String get memberTypingActivity;

  /// No description provided for @memberRecordingVoiceActivity.
  ///
  /// In tr, this message translates to:
  /// **'Bir üye sesli mesaj kaydediyor...'**
  String get memberRecordingVoiceActivity;

  /// No description provided for @memberRecordingVideoActivity.
  ///
  /// In tr, this message translates to:
  /// **'Bir üye video notu kaydediyor...'**
  String get memberRecordingVideoActivity;

  /// No description provided for @memberUploadingFileActivity.
  ///
  /// In tr, this message translates to:
  /// **'Bir üye dosya yüklüyor...'**
  String get memberUploadingFileActivity;

  /// No description provided for @filesTabLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dosyalar'**
  String get filesTabLabel;

  /// No description provided for @messageActionLabel.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj'**
  String get messageActionLabel;

  /// No description provided for @aboutLabel.
  ///
  /// In tr, this message translates to:
  /// **'Hakkında'**
  String get aboutLabel;

  /// No description provided for @personFallback.
  ///
  /// In tr, this message translates to:
  /// **'Kişi'**
  String get personFallback;

  /// No description provided for @chatRoomFallback.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet Odası'**
  String get chatRoomFallback;

  /// No description provided for @streakDaysBadge.
  ///
  /// In tr, this message translates to:
  /// **'{count} Gün Seri'**
  String streakDaysBadge(int count);

  /// No description provided for @levelXpBadge.
  ///
  /// In tr, this message translates to:
  /// **'Seviye {level} • {xp} XP'**
  String levelXpBadge(int level, int xp);

  /// No description provided for @mediaVisibilityTitle.
  ///
  /// In tr, this message translates to:
  /// **'Medya Görünürlüğü'**
  String get mediaVisibilityTitle;

  /// No description provided for @mediaVisibilityDmSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Açıkken bu sohbetteki medyalar telefon galerisine kaydedilir'**
  String get mediaVisibilityDmSubtitle;

  /// No description provided for @mediaVisibilityRoomSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Açıkken bu odadaki medyalar telefon galerisine kaydedilir'**
  String get mediaVisibilityRoomSubtitle;

  /// No description provided for @archiveChatAction.
  ///
  /// In tr, this message translates to:
  /// **'Sohbeti Arşivle'**
  String get archiveChatAction;

  /// No description provided for @blockPersonAction.
  ///
  /// In tr, this message translates to:
  /// **'{name} kişisini engelle'**
  String blockPersonAction(String name);

  /// No description provided for @personBlockedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} engellendi.'**
  String personBlockedMsg(String name);

  /// No description provided for @blockUserAction.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcıyı Engelle'**
  String get blockUserAction;

  /// No description provided for @cancelBtn.
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get cancelBtn;

  /// No description provided for @groupInfoUpdatedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Grup bilgileri güncellendi.'**
  String get groupInfoUpdatedMsg;

  /// No description provided for @pickGroupPhotoFromGallery.
  ///
  /// In tr, this message translates to:
  /// **'Galeriden Grup Fotoğrafı Seç'**
  String get pickGroupPhotoFromGallery;

  /// No description provided for @removeGroupPhoto.
  ///
  /// In tr, this message translates to:
  /// **'Grup Fotoğrafını Kaldır'**
  String get removeGroupPhoto;

  /// No description provided for @groupPhotoUpdatedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Grup fotoğrafı güncellendi.'**
  String get groupPhotoUpdatedMsg;

  /// No description provided for @groupPhotoRemovedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Grup fotoğrafı kaldırıldı.'**
  String get groupPhotoRemovedMsg;

  /// No description provided for @addMemberToRoomTitle.
  ///
  /// In tr, this message translates to:
  /// **'Odaya Üye Ekle'**
  String get addMemberToRoomTitle;

  /// No description provided for @searchMinCharsHint.
  ///
  /// In tr, this message translates to:
  /// **'Aramak için en az 2 karakter yazın'**
  String get searchMinCharsHint;

  /// No description provided for @groupInviteSentMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} kullanıcısına grup daveti gönderildi.'**
  String groupInviteSentMsg(String name);

  /// No description provided for @alreadyRoomMemberMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} zaten bu odanın üyesi.'**
  String alreadyRoomMemberMsg(String name);

  /// No description provided for @personTagTitle.
  ///
  /// In tr, this message translates to:
  /// **'{name} — Kişi Etiketi'**
  String personTagTitle(String name);

  /// No description provided for @transferAndLeaveGroupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sahipliği Devret ve Ayrıl'**
  String get transferAndLeaveGroupTitle;

  /// No description provided for @leaveGroupTitle.
  ///
  /// In tr, this message translates to:
  /// **'Gruptan Ayrıl'**
  String get leaveGroupTitle;

  /// No description provided for @leaveLastMemberWarning.
  ///
  /// In tr, this message translates to:
  /// **'Odadaki son üyesin. Ayrıldığında bu grup ve mesajları otomatik olarak silinecek.'**
  String get leaveLastMemberWarning;

  /// No description provided for @selectNewOwnerBeforeLeave.
  ///
  /// In tr, this message translates to:
  /// **'Gruptan ayrılmadan önce yeni kurucuyu seç:'**
  String get selectNewOwnerBeforeLeave;

  /// No description provided for @confirmLeaveGroup.
  ///
  /// In tr, this message translates to:
  /// **'Bu gruptan ayrılmak istediğine emin misin?'**
  String get confirmLeaveGroup;

  /// No description provided for @leaveSilentlyLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sessizce ayrıl (sistem mesajı gönderme)'**
  String get leaveSilentlyLabel;

  /// No description provided for @inviteCodeCopiedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodu kopyalandı: {code}'**
  String inviteCodeCopiedMsg(String code);

  /// No description provided for @pendingJoinRequestsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Bekleyen Katılım İstekleri ({count})'**
  String pendingJoinRequestsTitle(int count);

  /// No description provided for @addMemberBtn.
  ///
  /// In tr, this message translates to:
  /// **'Üye Ekle'**
  String get addMemberBtn;

  /// No description provided for @memberRemovedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} odadan çıkarıldı.'**
  String memberRemovedMsg(String name);

  /// No description provided for @editPersonTagAction.
  ///
  /// In tr, this message translates to:
  /// **'Kişi Etiketini Düzenle'**
  String get editPersonTagAction;

  /// No description provided for @removeAdminAction.
  ///
  /// In tr, this message translates to:
  /// **'Yöneticilikten Al'**
  String get removeAdminAction;

  /// No description provided for @makeAdminAction.
  ///
  /// In tr, this message translates to:
  /// **'Yönetici Yap'**
  String get makeAdminAction;

  /// No description provided for @removeFromRoomAction.
  ///
  /// In tr, this message translates to:
  /// **'Odadan Çıkar'**
  String get removeFromRoomAction;

  /// No description provided for @publicRoomToggleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Herkese Açık (Public) Oda'**
  String get publicRoomToggleTitle;

  /// No description provided for @publicRoomToggleSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Keşfet listesinde görünür; kapalıysa yalnızca davet koduyla girilir'**
  String get publicRoomToggleSubtitle;

  /// No description provided for @joinApprovalToggleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Katılım Onayı (İstekle Giriş)'**
  String get joinApprovalToggleTitle;

  /// No description provided for @joinApprovalToggleSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodunu girenler yönetici onayladıktan sonra odaya alınır'**
  String get joinApprovalToggleSubtitle;

  /// No description provided for @threadsToggleTitle.
  ///
  /// In tr, this message translates to:
  /// **'Alt Tartışmalar (Thread)'**
  String get threadsToggleTitle;

  /// No description provided for @threadsToggleSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Açıkken üyeler mesajların altında alt tartışma başlatabilir'**
  String get threadsToggleSubtitle;

  /// No description provided for @announcementModeSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca sahip ve yöneticiler mesaj gönderebilir'**
  String get announcementModeSubtitle;

  /// No description provided for @disappearingMessagesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Süreli Mesajlar'**
  String get disappearingMessagesTitle;

  /// No description provided for @disappearingMessagesSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Yeni mesajlar seçilen süre sonunda otomatik silinir'**
  String get disappearingMessagesSubtitle;

  /// No description provided for @disappearing24Hours.
  ///
  /// In tr, this message translates to:
  /// **'24 Saat'**
  String get disappearing24Hours;

  /// No description provided for @roomNotificationsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Oda Bildirimleri'**
  String get roomNotificationsTitle;

  /// No description provided for @roomNotificationsSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Bu odadan gelen sesli bildirimleri geçici veya kalıcı sustur'**
  String get roomNotificationsSubtitle;

  /// No description provided for @mute8Hours.
  ///
  /// In tr, this message translates to:
  /// **'8 Saat Sessiz'**
  String get mute8Hours;

  /// No description provided for @mute1Week.
  ///
  /// In tr, this message translates to:
  /// **'1 Hafta Sessiz'**
  String get mute1Week;

  /// No description provided for @transferOwnershipAndLeave.
  ///
  /// In tr, this message translates to:
  /// **'Sahipliği Devret ve Gruptan Ayrıl'**
  String get transferOwnershipAndLeave;

  /// No description provided for @deleteGroupForEveryone.
  ///
  /// In tr, this message translates to:
  /// **'Grubu Herkes İçin Kalıcı Sil'**
  String get deleteGroupForEveryone;

  /// No description provided for @deleteGroupConfirmTitle.
  ///
  /// In tr, this message translates to:
  /// **'Grubu Kalıcı Sil?'**
  String get deleteGroupConfirmTitle;

  /// No description provided for @deleteGroupConfirmBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu grup ve içindeki tüm mesajlar herkes için kalıcı olarak silinecek.'**
  String get deleteGroupConfirmBody;

  /// No description provided for @nudgeReceivedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Bir oda üyesi seni dürttü!'**
  String get nudgeReceivedMsg;

  /// No description provided for @messageScheduledMsg.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj belirlenen tarih için zamanlandı.'**
  String get messageScheduledMsg;

  /// No description provided for @reminderSet1HourMsg.
  ///
  /// In tr, this message translates to:
  /// **'1 saat sonrası için hatırlatma kuruldu.'**
  String get reminderSet1HourMsg;

  /// No description provided for @messageUnpinnedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Mesajın sabitlemesi kaldırıldı.'**
  String get messageUnpinnedMsg;

  /// No description provided for @messageAddedToStarredMsg.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj Yıldızlılar listesine eklendi.'**
  String get messageAddedToStarredMsg;

  /// No description provided for @forwardedPrefix.
  ///
  /// In tr, this message translates to:
  /// **'İletilen: {text}'**
  String forwardedPrefix(String text);

  /// No description provided for @mediaFallbackLabel.
  ///
  /// In tr, this message translates to:
  /// **'Medya'**
  String get mediaFallbackLabel;

  /// No description provided for @messageForwardedToRoomMsg.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj \"{room}\" odasına iletildi.'**
  String messageForwardedToRoomMsg(String room);

  /// No description provided for @nudgeSentMsg.
  ///
  /// In tr, this message translates to:
  /// **'Dürtme gönderildi.'**
  String get nudgeSentMsg;

  /// No description provided for @brushPen.
  ///
  /// In tr, this message translates to:
  /// **'Kalem'**
  String get brushPen;

  /// No description provided for @brushNeon.
  ///
  /// In tr, this message translates to:
  /// **'Neon'**
  String get brushNeon;

  /// No description provided for @brushHighlighter.
  ///
  /// In tr, this message translates to:
  /// **'Fosfor'**
  String get brushHighlighter;

  /// No description provided for @brushEraser.
  ///
  /// In tr, this message translates to:
  /// **'Silgi'**
  String get brushEraser;

  /// No description provided for @sendBtn.
  ///
  /// In tr, this message translates to:
  /// **'Gönder'**
  String get sendBtn;

  /// No description provided for @pausedLabel.
  ///
  /// In tr, this message translates to:
  /// **'Duraklatıldı'**
  String get pausedLabel;

  /// No description provided for @noCameraAvailable.
  ///
  /// In tr, this message translates to:
  /// **'Cihazda kullanılabilir kamera yok.'**
  String get noCameraAvailable;

  /// No description provided for @cameraInitFailed.
  ///
  /// In tr, this message translates to:
  /// **'Kamera başlatılamadı: {error}'**
  String cameraInitFailed(String error);

  /// No description provided for @viewOnceBadge.
  ///
  /// In tr, this message translates to:
  /// **'1 Kez Görüntüle'**
  String get viewOnceBadge;

  /// No description provided for @screenshotProtectionActive.
  ///
  /// In tr, this message translates to:
  /// **'Ekran görüntüsü koruması aktif'**
  String get screenshotProtectionActive;

  /// No description provided for @fullscreenMediaPreview.
  ///
  /// In tr, this message translates to:
  /// **'Tam ekran medya önizlemesi'**
  String get fullscreenMediaPreview;

  /// No description provided for @pollResultsTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anket Sonuçları'**
  String get pollResultsTitle;

  /// No description provided for @noVotesYet.
  ///
  /// In tr, this message translates to:
  /// **'Henüz oy yok'**
  String get noVotesYet;

  /// No description provided for @selectOneOrMore.
  ///
  /// In tr, this message translates to:
  /// **'Bir veya daha fazla seç'**
  String get selectOneOrMore;

  /// No description provided for @selectSingleOption.
  ///
  /// In tr, this message translates to:
  /// **'Tek seçenek seç'**
  String get selectSingleOption;

  /// No description provided for @eventResponsesTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik Yanıtları'**
  String get eventResponsesTitle;

  /// No description provided for @createPollTitle.
  ///
  /// In tr, this message translates to:
  /// **'Anket Oluştur'**
  String get createPollTitle;

  /// No description provided for @optionsLabel.
  ///
  /// In tr, this message translates to:
  /// **'Seçenekler'**
  String get optionsLabel;

  /// No description provided for @optionNumberHint.
  ///
  /// In tr, this message translates to:
  /// **'+ Seçenek {num}'**
  String optionNumberHint(int num);

  /// No description provided for @allowMultipleAnswers.
  ///
  /// In tr, this message translates to:
  /// **'Birden fazla yanıta izin ver'**
  String get allowMultipleAnswers;

  /// No description provided for @createEventTitle.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik Oluştur'**
  String get createEventTitle;

  /// No description provided for @eventNameHint.
  ///
  /// In tr, this message translates to:
  /// **'Etkinlik adı (ör. Akşam Kahvesi)'**
  String get eventNameHint;

  /// No description provided for @descriptionOptionalHint.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama (isteğe bağlı)'**
  String get descriptionOptionalHint;

  /// No description provided for @locationOrVenueHint.
  ///
  /// In tr, this message translates to:
  /// **'Konum veya mekan adı'**
  String get locationOrVenueHint;

  /// No description provided for @messageActionsSemantic.
  ///
  /// In tr, this message translates to:
  /// **'Mesaj Aksiyonları'**
  String get messageActionsSemantic;

  /// No description provided for @mediaOrFileMessage.
  ///
  /// In tr, this message translates to:
  /// **'Medya / Dosya mesajı'**
  String get mediaOrFileMessage;

  /// No description provided for @mediaOrSpecialMessage.
  ///
  /// In tr, this message translates to:
  /// **'Medya / Özel Mesaj'**
  String get mediaOrSpecialMessage;

  /// No description provided for @operationFailed.
  ///
  /// In tr, this message translates to:
  /// **'İşlem tamamlanamadı: {error}'**
  String operationFailed(String error);

  /// No description provided for @resetPasswordHint.
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı e-posta adresini yaz, yenileme bağlantısını hemen gönderelim.'**
  String get resetPasswordHint;

  /// No description provided for @userFallback.
  ///
  /// In tr, this message translates to:
  /// **'Kullanıcı'**
  String get userFallback;

  /// No description provided for @memberAddedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} odaya eklendi.'**
  String memberAddedMsg(String name);

  /// No description provided for @inviteCodeLabel.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu: {code}'**
  String inviteCodeLabel(String code);

  /// No description provided for @memberAcceptedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} odaya kabul edildi.'**
  String memberAcceptedMsg(String name);

  /// No description provided for @roomCategoryLabel.
  ///
  /// In tr, this message translates to:
  /// **'Oda Kategorisi'**
  String get roomCategoryLabel;

  /// No description provided for @announcementModeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Duyuru Modu'**
  String get announcementModeTitle;

  /// No description provided for @drawingLabel.
  ///
  /// In tr, this message translates to:
  /// **'Çizim'**
  String get drawingLabel;

  /// No description provided for @voiceMessageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Sesli mesaj'**
  String get voiceMessageLabel;

  /// No description provided for @videoNoteLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dairesel video notu'**
  String get videoNoteLabel;

  /// No description provided for @fileLabel.
  ///
  /// In tr, this message translates to:
  /// **'Dosya'**
  String get fileLabel;

  /// No description provided for @newMessageLabel.
  ///
  /// In tr, this message translates to:
  /// **'Yeni mesaj'**
  String get newMessageLabel;

  /// No description provided for @selfChatSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Sadece sana özel not, dosya ve medya alanı'**
  String get selfChatSubtitle;

  /// No description provided for @galleryPhotoVideoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Galeri (Fotoğraf & Video)'**
  String get galleryPhotoVideoTitle;

  /// No description provided for @galleryPhotoVideoSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Telefondan fotoğraf veya video seç'**
  String get galleryPhotoVideoSubtitle;

  /// No description provided for @cameraCaptureTitle.
  ///
  /// In tr, this message translates to:
  /// **'Kamera'**
  String get cameraCaptureTitle;

  /// No description provided for @cameraCaptureSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf çek veya video kaydet'**
  String get cameraCaptureSubtitle;

  /// No description provided for @mediaPreviewTitle.
  ///
  /// In tr, this message translates to:
  /// **'Medya Gönder'**
  String get mediaPreviewTitle;

  /// No description provided for @captionHint.
  ///
  /// In tr, this message translates to:
  /// **'Açıklama veya not ekle (isteğe bağlı)...'**
  String get captionHint;

  /// No description provided for @viewOnceSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Karşı taraf açtıktan sonra kaybolur'**
  String get viewOnceSubtitle;

  /// No description provided for @viewOncePhotoLabel.
  ///
  /// In tr, this message translates to:
  /// **'1 Kez Görüntüle • Fotoğraf'**
  String get viewOncePhotoLabel;

  /// No description provided for @viewOnceVideoLabel.
  ///
  /// In tr, this message translates to:
  /// **'1 Kez Görüntüle • Video'**
  String get viewOnceVideoLabel;

  /// No description provided for @viewOnceOpenedLabel.
  ///
  /// In tr, this message translates to:
  /// **'Açıldı'**
  String get viewOnceOpenedLabel;

  /// No description provided for @photoLabel.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğraf'**
  String get photoLabel;

  /// No description provided for @videoLabel.
  ///
  /// In tr, this message translates to:
  /// **'Video'**
  String get videoLabel;

  /// No description provided for @saveToGalleryTooltip.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye Kaydet'**
  String get saveToGalleryTooltip;

  /// No description provided for @savedToGalleryMsg.
  ///
  /// In tr, this message translates to:
  /// **'Galeriye kaydedildi.'**
  String get savedToGalleryMsg;

  /// No description provided for @aiSourceLabel.
  ///
  /// In tr, this message translates to:
  /// **'Görsel Kaynağı'**
  String get aiSourceLabel;

  /// No description provided for @aiSourceAuto.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik'**
  String get aiSourceAuto;

  /// No description provided for @aiSourceWeb.
  ///
  /// In tr, this message translates to:
  /// **'İnternetten Bul'**
  String get aiSourceWeb;

  /// No description provided for @aiSourceAi.
  ///
  /// In tr, this message translates to:
  /// **'AI ile Üret'**
  String get aiSourceAi;

  /// No description provided for @aiBadgeWebFound.
  ///
  /// In tr, this message translates to:
  /// **'İnternetten Bulundu'**
  String get aiBadgeWebFound;

  /// No description provided for @aiBadgeAiGenerated.
  ///
  /// In tr, this message translates to:
  /// **'AI ile Üretildi'**
  String get aiBadgeAiGenerated;

  /// No description provided for @confirmLogoutTitle.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap?'**
  String get confirmLogoutTitle;

  /// No description provided for @confirmLogoutBody.
  ///
  /// In tr, this message translates to:
  /// **'Oturumun kapatılacak ve cihazdaki yerel önbellek temizlenecek.'**
  String get confirmLogoutBody;

  /// No description provided for @confirmDeleteMsgTitle.
  ///
  /// In tr, this message translates to:
  /// **'Mesajı Sil?'**
  String get confirmDeleteMsgTitle;

  /// No description provided for @confirmDeleteMsgBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesaj herkes için kalıcı olarak silinecek.'**
  String get confirmDeleteMsgBody;

  /// No description provided for @confirmBlockUserBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} engellenecek. Engellenen kişiden mesaj almazsın.'**
  String confirmBlockUserBody(String name);

  /// No description provided for @confirmRemoveMemberTitle.
  ///
  /// In tr, this message translates to:
  /// **'Üyeyi Çıkar?'**
  String get confirmRemoveMemberTitle;

  /// No description provided for @confirmRemoveMemberBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} bu odadan çıkarılacak.'**
  String confirmRemoveMemberBody(String name);

  /// No description provided for @confirmAdminChangeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Yetkiyi Değiştir?'**
  String get confirmAdminChangeTitle;

  /// No description provided for @confirmMakeAdminBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} oda yöneticisi yapılacak.'**
  String confirmMakeAdminBody(String name);

  /// No description provided for @confirmRemoveAdminBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} yöneticilikten alınacak.'**
  String confirmRemoveAdminBody(String name);

  /// No description provided for @confirmRemovePhotoTitle.
  ///
  /// In tr, this message translates to:
  /// **'Fotoğrafı Kaldır?'**
  String get confirmRemovePhotoTitle;

  /// No description provided for @confirmRemovePhotoBody.
  ///
  /// In tr, this message translates to:
  /// **'Mevcut fotoğraf kaldırılacak.'**
  String get confirmRemovePhotoBody;

  /// No description provided for @confirmArchiveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Sohbeti Arşivle?'**
  String get confirmArchiveTitle;

  /// No description provided for @confirmArchiveBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu sohbet ana listeden gizlenip Arşiv\'e taşınacak.'**
  String get confirmArchiveBody;

  /// No description provided for @confirmAiQuotaTitle.
  ///
  /// In tr, this message translates to:
  /// **'Günlük Hak Kullanılsın mı?'**
  String get confirmAiQuotaTitle;

  /// No description provided for @confirmAiQuotaBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu işlem günlük 1 hak kullanır (kalan: {remaining}/5).'**
  String confirmAiQuotaBody(int remaining);

  /// No description provided for @aiLimitReachedCountdown.
  ///
  /// In tr, this message translates to:
  /// **'Günlük limitin bitti • {time} sonra geri açılır'**
  String aiLimitReachedCountdown(String time);

  /// No description provided for @aiRemainingQuotaLabel.
  ///
  /// In tr, this message translates to:
  /// **'Kalan günlük hak: {remaining}/5'**
  String aiRemainingQuotaLabel(int remaining);

  /// No description provided for @confirmBtn.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get confirmBtn;

  /// No description provided for @deleteBtn.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get deleteBtn;

  /// No description provided for @unarchiveChatAction.
  ///
  /// In tr, this message translates to:
  /// **'Arşivden Çıkar'**
  String get unarchiveChatAction;

  /// No description provided for @confirmUnarchiveTitle.
  ///
  /// In tr, this message translates to:
  /// **'Arşivden Çıkar?'**
  String get confirmUnarchiveTitle;

  /// No description provided for @confirmUnarchiveBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu sohbet tekrar ana sohbet listene taşınacak.'**
  String get confirmUnarchiveBody;

  /// No description provided for @chatUnarchivedMsg.
  ///
  /// In tr, this message translates to:
  /// **'Sohbet arşivden çıkarıldı.'**
  String get chatUnarchivedMsg;

  /// No description provided for @unblockUserAction.
  ///
  /// In tr, this message translates to:
  /// **'Engeli Kaldır'**
  String get unblockUserAction;

  /// No description provided for @unblockPersonAction.
  ///
  /// In tr, this message translates to:
  /// **'{name} engelini kaldır'**
  String unblockPersonAction(String name);

  /// No description provided for @confirmUnblockUserBody.
  ///
  /// In tr, this message translates to:
  /// **'{name} adlı kullanıcının engeli kaldırılacak. Tekrar mesajlaşabilirsiniz.'**
  String confirmUnblockUserBody(String name);

  /// No description provided for @personUnblockedMsg.
  ///
  /// In tr, this message translates to:
  /// **'{name} engeli kaldırıldı.'**
  String personUnblockedMsg(String name);

  /// No description provided for @blockedUsersTitle.
  ///
  /// In tr, this message translates to:
  /// **'Engellenen Kullanıcılar'**
  String get blockedUsersTitle;

  /// No description provided for @blockedUsersSubtitle.
  ///
  /// In tr, this message translates to:
  /// **'Engellediğin kişileri görüntüle veya engeli kaldır'**
  String get blockedUsersSubtitle;

  /// No description provided for @noBlockedUsers.
  ///
  /// In tr, this message translates to:
  /// **'Engellenen kullanıcı yok.'**
  String get noBlockedUsers;

  /// No description provided for @chooseDeleteOptionTitle.
  ///
  /// In tr, this message translates to:
  /// **'Mesajı Sil'**
  String get chooseDeleteOptionTitle;

  /// No description provided for @deleteForMeAction.
  ///
  /// In tr, this message translates to:
  /// **'Benden Sil'**
  String get deleteForMeAction;

  /// No description provided for @deleteForEveryoneAction.
  ///
  /// In tr, this message translates to:
  /// **'Herkesten Sil'**
  String get deleteForEveryoneAction;

  /// No description provided for @confirmDeleteForMeTitle.
  ///
  /// In tr, this message translates to:
  /// **'Benden Silinsin mi?'**
  String get confirmDeleteForMeTitle;

  /// No description provided for @confirmDeleteForMeBody.
  ///
  /// In tr, this message translates to:
  /// **'Bu mesaj sadece senin için silinecek. Diğer kişiler görmeye devam eder.'**
  String get confirmDeleteForMeBody;
}

class _UygulamaMetinleriDelegate
    extends LocalizationsDelegate<UygulamaMetinleri> {
  const _UygulamaMetinleriDelegate();

  @override
  Future<UygulamaMetinleri> load(Locale locale) {
    return SynchronousFuture<UygulamaMetinleri>(
      lookupUygulamaMetinleri(locale),
    );
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'es',
    'fr',
    'ru',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_UygulamaMetinleriDelegate old) => false;
}

UygulamaMetinleri lookupUygulamaMetinleri(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return UygulamaMetinleriAr();
    case 'de':
      return UygulamaMetinleriDe();
    case 'en':
      return UygulamaMetinleriEn();
    case 'es':
      return UygulamaMetinleriEs();
    case 'fr':
      return UygulamaMetinleriFr();
    case 'ru':
      return UygulamaMetinleriRu();
    case 'tr':
      return UygulamaMetinleriTr();
  }

  throw FlutterError(
    'UygulamaMetinleri.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
