// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class UygulamaMetinleriRu extends UygulamaMetinleri {
  UygulamaMetinleriRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Direct';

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
  String get savedMessages => 'Заметки себе';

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
  String get requestRejectedMsg => 'Заявка отклонена.';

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

  @override
  String get vaultEmptyMessage => 'В этом хранилище пока нет общих файлов';

  @override
  String get mainMessageLabel => 'Основное сообщение';

  @override
  String mainMessageByAuthor(String author) {
    return 'Основное сообщение • $author';
  }

  @override
  String get themeLightName => 'Светлая';

  @override
  String get themeDarkName => 'Тёмная';

  @override
  String get themeAmoledName => 'AMOLED Чёрный';

  @override
  String get aiPromptSample1 => 'Клетчатая форма Барселоны';

  @override
  String get aiPromptSample2 => 'Фото ночного соснового леса с подсветкой';

  @override
  String get aiPromptSample3 => 'Месси на стадионе ночью';

  @override
  String get aiPromptSample4 => 'Диагональный полосатый киберпанк-неон';

  @override
  String get catAll => 'Все';

  @override
  String get catGeneral => 'Общее';

  @override
  String get catSoftware => 'Разработка';

  @override
  String get catGaming => 'Игры';

  @override
  String get catSports => 'Спорт';

  @override
  String get catEducation => 'Образование';

  @override
  String get catMusic => 'Музыка';

  @override
  String get catChat => 'Чат';

  @override
  String get sendOptionsTitle => 'Специальные параметры отправки';

  @override
  String get messageEffectLabel => 'Эффект сообщения';

  @override
  String get spoilerHideTitle => 'Скрыть спойлер';

  @override
  String get spoilerHideSubtitle => 'Текст размыт, пока на него не нажмут';

  @override
  String get silentSendTitle => 'Отправить без звука';

  @override
  String get silentSendSubtitle => 'Доставляется без звука уведомления';

  @override
  String get addScheduledSend => 'Запланировать отправку';

  @override
  String scheduledFor(String date) {
    return 'Запланировано: $date';
  }

  @override
  String get sendWithThisSetting => 'Отправить с этим параметром';

  @override
  String get scheduleAndSend => 'Запланировать и отправить';

  @override
  String get selectLiveStatusTitle => 'Выберите статус в комнате';

  @override
  String nudgeWithStatus(String status) {
    return 'Подтолкнуть • $status';
  }

  @override
  String get memberTypingActivity => 'Участник печатает...';

  @override
  String get memberRecordingVoiceActivity => 'Участник записывает голос...';

  @override
  String get memberRecordingVideoActivity =>
      'Участник записывает видеосообщение...';

  @override
  String get memberUploadingFileActivity => 'Участник загружает файл...';

  @override
  String get filesTabLabel => 'Файлы';

  @override
  String get messageActionLabel => 'Сообщение';

  @override
  String get aboutLabel => 'О пользователе';

  @override
  String get personFallback => 'Контакт';

  @override
  String get chatRoomFallback => 'Чат-комната';

  @override
  String streakDaysBadge(int count) {
    return 'Серия $count дн.';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Уровень $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Видимость медиа';

  @override
  String get mediaVisibilityDmSubtitle =>
      'Когда включено, медиа из этого чата сохраняются в галерею';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'Когда включено, медиа из этой комнаты сохраняются в галерею';

  @override
  String get archiveChatAction => 'Архивировать чат';

  @override
  String blockPersonAction(String name) {
    return 'Заблокировать $name';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name заблокирован(а).';
  }

  @override
  String get blockUserAction => 'Заблокировать пользователя';

  @override
  String get cancelBtn => 'Отмена';

  @override
  String get groupInfoUpdatedMsg => 'Информация о группе обновлена.';

  @override
  String get pickGroupPhotoFromGallery => 'Выбрать фото группы из галереи';

  @override
  String get removeGroupPhoto => 'Удалить фото группы';

  @override
  String get groupPhotoUpdatedMsg => 'Фото группы обновлено.';

  @override
  String get groupPhotoRemovedMsg => 'Фото группы удалено.';

  @override
  String get addMemberToRoomTitle => 'Добавить участника в комнату';

  @override
  String get searchMinCharsHint => 'Введите минимум 2 символа для поиска';

  @override
  String groupInviteSentMsg(String name) {
    return 'Приглашение отправлено $name.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name уже состоит в этой комнате.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Тег участника';
  }

  @override
  String get transferAndLeaveGroupTitle => 'Передать права и выйти';

  @override
  String get leaveGroupTitle => 'Покинуть группу';

  @override
  String get leaveLastMemberWarning =>
      'Вы последний участник. При выходе группа и сообщения будут удалены.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Выберите нового владельца перед выходом:';

  @override
  String get confirmLeaveGroup => 'Вы уверены, что хотите покинуть эту группу?';

  @override
  String get leaveSilentlyLabel => 'Выйти тихо (без системного сообщения)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Код приглашения скопирован: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Ожидающие заявки ($count)';
  }

  @override
  String get addMemberBtn => 'Добавить';

  @override
  String memberRemovedMsg(String name) {
    return '$name удалён(а) из комнаты.';
  }

  @override
  String get editPersonTagAction => 'Изменить тег участника';

  @override
  String get removeAdminAction => 'Снять администратора';

  @override
  String get makeAdminAction => 'Назначить администратором';

  @override
  String get removeFromRoomAction => 'Удалить из комнаты';

  @override
  String get publicRoomToggleTitle => 'Публичная комната';

  @override
  String get publicRoomToggleSubtitle =>
      'Видна в поиске; если выкл., вход только по коду';

  @override
  String get joinApprovalToggleTitle => 'Одобрение входа';

  @override
  String get joinApprovalToggleSubtitle =>
      'Входящие по коду ждут одобрения администратора';

  @override
  String get threadsToggleTitle => 'Ветки обсуждений';

  @override
  String get threadsToggleSubtitle =>
      'Когда включено, участники могут создавать ветки';

  @override
  String get announcementModeSubtitle =>
      'Только владелец и админы могут отправлять сообщения';

  @override
  String get disappearingMessagesTitle => 'Исчезающие сообщения';

  @override
  String get disappearingMessagesSubtitle =>
      'Новые сообщения удаляются через выбранное время';

  @override
  String get disappearing24Hours => '24 часа';

  @override
  String get roomNotificationsTitle => 'Уведомления комнаты';

  @override
  String get roomNotificationsSubtitle =>
      'Отключить звук уведомлений комнаты временно или навсегда';

  @override
  String get mute8Hours => 'Без звука 8 ч';

  @override
  String get mute1Week => 'Без звука 1 нед';

  @override
  String get transferOwnershipAndLeave => 'Передать права и покинуть группу';

  @override
  String get deleteGroupForEveryone => 'Удалить группу для всех';

  @override
  String get deleteGroupConfirmTitle => 'Удалить группу навсегда?';

  @override
  String get deleteGroupConfirmBody =>
      'Эта группа и все сообщения будут удалены навсегда.';

  @override
  String get nudgeReceivedMsg => 'Участник комнаты подтолкнул вас!';

  @override
  String get messageScheduledMsg =>
      'Сообщение запланировано на выбранное время.';

  @override
  String get reminderSet1HourMsg => 'Напоминание установлено через 1 час.';

  @override
  String get messageUnpinnedMsg => 'Сообщение откреплено.';

  @override
  String get messageAddedToStarredMsg => 'Сообщение добавлено в Избранное.';

  @override
  String forwardedPrefix(String text) {
    return 'Переслано: $text';
  }

  @override
  String get mediaFallbackLabel => 'Медиа';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Сообщение переслано в «$room».';
  }

  @override
  String get nudgeSentMsg => 'Подталкивание отправлено.';

  @override
  String get brushPen => 'Перо';

  @override
  String get brushNeon => 'Неон';

  @override
  String get brushHighlighter => 'Маркер';

  @override
  String get brushEraser => 'Ластик';

  @override
  String get sendBtn => 'Отправить';

  @override
  String get pausedLabel => 'Пауза';

  @override
  String get noCameraAvailable => 'На устройстве нет доступной камеры.';

  @override
  String cameraInitFailed(String error) {
    return 'Не удалось запустить камеру: $error';
  }

  @override
  String get viewOnceBadge => 'Однократный просмотр';

  @override
  String get screenshotProtectionActive => 'Защита от скриншотов активна';

  @override
  String get fullscreenMediaPreview => 'Полноэкранный предпросмотр';

  @override
  String get pollResultsTitle => 'Результаты опроса';

  @override
  String get noVotesYet => 'Пока нет голосов';

  @override
  String get selectOneOrMore => 'Выберите один или несколько';

  @override
  String get selectSingleOption => 'Выберите один вариант';

  @override
  String get eventResponsesTitle => 'Ответы на событие';

  @override
  String get createPollTitle => 'Создать опрос';

  @override
  String get optionsLabel => 'Варианты';

  @override
  String optionNumberHint(int num) {
    return '+ Вариант $num';
  }

  @override
  String get allowMultipleAnswers => 'Разрешить несколько ответов';

  @override
  String get createEventTitle => 'Создать событие';

  @override
  String get eventNameHint => 'Название события';

  @override
  String get descriptionOptionalHint => 'Описание (необязательно)';

  @override
  String get locationOrVenueHint => 'Место или адрес';

  @override
  String get messageActionsSemantic => 'Действия с сообщением';

  @override
  String get mediaOrFileMessage => 'Медиа / Файл';

  @override
  String get mediaOrSpecialMessage => 'Медиа / Спецсообщение';

  @override
  String operationFailed(String error) {
    return 'Операция не выполнена: $error';
  }

  @override
  String get resetPasswordHint =>
      'Введите ваш email, и мы сразу отправим ссылку для сброса.';

  @override
  String get userFallback => 'Пользователь';

  @override
  String memberAddedMsg(String name) {
    return '$name добавлен(а) в комнату.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Код приглашения: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name принят(а) в комнату.';
  }

  @override
  String get roomCategoryLabel => 'Категория комнаты';

  @override
  String get announcementModeTitle => 'Режим объявлений';

  @override
  String get drawingLabel => 'Рисунок';

  @override
  String get voiceMessageLabel => 'Голосовое сообщение';

  @override
  String get videoNoteLabel => 'Видеосообщение';

  @override
  String get fileLabel => 'Файл';

  @override
  String get newMessageLabel => 'Новое сообщение';

  @override
  String get selfChatSubtitle =>
      'Личное пространство для заметок, файлов и медиа';

  @override
  String get galleryPhotoVideoTitle => 'Галерея (Фото и Видео)';

  @override
  String get galleryPhotoVideoSubtitle => 'Выберите фото или видео с телефона';

  @override
  String get cameraCaptureTitle => 'Камера';

  @override
  String get cameraCaptureSubtitle => 'Сделайте фото или запишите видео';

  @override
  String get mediaPreviewTitle => 'Отправить медиа';

  @override
  String get captionHint => 'Добавьте подпись или заметку (необязательно)...';

  @override
  String get viewOnceSubtitle => 'Исчезнет после просмотра получателем';

  @override
  String get viewOncePhotoLabel => 'Однократно • Фото';

  @override
  String get viewOnceVideoLabel => 'Однократно • Видео';

  @override
  String get viewOnceOpenedLabel => 'Открыто';

  @override
  String get photoLabel => 'Фото';

  @override
  String get videoLabel => 'Видео';

  @override
  String get saveToGalleryTooltip => 'Сохранить в галерею';

  @override
  String get savedToGalleryMsg => 'Сохранено в галерею.';

  @override
  String get aiSourceLabel => 'Источник изображения';

  @override
  String get aiSourceAuto => 'Авто';

  @override
  String get aiSourceWeb => 'Найти в сети';

  @override
  String get aiSourceAi => 'Создать с ИИ';

  @override
  String get aiBadgeWebFound => 'Найдено в интернете';

  @override
  String get aiBadgeAiGenerated => 'Создано ИИ';

  @override
  String get confirmLogoutTitle => 'Выйти?';

  @override
  String get confirmLogoutBody =>
      'Сеанс будет завершён, а локальный кэш очищен.';

  @override
  String get confirmDeleteMsgTitle => 'Удалить сообщение?';

  @override
  String get confirmDeleteMsgBody =>
      'Это сообщение будет удалено навсегда для всех.';

  @override
  String confirmBlockUserBody(String name) {
    return '$name будет заблокирован(а). Сообщения приходить не будут.';
  }

  @override
  String get confirmRemoveMemberTitle => 'Удалить участника?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name будет удалён(а) из этой комнаты.';
  }

  @override
  String get confirmAdminChangeTitle => 'Изменить роль?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name станет администратором комнаты.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return 'У $name будут сняты права администратора.';
  }

  @override
  String get confirmRemovePhotoTitle => 'Удалить фото?';

  @override
  String get confirmRemovePhotoBody => 'Текущее фото будет удалено.';

  @override
  String get confirmArchiveTitle => 'Архивировать чат?';

  @override
  String get confirmArchiveBody =>
      'Этот чат будет скрыт из списка и перемещён в архив.';

  @override
  String get confirmAiQuotaTitle => 'Использовать дневной лимит?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'Будет использована 1 дневная попытка (осталось: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Дневной лимит исчерпан • Откроется через $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Осталось попыток сегодня: $remaining/5';
  }

  @override
  String get confirmBtn => 'Подтвердить';

  @override
  String get deleteBtn => 'Удалить';

  @override
  String get unarchiveChatAction => 'Разархивировать чат';

  @override
  String get confirmUnarchiveTitle => 'Разархивировать чат?';

  @override
  String get confirmUnarchiveBody =>
      'Этот чат вернётся в основной список чатов.';

  @override
  String get chatUnarchivedMsg => 'Чат разархивирован.';

  @override
  String get unblockUserAction => 'Разблокировать';

  @override
  String unblockPersonAction(String name) {
    return 'Разблокировать $name';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return '$name будет разблокирован(а). Вы снова сможете переписываться.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name разблокирован(а).';
  }

  @override
  String get blockedUsersTitle => 'Заблокированные';

  @override
  String get blockedUsersSubtitle => 'Просмотр и разблокировка контактов';

  @override
  String get noBlockedUsers => 'Нет заблокированных пользователей.';

  @override
  String get chooseDeleteOptionTitle => 'Удалить сообщение';

  @override
  String get deleteForMeAction => 'Удалить у меня';

  @override
  String get deleteForEveryoneAction => 'Удалить у всех';

  @override
  String get confirmDeleteForMeTitle => 'Удалить у вас?';

  @override
  String get confirmDeleteForMeBody =>
      'Это сообщение будет удалено только у вас. Остальные продолжат его видеть.';
}
