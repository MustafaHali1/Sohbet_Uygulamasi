// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class UygulamaMetinleriRu extends UygulamaMetinleri {
  UygulamaMetinleriRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Чат';

  @override
  String get tabChats => 'Чаты';

  @override
  String get tabStarred => 'Избранное';

  @override
  String get tabSettings => 'Настройки';

  @override
  String get cancel => 'Отмена';

  @override
  String get save => 'Сохранить';

  @override
  String get delete => 'Удалить';

  @override
  String get edit => 'Изменить';

  @override
  String get send => 'Отправить';

  @override
  String get close => 'Закрыть';

  @override
  String get ok => 'ОК';

  @override
  String get search => 'Поиск';

  @override
  String get loading => 'Загрузка...';

  @override
  String get authLogin => 'Войти';

  @override
  String get authRegister => 'Регистрация';

  @override
  String get authEmail => 'Эл. почта';

  @override
  String get authPassword => 'Пароль';

  @override
  String get authUsername => 'Имя пользователя';

  @override
  String get authDisplayName => 'Отображаемое имя';

  @override
  String get authForgotPassword => 'Забыли пароль?';

  @override
  String get authResetPasswordTitle => 'Сброс пароля';

  @override
  String get lockTitle => 'Приложение заблокировано';

  @override
  String get lockSubtitle => 'Используйте биометрию для продолжения';

  @override
  String get lockUnlockButton => 'Разблокировать';

  @override
  String get chatsTitle => 'Чаты';

  @override
  String get filterAll => 'Все';

  @override
  String get filterUnread => 'Непрочитанные';

  @override
  String get filterGroups => 'Группы';

  @override
  String get filterPeople => 'Люди';

  @override
  String get savedMessages => 'Сохранённые сообщения';

  @override
  String get archive => 'Архив';

  @override
  String get emptyChatsTitle => 'Пока нет активных чатов';

  @override
  String get emptyChatsSubtitle =>
      'Нажмите + вверху справа, чтобы создать комнату, войти по коду или найти человека.';

  @override
  String get newChatOrRoom => 'Новый чат / комната';

  @override
  String get requestsAndInvites => 'Запросы и приглашения';

  @override
  String get onlineStatus => 'В сети';

  @override
  String get yesterday => 'Вчера';

  @override
  String get today => 'Сегодня';

  @override
  String get messageHint => 'Написать сообщение... (```код``` или *жирный*)';

  @override
  String get reply => 'Ответить';

  @override
  String get thread => 'Ветка';

  @override
  String get remindMe => 'Напомнить через 1 ч';

  @override
  String get star => 'В избранное';

  @override
  String get pin => 'Закрепить';

  @override
  String get unpin => 'Открепить';

  @override
  String get forward => 'Переслать';

  @override
  String get messageInfo => 'Данные сообщения';

  @override
  String readByCount(int count) {
    return 'Прочитали ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'Доставлено ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Ещё не доставлено ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'Пока нет данных о доставке.';

  @override
  String get someoneNudgedYou => 'Участник комнаты подтолкнул вас!';

  @override
  String get nudgeSent => 'Уведомление отправлено.';

  @override
  String get addContentToRoom => 'Добавить в комнату';

  @override
  String get uploadFileTitle => 'Загрузить файл (500 МБ)';

  @override
  String get uploadFileSubtitle => 'PDF, ZIP, APK, код или медиа';

  @override
  String get pollTitle => 'Опрос';

  @override
  String get pollSubtitle =>
      'Опрос в стиле WhatsApp с одним или несколькими ответами';

  @override
  String get eventTitle => 'Событие';

  @override
  String get eventSubtitle => 'Карточка с датой, местом и участием';

  @override
  String get drawingTitle => 'Доска для рисования';

  @override
  String get drawingSubtitle => 'Кисти и неон в стиле Instagram';

  @override
  String get roomInfoTitle => 'О комнате';

  @override
  String membersCount(int count) {
    return 'Участники ($count)';
  }

  @override
  String get mediaVisibility => 'Видимость медиа комнаты';

  @override
  String get leaveRoom => 'Выйти из комнаты';

  @override
  String get deleteRoom => 'Удалить комнату';

  @override
  String get accountAndPrivacy => 'Аккаунт и конфиденциальность';

  @override
  String get accountAndPrivacySubtitle =>
      'Видимость телефона, время захода, синие галочки, зелёная точка';

  @override
  String get appearanceAndThemes => 'Оформление и стили форм';

  @override
  String get appearanceAndThemesSubtitle =>
      'Светлая, Тёмная, AMOLED и 6 командных тем';

  @override
  String get aiThemeStudio => 'AI Студия тем';

  @override
  String get aiThemeStudioSubtitle =>
      'Мгновенно создайте любую тему с помощью ИИ';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notificationsSubtitle =>
      'Сообщения, упоминания, реакции, приглашения и экран блокировки';

  @override
  String get storageAndSecurity => 'Память и безопасность';

  @override
  String get storageAndSecuritySubtitle =>
      'Очистка кэша, приватность экрана и биометрия';

  @override
  String get appLanguage => 'Язык приложения';

  @override
  String get phoneLanguage => 'Язык телефона';

  @override
  String get phoneLanguageDesc => 'Автоматически следует языку устройства';

  @override
  String get languageChanged => 'Язык приложения обновлён.';

  @override
  String get readReceiptsTitle => 'Отчёты о прочтении (синие галочки)';

  @override
  String get onlineDotTitle => 'Статус «В сети» (зелёная точка)';

  @override
  String get onlineDotSubtitle =>
      'Если выключено, никто не увидит зелёную точку, когда вы в сети';

  @override
  String get saveChanges => 'Сохранить изменения';

  @override
  String get settingsSaved => 'Профиль и настройки приватности сохранены.';

  @override
  String get safeLogout => 'Безопасный выход';

  @override
  String get safeLogoutSubtitle =>
      'Локальный кэш и токен уведомлений будут очищены';
}
