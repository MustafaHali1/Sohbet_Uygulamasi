// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class UygulamaMetinleriAr extends UygulamaMetinleri {
  UygulamaMetinleriAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Direct';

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
  String get savedMessages => 'رسالة لنفسي';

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

  @override
  String get appTagline => 'تواصل مباشر، بلا تعقيد.';

  @override
  String get verifyingSession => 'جارٍ التحقق من الجلسة الآمنة...';

  @override
  String get membersOnlyNote => 'للأعضاء المسجلين فقط';

  @override
  String get authSubtitle => 'وصول آمن لغرف الدردشة وخزنة الملفات';

  @override
  String get phoneOptionalHint => 'الهاتف (اختياري)';

  @override
  String get resetLinkSent =>
      'تم إرسال رابط إعادة التعيين إلى بريدك الإلكتروني.';

  @override
  String get biometricActiveNote => 'الحماية البيومترية للجلسة نشطة';

  @override
  String get photoBgApplied => 'تم تعيين الصورة المختارة كخلفية للتطبيق.';

  @override
  String get avatarUpdated => 'تم تحديث الصورة الشخصية.';

  @override
  String get avatarRemoved => 'تمت إزالة الصورة الشخصية.';

  @override
  String get pickFromGallery => 'اختيار صورة من المعرض';

  @override
  String get removeAvatar => 'إزالة الصورة الشخصية';

  @override
  String get openRoom => 'فتح الغرفة';

  @override
  String inviteAcceptedMsg(String room) {
    return 'انضممت إلى \"$room\"!';
  }

  @override
  String get inviteRejectedMsg => 'تم رفض دعوة المجموعة.';

  @override
  String requestApprovedMsg(String user, String room) {
    return 'تم قبول $user في \"$room\".';
  }

  @override
  String get requestRejectedMsg => 'تم رفض الطلب.';

  @override
  String invitedYouMsg(String name, String username) {
    return 'دعاك $name (@$username)';
  }

  @override
  String get publicRoomTitle => 'غرفة عامة';

  @override
  String get publicRoomSubtitle => 'تظهر في تبويب الاستكشاف ونتائج البحث';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get approvalRequiredTitle => 'يتطلب موافقة للانضمام';

  @override
  String get approvalRequiredSubtitle => 'ينتظر الأعضاء الجدد موافقة المشرف';

  @override
  String get joinWithCodeTitle => 'الانضمام برمز الدعوة';

  @override
  String get noPublicRoomsTitle => 'لا توجد غرف عامة في هذه الفئة';

  @override
  String get noPublicRoomsSubtitle =>
      'يمكنك إنشاء أول مجتمع عام من تبويب الإنشاء.';

  @override
  String get openBtn => 'فتح';

  @override
  String get pendingBtn => 'قيد الانتظار';

  @override
  String get sendRequestBtn => 'طلب';

  @override
  String get joinBtn => 'انضمام';

  @override
  String joinRequestSentMsg(String room) {
    return 'تم إرسال طلب الانضمام إلى \"$room\". سيتم إضافتك عند الموافقة.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members عضو • المستوى $level';
  }

  @override
  String get approvedBadge => 'بموافقة';

  @override
  String get starredEmptySubtitle =>
      'اضغط مطولاً على أي رسالة واختر نجمة لعرضها هنا.';

  @override
  String get firstReplyPrompt => 'كن أول من يرد على هذا الموضوع';

  @override
  String get threadEmptySubtitle => 'سلسلة فرعية مركزة';

  @override
  String get threadInputHint => 'اكتب رداً هنا...';

  @override
  String get onlyStarredTooltip => 'المميزة بنجمة فقط';

  @override
  String get undoTooltip => 'تراجع';

  @override
  String get drawOnPhotoTooltip => 'الرسم على صورة';

  @override
  String get changeBgTooltip => 'تغيير لون الخلفية';

  @override
  String get cancelRecordTooltip => 'إلغاء التسجيل';

  @override
  String get statusAvailable => 'متاح';

  @override
  String get statusWorking => 'يعمل';

  @override
  String get statusBreak => 'في استراحة';

  @override
  String get statusBusy => 'مشغول';

  @override
  String get noOtherOnlineMembers =>
      'لا يوجد أعضاء آخرون متصلون في الغرفة حالياً';

  @override
  String get nudgeAction => 'تنبيه';

  @override
  String get effectStandard => 'قياسي';

  @override
  String get effectConfetti => 'قصاصات';

  @override
  String get effectGift => 'هدية';

  @override
  String get effectWhisper => 'همس';

  @override
  String get effectEmphasis => 'تأكيد';

  @override
  String get spoilerLabel => 'حرق (Spoiler)';

  @override
  String get silentLabel => 'صامت';

  @override
  String get scheduleLabel => 'جدولة';

  @override
  String get pinnedBadge => 'مثبتة';

  @override
  String get editedLabel => 'تم التعديل';

  @override
  String get deletedMessageText => 'تم حذف هذه الرسالة';

  @override
  String threadRepliesLink(int count) {
    return '$count ردود • عرض السلسلة';
  }

  @override
  String get pickAnyEmojiTitle => 'اختر أي إيموجي من لوحة المفاتيح';

  @override
  String get pickAnyEmojiHint => 'اضغط على أي إيموجي في لوحة مفاتيحك...';

  @override
  String get fileLinkNotFound => 'تعذر العثور على رابط الملف.';

  @override
  String downloadingPercent(int percent) {
    return 'جارٍ التنزيل... $percent%';
  }

  @override
  String get tapToOpenFile => 'اضغط للفتح';

  @override
  String get drawingFailed => 'تعذر تحميل الرسم';

  @override
  String get drawingShared => 'تمت مشاركة الرسم';

  @override
  String get startChatPrompt => 'أرسل أول رسالة لبدء المحادثة';

  @override
  String get announcementOnlyBanner =>
      'وضع الإعلانات مفعل • يكتب المؤسس والمشرفون فقط';

  @override
  String get pinnedMessageTitle => 'رسالة مثبتة';

  @override
  String get pinnedContentFallback => 'محتوى مثبت';

  @override
  String get replyingFallback => 'جارٍ الرد على رسالة';

  @override
  String get viewVotes => 'عرض الأصوات';

  @override
  String votesCount(int count) {
    return '$count صوت';
  }

  @override
  String get rsvpGoing => 'سأحضر';

  @override
  String get rsvpMaybe => 'ربما';

  @override
  String get rsvpNotGoing => 'لن أحضر';

  @override
  String get viewAttendees => 'عرض الحضور';

  @override
  String get editGroupInfoTitle => 'تعديل معلومات المجموعة';

  @override
  String get groupNameLabel => 'اسم المجموعة';

  @override
  String get groupDescLabel => 'وصف المجموعة';

  @override
  String get addBtn => 'إضافة';

  @override
  String get memberTagHint => 'مثال: مصمم، مطور، قائد';

  @override
  String get disappearing7Days => '7 أيام';

  @override
  String get disappearing30Days => '30 يوماً';

  @override
  String get muteOpen => 'مفعل';

  @override
  String get muteAlways => 'مكتوم دائماً';

  @override
  String get transferAndLeave => 'نقل الملكية والمغادرة';

  @override
  String get leaveBtn => 'مغادرة';

  @override
  String get roleOwner => 'المؤسس';

  @override
  String get roleAdmin => 'مشرف';

  @override
  String get roleMember => 'عضو';

  @override
  String get vaultEmptyMessage => 'لا توجد ملفات مشاركة في هذه الخزنة بعد';

  @override
  String get mainMessageLabel => 'الرسالة الرئيسية';

  @override
  String mainMessageByAuthor(String author) {
    return 'الرسالة الرئيسية • $author';
  }

  @override
  String get themeLightName => 'فاتح';

  @override
  String get themeDarkName => 'داكن';

  @override
  String get themeAmoledName => 'أسود AMOLED';

  @override
  String get aiPromptSample1 => 'قميص برشلونة المربعات';

  @override
  String get aiPromptSample2 => 'صورة غابة صنوبر مضيئة ليلاً';

  @override
  String get aiPromptSample3 => 'ليلة ميسي في الملعب';

  @override
  String get aiPromptSample4 => 'نيون سايبربانك بخطوط مائلة';

  @override
  String get catAll => 'الكل';

  @override
  String get catGeneral => 'عام';

  @override
  String get catSoftware => 'برمجيات';

  @override
  String get catGaming => 'ألعاب';

  @override
  String get catSports => 'رياضة';

  @override
  String get catEducation => 'تعليم';

  @override
  String get catMusic => 'موسيقى';

  @override
  String get catChat => 'دردشة';

  @override
  String get sendOptionsTitle => 'خيارات الإرسال المخصصة';

  @override
  String get messageEffectLabel => 'تأثير الرسالة';

  @override
  String get spoilerHideTitle => 'إخفاء الحرق (سبويلر)';

  @override
  String get spoilerHideSubtitle => 'يظهر النص ضبابياً حتى يتم النقر عليه';

  @override
  String get silentSendTitle => 'إرسال صامت';

  @override
  String get silentSendSubtitle => 'يصل للمستلم دون تشغيل صوت الإشعار';

  @override
  String get addScheduledSend => 'إضافة إرسال مجدول';

  @override
  String scheduledFor(String date) {
    return 'مجدول: $date';
  }

  @override
  String get sendWithThisSetting => 'إرسال بهذا الإعداد';

  @override
  String get scheduleAndSend => 'جدولة وإرسال';

  @override
  String get selectLiveStatusTitle => 'اختر حالة الغرفة المباشرة';

  @override
  String nudgeWithStatus(String status) {
    return 'تنبيه • $status';
  }

  @override
  String get memberTypingActivity => 'أحد الأعضاء يكتب...';

  @override
  String get memberRecordingVoiceActivity => 'أحد الأعضاء يسجل رسالة صوتية...';

  @override
  String get memberRecordingVideoActivity => 'أحد الأعضاء يسجل ملاحظة فيديو...';

  @override
  String get memberUploadingFileActivity => 'أحد الأعضاء يرفع ملفاً...';

  @override
  String get filesTabLabel => 'الملفات';

  @override
  String get messageActionLabel => 'رسالة';

  @override
  String get aboutLabel => 'حول';

  @override
  String get personFallback => 'جهة اتصال';

  @override
  String get chatRoomFallback => 'غرفة الدردشة';

  @override
  String streakDaysBadge(int count) {
    return 'سلسلة $count يوم';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'المستوى $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'ظهور الوسائط';

  @override
  String get mediaVisibilityDmSubtitle =>
      'عند التفعيل، تُحفظ وسائط هذه الدردشة في معرض الهاتف';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'عند التفعيل، تُحفظ وسائط هذه الغرفة في معرض الهاتف';

  @override
  String get archiveChatAction => 'أرشفة الدردشة';

  @override
  String blockPersonAction(String name) {
    return 'حظر $name';
  }

  @override
  String personBlockedMsg(String name) {
    return 'تم حظر $name.';
  }

  @override
  String get blockUserAction => 'حظر المستخدم';

  @override
  String get cancelBtn => 'إلغاء';

  @override
  String get groupInfoUpdatedMsg => 'تم تحديث معلومات المجموعة.';

  @override
  String get pickGroupPhotoFromGallery => 'اختر صورة المجموعة من المعرض';

  @override
  String get removeGroupPhoto => 'إزالة صورة المجموعة';

  @override
  String get groupPhotoUpdatedMsg => 'تم تحديث صورة المجموعة.';

  @override
  String get groupPhotoRemovedMsg => 'تمت إزالة صورة المجموعة.';

  @override
  String get addMemberToRoomTitle => 'إضافة عضو إلى الغرفة';

  @override
  String get searchMinCharsHint => 'اكتب حرفين على الأقل للبحث';

  @override
  String groupInviteSentMsg(String name) {
    return 'تم إرسال دعوة المجموعة إلى $name.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name عضو بالفعل في هذه الغرفة.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — وسم العضو';
  }

  @override
  String get transferAndLeaveGroupTitle => 'نقل الملكية والمغادرة';

  @override
  String get leaveGroupTitle => 'مغادرة المجموعة';

  @override
  String get leaveLastMemberWarning =>
      'أنت آخر عضو. عند المغادرة سيتم حذف هذه المجموعة ورسائلها تلقائياً.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'اختر مالكاً جديداً قبل مغادرة المجموعة:';

  @override
  String get confirmLeaveGroup => 'هل أنت متأكد أنك تريد مغادرة هذه المجموعة؟';

  @override
  String get leaveSilentlyLabel => 'مغادرة بصمت (دون إرسال رسالة نظام)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'تم نسخ رمز الدعوة: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'طلبات الانضمام المعلقة ($count)';
  }

  @override
  String get addMemberBtn => 'إضافة عضو';

  @override
  String memberRemovedMsg(String name) {
    return 'تمت إزالة $name من الغرفة.';
  }

  @override
  String get editPersonTagAction => 'تعديل وسم العضو';

  @override
  String get removeAdminAction => 'إزالة من الإدارة';

  @override
  String get makeAdminAction => 'ترقية إلى مشرف';

  @override
  String get removeFromRoomAction => 'إخراج من الغرفة';

  @override
  String get publicRoomToggleTitle => 'غرفة عامة';

  @override
  String get publicRoomToggleSubtitle =>
      'تظهر في الاستكشاف؛ عند الإغلاق يكون الدخول برمز الدعوة فقط';

  @override
  String get joinApprovalToggleTitle => 'موافقة الانضمام (الدخول بطلب)';

  @override
  String get joinApprovalToggleSubtitle =>
      'يُقبل من يدخل رمز الدعوة بعد موافقة المشرف';

  @override
  String get threadsToggleTitle => 'السلاسل الفرعية';

  @override
  String get threadsToggleSubtitle =>
      'عند التفعيل يمكن للأعضاء بدء سلاسل فرعية تحت الرسائل';

  @override
  String get announcementModeSubtitle =>
      'يمكن للمالك والمشرفين فقط إرسال الرسائل';

  @override
  String get disappearingMessagesTitle => 'الرسائل ذاتية الاختفاء';

  @override
  String get disappearingMessagesSubtitle =>
      'تُحذف الرسائل الجديدة تلقائياً بعد المدة المحددة';

  @override
  String get disappearing24Hours => '24 ساعة';

  @override
  String get roomNotificationsTitle => 'إشعارات الغرفة';

  @override
  String get roomNotificationsSubtitle =>
      'كتم إشعارات هذه الغرفة مؤقتاً أو دائماً';

  @override
  String get mute8Hours => 'كتم 8 ساعات';

  @override
  String get mute1Week => 'كتم أسبوع';

  @override
  String get transferOwnershipAndLeave => 'نقل الملكية ومغادرة المجموعة';

  @override
  String get deleteGroupForEveryone => 'حذف المجموعة للجميع نهائياً';

  @override
  String get deleteGroupConfirmTitle => 'حذف المجموعة نهائياً؟';

  @override
  String get deleteGroupConfirmBody =>
      'سيتم حذف هذه المجموعة وجميع رسائلها نهائياً للجميع.';

  @override
  String get nudgeReceivedMsg => 'أرسل لك أحد أعضاء الغرفة تنبيهاً!';

  @override
  String get messageScheduledMsg => 'تمت جدولة الرسالة للوقت المحدد.';

  @override
  String get reminderSet1HourMsg => 'تم ضبط تذكير بعد ساعة واحدة.';

  @override
  String get messageUnpinnedMsg => 'تم إلغاء تثبيت الرسالة.';

  @override
  String get messageAddedToStarredMsg => 'تمت إضافة الرسالة إلى المميزة بنجمة.';

  @override
  String forwardedPrefix(String text) {
    return 'محول: $text';
  }

  @override
  String get mediaFallbackLabel => 'وسائط';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'تم تحويل الرسالة إلى \"$room\".';
  }

  @override
  String get nudgeSentMsg => 'تم إرسال التنبيه.';

  @override
  String get brushPen => 'قلم';

  @override
  String get brushNeon => 'نيون';

  @override
  String get brushHighlighter => 'تحديد';

  @override
  String get brushEraser => 'ممحاة';

  @override
  String get sendBtn => 'إرسال';

  @override
  String get pausedLabel => 'متوقف مؤقتاً';

  @override
  String get noCameraAvailable => 'لا توجد كاميرا متاحة على هذا الجهاز.';

  @override
  String cameraInitFailed(String error) {
    return 'تعذر تشغيل الكاميرا: $error';
  }

  @override
  String get viewOnceBadge => 'عرض لمرة واحدة';

  @override
  String get screenshotProtectionActive => 'حماية لقطة الشاشة نشطة';

  @override
  String get fullscreenMediaPreview => 'معاينة الوسائط بملء الشاشة';

  @override
  String get pollResultsTitle => 'نتائج الاستطلاع';

  @override
  String get noVotesYet => 'لا توجد أصوات بعد';

  @override
  String get selectOneOrMore => 'اختر خياراً أو أكثر';

  @override
  String get selectSingleOption => 'اختر خياراً واحداً';

  @override
  String get eventResponsesTitle => 'ردود الفعالية';

  @override
  String get createPollTitle => 'إنشاء استطلاع';

  @override
  String get optionsLabel => 'الخيارات';

  @override
  String optionNumberHint(int num) {
    return '+ خيار $num';
  }

  @override
  String get allowMultipleAnswers => 'السماح بإجابات متعددة';

  @override
  String get createEventTitle => 'إنشاء فعالية';

  @override
  String get eventNameHint => 'اسم الفعالية (مثال: قهوة المساء)';

  @override
  String get descriptionOptionalHint => 'الوصف (اختياري)';

  @override
  String get locationOrVenueHint => 'الموقع أو اسم المكان';

  @override
  String get messageActionsSemantic => 'إجراءات الرسالة';

  @override
  String get mediaOrFileMessage => 'رسالة وسائط / ملف';

  @override
  String get mediaOrSpecialMessage => 'وسائط / رسالة خاصة';

  @override
  String operationFailed(String error) {
    return 'فشلت العملية: $error';
  }

  @override
  String get resetPasswordHint =>
      'أدخل بريدك الإلكتروني المسجل وسنرسل رابط إعادة التعيين فوراً.';

  @override
  String get userFallback => 'مستخدم';

  @override
  String memberAddedMsg(String name) {
    return 'تمت إضافة $name إلى الغرفة.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'رمز الدعوة: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return 'تم قبول $name في الغرفة.';
  }

  @override
  String get roomCategoryLabel => 'فئة الغرفة';

  @override
  String get announcementModeTitle => 'وضع الإعلانات';

  @override
  String get drawingLabel => 'رسم';

  @override
  String get voiceMessageLabel => 'رسالة صوتية';

  @override
  String get videoNoteLabel => 'ملاحظة فيديو';

  @override
  String get fileLabel => 'ملف';

  @override
  String get newMessageLabel => 'رسالة جديدة';

  @override
  String get selfChatSubtitle => 'مساحة خاصة لملاحظاتك وملفاتك ووسائطك';

  @override
  String get galleryPhotoVideoTitle => 'المعرض (صور وفيديو)';

  @override
  String get galleryPhotoVideoSubtitle => 'اختر صورة أو فيديو من هاتفك';

  @override
  String get cameraCaptureTitle => 'الكاميرا';

  @override
  String get cameraCaptureSubtitle => 'التقط صورة أو سجل فيديو';

  @override
  String get mediaPreviewTitle => 'إرسال وسائط';

  @override
  String get captionHint => 'أضف تعليقاً أو ملاحظة (اختياري)...';

  @override
  String get viewOnceSubtitle => 'يختفي بعد أن يفتحه المستلم';

  @override
  String get viewOncePhotoLabel => 'عرض لمرة واحدة • صورة';

  @override
  String get viewOnceVideoLabel => 'عرض لمرة واحدة • فيديو';

  @override
  String get viewOnceOpenedLabel => 'تم الفتح';

  @override
  String get photoLabel => 'صورة';

  @override
  String get videoLabel => 'فيديو';

  @override
  String get saveToGalleryTooltip => 'حفظ في المعرض';

  @override
  String get savedToGalleryMsg => 'تم الحفظ في المعرض.';

  @override
  String get aiSourceLabel => 'مصدر الصورة';

  @override
  String get aiSourceAuto => 'تلقائي';

  @override
  String get aiSourceWeb => 'بحث من الإنترنت';

  @override
  String get aiSourceAi => 'توليد بالذكاء الاصطناعي';

  @override
  String get aiBadgeWebFound => 'تم العثور عليها على الإنترنت';

  @override
  String get aiBadgeAiGenerated => 'مولد بالذكاء الاصطناعي';

  @override
  String get confirmLogoutTitle => 'تسجيل الخروج؟';

  @override
  String get confirmLogoutBody =>
      'سيتم إنهاء جلستك ومسح ذاكرة التخزين المؤقت المحلية.';

  @override
  String get confirmDeleteMsgTitle => 'حذف الرسالة؟';

  @override
  String get confirmDeleteMsgBody => 'سيتم حذف هذه الرسالة نهائياً للجميع.';

  @override
  String confirmBlockUserBody(String name) {
    return 'سيتم حظر $name. لن تتلقى رسائل منه.';
  }

  @override
  String get confirmRemoveMemberTitle => 'إخراج العضو؟';

  @override
  String confirmRemoveMemberBody(String name) {
    return 'سيتم إخراج $name من هذه الغرفة.';
  }

  @override
  String get confirmAdminChangeTitle => 'تغيير الصلاحية؟';

  @override
  String confirmMakeAdminBody(String name) {
    return 'سيتم ترقية $name إلى مشرف الغرفة.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return 'ستتم إزالة صلاحية الإدارة من $name.';
  }

  @override
  String get confirmRemovePhotoTitle => 'إزالة الصورة؟';

  @override
  String get confirmRemovePhotoBody => 'ستتم إزالة الصورة الحالية.';

  @override
  String get confirmArchiveTitle => 'أرشفة الدردشة؟';

  @override
  String get confirmArchiveBody =>
      'سيتم إخفاء هذه الدردشة من القائمة ونقلها إلى الأرشيف.';

  @override
  String get confirmAiQuotaTitle => 'استخدام الحصة اليومية؟';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'سيستهلك هذا الإجراء محاولة واحدة من حصتك اليومية (المتبقي: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'انتهت حصتك اليومية • يُعاد الفتح خلال $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'الحصة اليومية المتبقية: $remaining/5';
  }

  @override
  String get confirmBtn => 'تأكيد';

  @override
  String get deleteBtn => 'حذف';

  @override
  String get unarchiveChatAction => 'إلغاء أرشفة الدردشة';

  @override
  String get confirmUnarchiveTitle => 'إلغاء أرشفة الدردشة؟';

  @override
  String get confirmUnarchiveBody =>
      'ستتم إعادة هذه الدردشة إلى قائمة الدردشات الرئيسية.';

  @override
  String get chatUnarchivedMsg => 'تم إلغاء أرشفة الدردشة.';

  @override
  String get unblockUserAction => 'إلغاء حظر المستخدم';

  @override
  String unblockPersonAction(String name) {
    return 'إلغاء حظر $name';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return 'سيتم إلغاء حظر $name. ستتمكنان من المراسلة مجدداً.';
  }

  @override
  String personUnblockedMsg(String name) {
    return 'تم إلغاء حظر $name.';
  }

  @override
  String get blockedUsersTitle => 'المستخدمون المحظورون';

  @override
  String get blockedUsersSubtitle => 'عرض المحظورين أو إلغاء حظرهم';

  @override
  String get noBlockedUsers => 'لا يوجد مستخدمون محظورون.';

  @override
  String get chooseDeleteOptionTitle => 'حذف الرسالة';

  @override
  String get deleteForMeAction => 'الحذف لديّ';

  @override
  String get deleteForEveryoneAction => 'الحذف لدى الجميع';

  @override
  String get confirmDeleteForMeTitle => 'الحذف لديك؟';

  @override
  String get confirmDeleteForMeBody =>
      'سيتم حذف هذه الرسالة لديك فقط. سيستمر الآخرون في رؤيتها.';
}
