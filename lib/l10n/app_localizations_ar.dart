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
}
