// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class UygulamaMetinleriAr extends UygulamaMetinleri {
  UygulamaMetinleriAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'دردشة';

  @override
  String get tabChats => 'المحادثات';

  @override
  String get tabStarred => 'المميزة بنجمة';

  @override
  String get tabSettings => 'الإعدادات';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تعديل';

  @override
  String get send => 'إرسال';

  @override
  String get close => 'إغلاق';

  @override
  String get ok => 'حسناً';

  @override
  String get search => 'بحث';

  @override
  String get loading => 'جارٍ التحميل...';

  @override
  String get authLogin => 'تسجيل الدخول';

  @override
  String get authRegister => 'إنشاء حساب';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authUsername => 'اسم المستخدم';

  @override
  String get authDisplayName => 'الاسم الظاهر';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور';

  @override
  String get authResetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get lockTitle => 'التطبيق مقفل';

  @override
  String get lockSubtitle => 'استخدم التحقق البيومتري للمتابعة';

  @override
  String get lockUnlockButton => 'فتح القفل';

  @override
  String get chatsTitle => 'المحادثات';

  @override
  String get filterAll => 'الكل';

  @override
  String get filterUnread => 'غير مقروءة';

  @override
  String get filterGroups => 'المجموعات';

  @override
  String get filterPeople => 'الأشخاص';

  @override
  String get savedMessages => 'الرسائل المحفوظة';

  @override
  String get archive => 'الأرشيف';

  @override
  String get emptyChatsTitle => 'لا توجد محادثات نشطة بعد';

  @override
  String get emptyChatsSubtitle =>
      'اضغط على + في الأعلى لإنشاء غرفة أو الانضمام برمز دعوة أو البحث عن شخص.';

  @override
  String get newChatOrRoom => 'محادثة / غرفة جديدة';

  @override
  String get requestsAndInvites => 'الطلبات والدعوات';

  @override
  String get onlineStatus => 'متصل الآن';

  @override
  String get yesterday => 'أمس';

  @override
  String get today => 'اليوم';

  @override
  String get messageHint => 'اكتب رسالة... (```كود``` أو *عريض*)';

  @override
  String get reply => 'رد';

  @override
  String get thread => 'سلسلة فرعية';

  @override
  String get remindMe => 'تذكير بعد ساعة';

  @override
  String get star => 'تمييز بنجمة';

  @override
  String get pin => 'تثبيت';

  @override
  String get unpin => 'إلغاء التثبيت';

  @override
  String get forward => 'إعادة توجيه';

  @override
  String get messageInfo => 'معلومات الرسالة';

  @override
  String readByCount(int count) {
    return 'قرأها ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'تم التسليم ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'لم يُسلّم بعد ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'لا توجد معلومات تسليم بعد.';

  @override
  String get someoneNudgedYou => 'قام أحد أعضاء الغرفة بتنبيهك!';

  @override
  String get nudgeSent => 'تم إرسال التنبيه.';

  @override
  String get addContentToRoom => 'إضافة محتوى للغرفة';

  @override
  String get uploadFileTitle => 'رفع ملف (500 ميجابايت)';

  @override
  String get uploadFileSubtitle => 'مشاركة PDF أو ZIP أو APK أو كود أو وسائط';

  @override
  String get pollTitle => 'استطلاع رأي';

  @override
  String get pollSubtitle => 'استطلاع بخيار واحد أو متعدد على طريقة واتساب';

  @override
  String get eventTitle => 'فعالية';

  @override
  String get eventSubtitle => 'بطاقة التاريخ والموقع وحالة الحضور';

  @override
  String get drawingTitle => 'لوحة الرسم';

  @override
  String get drawingSubtitle => 'رسم بفرش ونيون على طريقة إنستغرام';

  @override
  String get roomInfoTitle => 'معلومات الغرفة';

  @override
  String membersCount(int count) {
    return 'الأعضاء ($count)';
  }

  @override
  String get mediaVisibility => 'ظهور وسائط الغرفة';

  @override
  String get leaveRoom => 'مغادرة الغرفة';

  @override
  String get deleteRoom => 'حذف الغرفة';

  @override
  String get accountAndPrivacy => 'الحساب والخصوصية';

  @override
  String get accountAndPrivacySubtitle =>
      'ظهور الهاتف، آخر ظهور، علامات القراءة، النقطة الخضراء';

  @override
  String get appearanceAndThemes => 'المظهر وأنماط القمصان';

  @override
  String get appearanceAndThemesSubtitle =>
      'فاتح، داكن، AMOLED و6 أنماط قمصان للفرق';

  @override
  String get aiThemeStudio => 'استوديو السمات بالذكاء الاصطناعي';

  @override
  String get aiThemeStudioSubtitle =>
      'أنشئ أي سمة فريق أو نمط فوراً بالذكاء الاصطناعي';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsSubtitle =>
      'الرسائل والإشارات والتفاعلات والدعوات وخصوصية شاشة القفل';

  @override
  String get storageAndSecurity => 'التخزين والأمان';

  @override
  String get storageAndSecuritySubtitle =>
      'تنظيف الذاكرة المؤقتة، خصوصية القفل، القفل البيومتري';

  @override
  String get appLanguage => 'لغة التطبيق';

  @override
  String get phoneLanguage => 'لغة الهاتف';

  @override
  String get phoneLanguageDesc => 'يتبع لغة الجهاز تلقائياً';

  @override
  String get languageChanged => 'تم تحديث لغة التطبيق.';

  @override
  String get readReceiptsTitle => 'إشعارات القراءة (العلامات الزرقاء)';

  @override
  String get onlineDotTitle => 'حالة الاتصال (النقطة الخضراء)';

  @override
  String get onlineDotSubtitle =>
      'عند إيقافها لن يرى أحد النقطة الخضراء عند فتح التطبيق';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get settingsSaved => 'تم حفظ إعدادات الملف الشخصي والخصوصية.';

  @override
  String get safeLogout => 'تسجيل الخروج الآمن';

  @override
  String get safeLogoutSubtitle => 'سيتم مسح الذاكرة المؤقتة ورمز الإشعارات';

  @override
  String get phoneVisibilityTitle => 'ظهور رقم الهاتف';

  @override
  String get phoneVisibilitySubtitle => 'من يمكنه رؤية رقم هاتفك؟';

  @override
  String get visibilityEveryone => 'الجميع';

  @override
  String get visibilitySharedRooms => 'الغرف المشتركة';

  @override
  String get visibilityNobody => 'لا أحد';

  @override
  String get groupAddPolicyTitle => 'من يمكنه إضافتك للمجموعات؟';

  @override
  String get groupAddPolicySubtitle =>
      'ماذا يحدث عندما يريد شخص إضافتك إلى مجموعة؟';

  @override
  String get policyApprovalRequired => 'طلب الإذن أولاً';

  @override
  String get policyEveryone => 'يمكن للجميع الإضافة';

  @override
  String get notifSettingsTitle => 'إعدادات الإشعارات';

  @override
  String get notifDirectTitle => 'الرسائل المباشرة';

  @override
  String get notifDirectSubtitle => 'إشعارات الرسائل من المحادثات الخاصة';

  @override
  String get notifGroupTitle => 'رسائل المجموعات والسلاسل';

  @override
  String get notifGroupSubtitle => 'دردشات المجموعات وردود السلاسل الفرعية';

  @override
  String get notifMentionsTitle => 'الإشارات والتنبيهات (@)';

  @override
  String get notifMentionsSubtitle => 'عندما يذكرك أحدهم أو يرسل لك تنبيهاً';

  @override
  String get notifReactionsTitle => 'تفاعلات الإيموجي';

  @override
  String get notifReactionsSubtitle => 'عندما يتفاعل أحدهم مع رسالتك';

  @override
  String get notifInvitesTitle => 'دعوات المجموعات وطلبات الانضمام';

  @override
  String get notifInvitesSubtitle => 'دعوات جديدة وطلبات انضمام وموافقات';

  @override
  String get notifRemindersTitle => 'التذكيرات (ذكّرني)';

  @override
  String get notifRemindersSubtitle => 'عند حلول موعد تذكير الرسائل المحددة';

  @override
  String get notifOverrideMuteTitle => 'تنبيه @الإشارات حتى في الغرف المكتومة';

  @override
  String get notifOverrideMuteSubtitle =>
      'استلام تنبيهات الإشارة حتى عند كتم الغرفة';

  @override
  String get hideLockscreenTitle => 'إخفاء محتوى الرسالة في شاشة القفل';

  @override
  String get hideLockscreenSubtitle => 'يظهر في الإشعارات \"إشعار جديد\" فقط';

  @override
  String get notifSoundTitle => 'صوت واهتزاز الإشعارات';

  @override
  String get notifSoundSubtitle => 'عند إيقافه تصل الإشعارات صامتة';

  @override
  String get notifSaveButton => 'حفظ إعدادات الإشعارات';

  @override
  String get notifSaved => 'تم حفظ إعدادات الإشعارات.';

  @override
  String get notifSaveFailed => 'تعذر حفظ إعدادات الإشعارات.';

  @override
  String get biometricLockTitle => 'قفل التطبيق البيومتري';

  @override
  String get biometricLockSubtitle =>
      'يطلب البصمة أو رمز الجهاز عند إعادة فتح التطبيق';

  @override
  String get biometricEnabled => 'تم تفعيل القفل البيومتري للتطبيق.';

  @override
  String get biometricDisabled => 'تم إيقاف القفل البيومتري للتطبيق.';

  @override
  String get biometricFailed =>
      'تم إلغاء التحقق البيومتري أو لا يوجد قفل شاشة على الجهاز.';

  @override
  String get cacheLimitTitle => 'حد الذاكرة المؤقتة المحلية (500 ميجابايت)';

  @override
  String get cacheLimitSubtitle =>
      'التنظيف التلقائي نشط؛ يتم الاحتفاظ بملفات السحابة والمعرض.';

  @override
  String get standardModesTitle => 'الأوضاع القياسية';

  @override
  String get teamJerseyModesTitle => 'أنماط قمصان الفرق';

  @override
  String get aiTeamCardTitle => 'أنشئ سمة فريقك بالذكاء الاصطناعي';

  @override
  String get aiTeamCardSubtitle =>
      'أنشئ سمة مخصصة محمية بتباين WCAG لأي فريق أو نمط.';

  @override
  String get openAiThemeStudio => 'فتح استوديو السمات بالذكاء الاصطناعي';

  @override
  String get themeDeviceOnlyNote =>
      'السمة المختارة تظهر على جهازك فقط في جميع الصفحات.';

  @override
  String get wcagProtected => 'محمي بـ WCAG';

  @override
  String get liveChatPreview => 'معاينة الدردشة الحية';

  @override
  String get previewMsgIncoming => 'هذه السمة الجديدة تبدو رائعة جداً!';

  @override
  String get previewMsgOutgoing => 'أنشأتها بالذكاء الاصطناعي في 5 ثوانٍ.';

  @override
  String get describeTheme => 'صف السمة المطلوبة';

  @override
  String get describeThemeHint =>
      'مثال: قميص ليفربول مخطط، سمة ليلية مريحة للعين';

  @override
  String get aiGenerateAndApply => 'إنشاء وتطبيق السمة بالذكاء الاصطناعي';

  @override
  String get pickPhotoBackground => 'اختيار خلفية صورة من المعرض';

  @override
  String get aiThemeApplied =>
      'تم تطبيق سمة الذكاء الاصطناعي مع التحقق من WCAG.';

  @override
  String get archivedChatsTitle => 'المحادثات المؤرشفة';

  @override
  String get starredMessagesTitle => 'الرسائل المميزة بنجمة';

  @override
  String get noArchivedChats => 'لا توجد محادثات مؤرشفة';

  @override
  String get noStarredMessages => 'لا توجد رسائل مميزة بنجمة';

  @override
  String incomingInvitesTab(int count) {
    return 'الدعوات ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'طلبات الغرف ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'لا توجد دعوات مجموعات معلقة';

  @override
  String get noPendingInvitesDesc =>
      'عندما يدعوك أحدهم إلى مجموعة، ستظهر هنا لموافقتك.';

  @override
  String get noPendingRequestsTitle => 'لا توجد طلبات انضمام معلقة';

  @override
  String get noPendingRequestsDesc =>
      'تظهر هنا طلبات الانضمام للغرف التي تديرها.';

  @override
  String get accept => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String get approve => 'موافقة';

  @override
  String get newChatTitle => 'محادثة جديدة';

  @override
  String get tabSearchPeople => 'بحث';

  @override
  String get tabCreateRoom => 'إنشاء';

  @override
  String get tabJoinCode => 'رمز';

  @override
  String get tabDiscover => 'استكشاف';

  @override
  String get searchPeopleHint => 'ابحث بـ @اسم_المستخدم أو الاسم أو الهاتف...';

  @override
  String get fileVaultTitle => 'خزنة الملفات';

  @override
  String get tabDocs => 'مستندات';

  @override
  String get tabMedia => 'وسائط';

  @override
  String get tabLinks => 'روابط';

  @override
  String get threadTitle => 'سلسلة فرعية';

  @override
  String get threadReplyHint => 'اكتب رداً في السلسلة...';

  @override
  String get tapToStartChat => 'اضغط لبدء المحادثة';

  @override
  String daysStreak(int count) {
    return '$count يوم';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'المستوى $level • سلسلة $days يوم';
  }

  @override
  String get editMessage => 'تعديل الرسالة';

  @override
  String get roomNameHint => 'اسم الغرفة (مثال: فريق المشروع)';

  @override
  String get roomDescHint => 'وصف قصير (اختياري)';

  @override
  String get createRoomButton => 'إنشاء غرفة دردشة';

  @override
  String get inviteCodeHint => 'مثال: A7K9-M2P4';

  @override
  String get joinRoomButton => 'انضمام للغرفة';

  @override
  String get discoverRoomsHint => 'ابحث عن غرف عامة...';

  @override
  String get bioHint => 'نبذة عنك';

  @override
  String get phoneHint => 'الهاتف (+905XXXXXXXXX)';

  @override
  String get sendResetLink => 'إرسال رابط إعادة التعيين';

  @override
  String get offOption => 'مغلق';

  @override
  String get codeCopied => 'تم نسخ الكود.';

  @override
  String get sendPoll => 'إرسال الاستطلاع';

  @override
  String get sendEvent => 'إرسال الفعالية';
}
