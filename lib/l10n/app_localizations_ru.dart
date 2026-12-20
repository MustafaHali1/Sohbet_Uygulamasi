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

  @override
  String get phoneVisibilityTitle => 'Видимость номера телефона';

  @override
  String get phoneVisibilitySubtitle => 'Кто может видеть ваш номер телефона?';

  @override
  String get visibilityEveryone => 'Все';

  @override
  String get visibilitySharedRooms => 'Общие комнаты';

  @override
  String get visibilityNobody => 'Никто';

  @override
  String get groupAddPolicyTitle => 'Кто может добавлять в группы?';

  @override
  String get groupAddPolicySubtitle =>
      'Что происходит, когда кто-то пытается добавить вас в группу?';

  @override
  String get policyApprovalRequired => 'Сначала запросить разрешение';

  @override
  String get policyEveryone => 'Все могут добавлять';

  @override
  String get notifSettingsTitle => 'Настройки уведомлений';

  @override
  String get notifDirectTitle => 'Личные сообщения';

  @override
  String get notifDirectSubtitle => 'Уведомления из личных чатов';

  @override
  String get notifGroupTitle => 'Группы и ветки';

  @override
  String get notifGroupSubtitle => 'Групповые чаты и ответы в ветках';

  @override
  String get notifMentionsTitle => '@Упоминания и подталкивания';

  @override
  String get notifMentionsSubtitle => 'Когда вас упоминают или подталкивают';

  @override
  String get notifReactionsTitle => 'Реакции эмодзи';

  @override
  String get notifReactionsSubtitle => 'Когда на ваше сообщение ставят реакцию';

  @override
  String get notifInvitesTitle => 'Приглашения и запросы';

  @override
  String get notifInvitesSubtitle =>
      'Новые приглашения, запросы на вход и одобрения';

  @override
  String get notifRemindersTitle => 'Напоминания';

  @override
  String get notifRemindersSubtitle =>
      'Когда наступает время отмеченного сообщения';

  @override
  String get notifOverrideMuteTitle =>
      'Уведомлять об @упоминаниях в беззвучных комнатах';

  @override
  String get notifOverrideMuteSubtitle =>
      'Получать @упоминания, даже если комната заглушена';

  @override
  String get hideLockscreenTitle => 'Скрыть текст на экране блокировки';

  @override
  String get hideLockscreenSubtitle =>
      'В уведомлениях отображается только «Новое уведомление»';

  @override
  String get notifSoundTitle => 'Звук и вибрация уведомлений';

  @override
  String get notifSoundSubtitle =>
      'Если выключено, уведомления приходят без звука';

  @override
  String get notifSaveButton => 'Сохранить настройки уведомлений';

  @override
  String get notifSaved => 'Настройки уведомлений сохранены.';

  @override
  String get notifSaveFailed => 'Не удалось сохранить настройки.';

  @override
  String get biometricLockTitle => 'Биометрическая блокировка';

  @override
  String get biometricLockSubtitle =>
      'Запрашивает отпечаток или PIN при повторном открытии приложения';

  @override
  String get biometricEnabled => 'Биометрическая блокировка включена.';

  @override
  String get biometricDisabled => 'Биометрическая блокировка отключена.';

  @override
  String get biometricFailed =>
      'Проверка отменена или на устройстве не задан код блокировки.';

  @override
  String get cacheLimitTitle => 'Лимит локального кэша (500 МБ LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Автоочистка активна; файлы в облаке и галерее сохраняются.';

  @override
  String get standardModesTitle => 'Стандартные темы';

  @override
  String get teamJerseyModesTitle => 'Стили форм команд';

  @override
  String get aiTeamCardTitle => 'Создайте свою команду с ИИ';

  @override
  String get aiTeamCardSubtitle =>
      'Создайте тему с защитой контраста WCAG для любой команды или стиля.';

  @override
  String get openAiThemeStudio => 'Открыть AI Студию тем';

  @override
  String get themeDeviceOnlyNote =>
      'Выбранная тема видна только на вашем устройстве на всех экранах.';

  @override
  String get wcagProtected => 'Защита WCAG';

  @override
  String get liveChatPreview => 'Предпросмотр чата';

  @override
  String get previewMsgIncoming => 'Эта новая тема выглядит очень стильно!';

  @override
  String get previewMsgOutgoing => 'Создано с помощью ИИ за 5 секунд.';

  @override
  String get describeTheme => 'Опишите вашу тему';

  @override
  String get describeThemeHint =>
      'Напр.: полосатая тема Ливерпуля, мягкая ночная тема';

  @override
  String get aiGenerateAndApply => 'Создать и применить AI-тему';

  @override
  String get pickPhotoBackground => 'Выбрать фото из галереи';

  @override
  String get aiThemeApplied => 'AI-тема применена с проверкой WCAG.';

  @override
  String get archivedChatsTitle => 'Архивные чаты';

  @override
  String get starredMessagesTitle => 'Избранные сообщения';

  @override
  String get noArchivedChats => 'Нет архивных чатов';

  @override
  String get noStarredMessages => 'Нет избранных сообщений';

  @override
  String incomingInvitesTab(int count) {
    return 'Приглашения ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Запросы ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'Нет новых приглашений';

  @override
  String get noPendingInvitesDesc =>
      'Когда вас пригласят в группу, приглашение появится здесь.';

  @override
  String get noPendingRequestsTitle => 'Нет запросов на вход';

  @override
  String get noPendingRequestsDesc =>
      'Запросы на вступление в ваши комнаты отображаются здесь.';

  @override
  String get accept => 'Принять';

  @override
  String get reject => 'Отклонить';

  @override
  String get approve => 'Одобрить';

  @override
  String get newChatTitle => 'Новый чат';

  @override
  String get tabSearchPeople => 'Люди';

  @override
  String get tabCreateRoom => 'Создать';

  @override
  String get tabJoinCode => 'Код';

  @override
  String get tabDiscover => 'Обзор';

  @override
  String get searchPeopleHint => 'Поиск @имени, имени или телефона...';

  @override
  String get fileVaultTitle => 'Хранилище файлов';

  @override
  String get tabDocs => 'Документы';

  @override
  String get tabMedia => 'Медиа';

  @override
  String get tabLinks => 'Ссылки';

  @override
  String get threadTitle => 'Ветка';

  @override
  String get threadReplyHint => 'Ответить в ветку...';

  @override
  String get tapToStartChat => 'Нажмите, чтобы начать чат';

  @override
  String daysStreak(int count) {
    return '$count дн.';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Уровень $level • серия $days дн.';
  }

  @override
  String get editMessage => 'Редактировать сообщение';

  @override
  String get roomNameHint => 'Название комнаты (напр. Команда)';

  @override
  String get roomDescHint => 'Краткое описание (необязательно)';

  @override
  String get createRoomButton => 'Создать чат-комнату';

  @override
  String get inviteCodeHint => 'Напр.: A7K9-M2P4';

  @override
  String get joinRoomButton => 'Войти в комнату';

  @override
  String get discoverRoomsHint => 'Поиск открытых комнат...';

  @override
  String get bioHint => 'О себе / Био';

  @override
  String get phoneHint => 'Телефон (+7XXXXXXXXXX)';

  @override
  String get sendResetLink => 'Отправить ссылку';

  @override
  String get offOption => 'Выкл.';

  @override
  String get codeCopied => 'Код скопирован.';

  @override
  String get sendPoll => 'Отправить опрос';

  @override
  String get sendEvent => 'Отправить событие';

  @override
  String get appTagline => 'Безопасный чат и хранилище файлов';

  @override
  String get verifyingSession => 'Проверка безопасной сессии...';

  @override
  String get membersOnlyNote => 'Только для зарегистрированных участников';

  @override
  String get authSubtitle => 'Безопасный доступ к комнатам и файлам';

  @override
  String get phoneOptionalHint => 'Телефон (необязательно)';

  @override
  String get resetLinkSent => 'Ссылка для сброса отправлена на вашу почту.';

  @override
  String get biometricActiveNote => 'Биометрическая защита сессии активна';

  @override
  String get photoBgApplied => 'Выбранное фото установлено фоном приложения.';

  @override
  String get avatarUpdated => 'Фото профиля обновлено.';

  @override
  String get avatarRemoved => 'Фото профиля удалено.';

  @override
  String get pickFromGallery => 'Выбрать фото из галереи';

  @override
  String get removeAvatar => 'Удалить фото профиля';

  @override
  String get openRoom => 'Открыть комнату';

  @override
  String inviteAcceptedMsg(String room) {
    return 'Вы присоединились к «$room»!';
  }

  @override
  String get inviteRejectedMsg => 'Приглашение отклонено.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user принят(а) в «$room».';
  }

  @override
  String get requestRejectedMsg => 'Запрос отклонён.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) пригласил(а) вас';
  }

  @override
  String get publicRoomTitle => 'Открытая комната';

  @override
  String get publicRoomSubtitle => 'Отображается в поиске и разделе Обзор';

  @override
  String get categoryLabel => 'Категория';

  @override
  String get approvalRequiredTitle => 'Требуется одобрение';

  @override
  String get approvalRequiredSubtitle =>
      'Новые участники ждут подтверждения админа';

  @override
  String get joinWithCodeTitle => 'Войти по коду приглашения';

  @override
  String get noPublicRoomsTitle => 'В этой категории нет открытых комнат';

  @override
  String get noPublicRoomsSubtitle =>
      'Создайте первое открытое сообщество во вкладке Создать.';

  @override
  String get openBtn => 'Открыть';

  @override
  String get pendingBtn => 'Ожидание';

  @override
  String get sendRequestBtn => 'Запросить';

  @override
  String get joinBtn => 'Войти';

  @override
  String joinRequestSentMsg(String room) {
    return 'Запрос в «$room» отправлен. Вас добавят после одобрения.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members участн. • Уровень $level';
  }

  @override
  String get approvedBadge => 'С проверкой';

  @override
  String get starredEmptySubtitle =>
      'Нажмите и удерживайте сообщение, чтобы добавить его в избранное.';

  @override
  String get firstReplyPrompt => 'Напишите первый ответ в эту ветку';

  @override
  String get threadEmptySubtitle => 'Ветка обсуждения';

  @override
  String get threadInputHint => 'Написать ответ...';

  @override
  String get onlyStarredTooltip => 'Только избранное';

  @override
  String get undoTooltip => 'Отменить';

  @override
  String get drawOnPhotoTooltip => 'Рисовать на фото';

  @override
  String get changeBgTooltip => 'Сменить цвет фона';

  @override
  String get cancelRecordTooltip => 'Отменить запись';

  @override
  String get statusAvailable => 'Доступен';

  @override
  String get statusWorking => 'Работаю';

  @override
  String get statusBreak => 'Перерыв';

  @override
  String get statusBusy => 'Занят';

  @override
  String get noOtherOnlineMembers => 'В комнате сейчас нет других участников';

  @override
  String get nudgeAction => 'Толкнуть';

  @override
  String get effectStandard => 'Обычный';

  @override
  String get effectConfetti => 'Конфетти';

  @override
  String get effectGift => 'Подарок';

  @override
  String get effectWhisper => 'Шёпот';

  @override
  String get effectEmphasis => 'Акцент';

  @override
  String get spoilerLabel => 'Спойлер';

  @override
  String get silentLabel => 'Без звука';

  @override
  String get scheduleLabel => 'Отложить';

  @override
  String get pinnedBadge => 'Закреплено';

  @override
  String get editedLabel => 'изменено';

  @override
  String get deletedMessageText => 'Сообщение удалено';

  @override
  String threadRepliesLink(int count) {
    return '$count отв. • Открыть ветку';
  }

  @override
  String get pickAnyEmojiTitle => 'Выберите любой эмодзи';

  @override
  String get pickAnyEmojiHint => 'Нажмите на любой эмодзи на клавиатуре...';

  @override
  String get fileLinkNotFound => 'Ссылка на файл не найдена.';

  @override
  String downloadingPercent(int percent) {
    return 'Загрузка... $percent%';
  }

  @override
  String get tapToOpenFile => 'Нажмите, чтобы открыть';

  @override
  String get drawingFailed => 'Не удалось загрузить рисунок';

  @override
  String get drawingShared => 'Рисунок отправлен';

  @override
  String get startChatPrompt => 'Отправьте первое сообщение';

  @override
  String get announcementOnlyBanner => 'Режим объявлений • Пишут только админы';

  @override
  String get pinnedMessageTitle => 'Закреплённое сообщение';

  @override
  String get pinnedContentFallback => 'Закреплённый контент';

  @override
  String get replyingFallback => 'Ответ на сообщение';

  @override
  String get viewVotes => 'Посмотреть голоса';

  @override
  String votesCount(int count) {
    return '$count гол.';
  }

  @override
  String get rsvpGoing => 'Пойду';

  @override
  String get rsvpMaybe => 'Возможно';

  @override
  String get rsvpNotGoing => 'Не пойду';

  @override
  String get viewAttendees => 'Участники';

  @override
  String get editGroupInfoTitle => 'Изменить данные группы';

  @override
  String get groupNameLabel => 'Название группы';

  @override
  String get groupDescLabel => 'Описание группы';

  @override
  String get addBtn => 'Добавить';

  @override
  String get memberTagHint => 'Напр.: Backend, Дизайнер, Капитан';

  @override
  String get disappearing7Days => '7 дней';

  @override
  String get disappearing30Days => '30 дней';

  @override
  String get muteOpen => 'Вкл.';

  @override
  String get muteAlways => 'Всегда без звука';

  @override
  String get transferAndLeave => 'Передать и выйти';

  @override
  String get leaveBtn => 'Выйти';

  @override
  String get roleOwner => 'Создатель';

  @override
  String get roleAdmin => 'Админ';

  @override
  String get roleMember => 'Участник';
}
