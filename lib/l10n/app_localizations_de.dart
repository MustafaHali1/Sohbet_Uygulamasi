// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class UygulamaMetinleriDe extends UygulamaMetinleri {
  UygulamaMetinleriDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Direct';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabStarred => 'Markiert';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get send => 'Senden';

  @override
  String get close => 'Schließen';

  @override
  String get ok => 'OK';

  @override
  String get search => 'Suchen';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get authLogin => 'Anmelden';

  @override
  String get authRegister => 'Registrieren';

  @override
  String get authEmail => 'E-Mail';

  @override
  String get authPassword => 'Passwort';

  @override
  String get authUsername => 'Benutzername';

  @override
  String get authDisplayName => 'Anzeigename';

  @override
  String get authForgotPassword => 'Passwort vergessen';

  @override
  String get authResetPasswordTitle => 'Passwort zurücksetzen';

  @override
  String get lockTitle => 'App gesperrt';

  @override
  String get lockSubtitle =>
      'Biometrische Authentifizierung zum Fortfahren verwenden';

  @override
  String get lockUnlockButton => 'Entsperren';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterUnread => 'Ungelesen';

  @override
  String get filterGroups => 'Gruppen';

  @override
  String get filterPeople => 'Kontakte';

  @override
  String get savedMessages => 'Notiz an mich';

  @override
  String get archive => 'Archiv';

  @override
  String get emptyChatsTitle => 'Noch keine aktiven Chats';

  @override
  String get emptyChatsSubtitle =>
      'Tippe oben rechts auf +, um einen Raum zu erstellen, per Code beizutreten oder jemanden zu suchen.';

  @override
  String get newChatOrRoom => 'Neuer Chat / Raum';

  @override
  String get requestsAndInvites => 'Anfragen & Einladungen';

  @override
  String get onlineStatus => 'Online';

  @override
  String get yesterday => 'Gestern';

  @override
  String get today => 'Heute';

  @override
  String get messageHint => 'Nachricht schreiben... (```Code``` oder *fett*)';

  @override
  String get reply => 'Antworten';

  @override
  String get thread => 'Thread';

  @override
  String get remindMe => 'In 1 Std. erinnern';

  @override
  String get star => 'Markieren';

  @override
  String get pin => 'Anheften';

  @override
  String get unpin => 'Lösen';

  @override
  String get forward => 'Weiterleiten';

  @override
  String get messageInfo => 'Nachrichteninfo';

  @override
  String readByCount(int count) {
    return 'Gelesen von ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'Zugestellt an ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Noch nicht zugestellt ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'Noch keine Zustellinformationen verfügbar.';

  @override
  String get someoneNudgedYou => 'Ein Raummitglied hat dich angestupst!';

  @override
  String get nudgeSent => 'Anstupsen gesendet.';

  @override
  String get addContentToRoom => 'Zum Raum hinzufügen';

  @override
  String get uploadFileTitle => 'Datei hochladen (500 MB)';

  @override
  String get uploadFileSubtitle => 'PDF, ZIP, APK, Code oder Medien teilen';

  @override
  String get pollTitle => 'Umfrage';

  @override
  String get pollSubtitle => 'WhatsApp-ähnliche Einzel- oder Mehrfachauswahl';

  @override
  String get eventTitle => 'Termin';

  @override
  String get eventSubtitle => 'Karte mit Datum, Ort und Zusage';

  @override
  String get drawingTitle => 'Zeichentafel';

  @override
  String get drawingSubtitle => 'Instagram-ähnliche Pinsel und Neon';

  @override
  String get roomInfoTitle => 'Rauminfo';

  @override
  String membersCount(int count) {
    return 'Mitglieder ($count)';
  }

  @override
  String get mediaVisibility => 'Mediensichtbarkeit im Raum';

  @override
  String get leaveRoom => 'Raum verlassen';

  @override
  String get deleteRoom => 'Raum löschen';

  @override
  String get accountAndPrivacy => 'Konto & Datenschutz';

  @override
  String get accountAndPrivacySubtitle =>
      'Telefon-Sichtbarkeit, zuletzt online, blaue Haken, grüner Punkt';

  @override
  String get appearanceAndThemes => 'Design & Trikot-Modi';

  @override
  String get appearanceAndThemesSubtitle =>
      'Hell, Dunkel, AMOLED und 6 Team-Trikot-Modi';

  @override
  String get aiThemeStudio => 'KI-Design-Studio';

  @override
  String get aiThemeStudioSubtitle =>
      'Erstelle jedes Team- oder Stil-Design sofort mit KI';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get notificationsSubtitle =>
      'Nachrichten, Erwähnungen, Reaktionen, Einladungen & Sperrbildschirm';

  @override
  String get storageAndSecurity => 'Speicher & Sicherheit';

  @override
  String get storageAndSecuritySubtitle =>
      'Cache leeren, Sperrbildschirm-Schutz, Biometrie';

  @override
  String get appLanguage => 'App-Sprache';

  @override
  String get phoneLanguage => 'Telefonsprache';

  @override
  String get phoneLanguageDesc => 'Folgt automatisch der Gerätesprache';

  @override
  String get languageChanged => 'App-Sprache aktualisiert.';

  @override
  String get readReceiptsTitle => 'Lesebestätigungen (blaue Haken)';

  @override
  String get onlineDotTitle => 'Online-Status (grüner Punkt)';

  @override
  String get onlineDotSubtitle =>
      'Wenn deaktiviert, sieht niemand einen grünen Punkt, wenn du die App öffnest';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get settingsSaved =>
      'Profil- und Datenschutzeinstellungen gespeichert.';

  @override
  String get safeLogout => 'Sicher abmelden';

  @override
  String get safeLogoutSubtitle =>
      'Lokaler Cache und Benachrichtigungstoken werden gelöscht';

  @override
  String get phoneVisibilityTitle => 'Sichtbarkeit der Telefonnummer';

  @override
  String get phoneVisibilitySubtitle => 'Wer darf deine Telefonnummer sehen?';

  @override
  String get visibilityEveryone => 'Alle';

  @override
  String get visibilitySharedRooms => 'Gemeinsame Räume';

  @override
  String get visibilityNobody => 'Niemand';

  @override
  String get groupAddPolicyTitle => 'Wer darf dich zu Gruppen hinzufügen?';

  @override
  String get groupAddPolicySubtitle =>
      'Was passiert, wenn dich jemand einer Gruppe hinzufügen möchte?';

  @override
  String get policyApprovalRequired => 'Zuerst Erlaubnis einholen';

  @override
  String get policyEveryone => 'Jeder darf hinzufügen';

  @override
  String get notifSettingsTitle => 'Benachrichtigungseinstellungen';

  @override
  String get notifDirectTitle => 'Direktnachrichten';

  @override
  String get notifDirectSubtitle => 'Benachrichtigungen aus privaten Chats';

  @override
  String get notifGroupTitle => 'Gruppennachrichten & Threads';

  @override
  String get notifGroupSubtitle => 'Gruppenchats und Thread-Antworten';

  @override
  String get notifMentionsTitle => '@Erwähnungen & Anstupsen';

  @override
  String get notifMentionsSubtitle => 'Wenn dich jemand erwähnt oder anstupst';

  @override
  String get notifReactionsTitle => 'Emoji-Reaktionen';

  @override
  String get notifReactionsSubtitle =>
      'Wenn jemand auf deine Nachricht reagiert';

  @override
  String get notifInvitesTitle => 'Gruppeneinladungen & Beitrittsanfragen';

  @override
  String get notifInvitesSubtitle =>
      'Neue Einladungen, Beitrittsanfragen und Bestätigungen';

  @override
  String get notifRemindersTitle => 'Erinnerungen (Erinnere mich)';

  @override
  String get notifRemindersSubtitle =>
      'Wenn die Zeit einer markierten Nachricht erreicht ist';

  @override
  String get notifOverrideMuteTitle => '@Erwähnungen in stummen Räumen melden';

  @override
  String get notifOverrideMuteSubtitle =>
      'Bei @Erwähnungen benachrichtigen, auch wenn der Raum stumm ist';

  @override
  String get hideLockscreenTitle =>
      'Nachrichteninhalt auf Sperrbildschirm verbergen';

  @override
  String get hideLockscreenSubtitle =>
      'Benachrichtigungen zeigen nur „Neue Benachrichtigung“';

  @override
  String get notifSoundTitle => 'Ton & Vibration';

  @override
  String get notifSoundSubtitle =>
      'Wenn deaktiviert, erscheinen Benachrichtigungen lautlos';

  @override
  String get notifSaveButton => 'Benachrichtigungen speichern';

  @override
  String get notifSaved => 'Benachrichtigungseinstellungen gespeichert.';

  @override
  String get notifSaveFailed =>
      'Einstellungen konnten nicht gespeichert werden.';

  @override
  String get biometricLockTitle => 'Biometrische App-Sperre';

  @override
  String get biometricLockSubtitle =>
      'Erfordert Fingerabdruck oder Geräte-PIN beim erneuten Öffnen';

  @override
  String get biometricEnabled => 'Biometrische App-Sperre aktiviert.';

  @override
  String get biometricDisabled => 'Biometrische App-Sperre deaktiviert.';

  @override
  String get biometricFailed =>
      'Verifizierung abgebrochen oder keine Bildschirmsperre eingerichtet.';

  @override
  String get cacheLimitTitle => 'Lokales Cache-Limit (500 MB LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Automatische Bereinigung aktiv; Cloud- und Galeriedateien bleiben erhalten.';

  @override
  String get standardModesTitle => 'Standard-Modi';

  @override
  String get teamJerseyModesTitle => 'Team-Trikot-Modi';

  @override
  String get aiTeamCardTitle => 'Erstelle dein Team mit KI';

  @override
  String get aiTeamCardSubtitle =>
      'Erstelle ein individuelles WCAG-kontrastgeprüftes Design für jedes Team.';

  @override
  String get openAiThemeStudio => 'KI-Design-Studio öffnen';

  @override
  String get themeDeviceOnlyNote =>
      'Das gewählte Design ist nur auf deinem Gerät auf allen Seiten sichtbar.';

  @override
  String get wcagProtected => 'WCAG-geschützt';

  @override
  String get liveChatPreview => 'Live-Chat-Vorschau';

  @override
  String get previewMsgIncoming =>
      'Dieses neue Design sieht richtig schick aus!';

  @override
  String get previewMsgOutgoing => 'In 5 Sekunden mit KI erstellt.';

  @override
  String get describeTheme => 'Beschreibe dein Design';

  @override
  String get describeThemeHint =>
      'z. B. Liverpool gestreift, augenschonendes Nachtdesign';

  @override
  String get aiGenerateAndApply => 'KI-Design erstellen & anwenden';

  @override
  String get pickPhotoBackground => 'Hintergrundfoto aus Galerie wählen';

  @override
  String get aiThemeApplied => 'KI-Design mit WCAG-Prüfung angewendet.';

  @override
  String get archivedChatsTitle => 'Archivierte Chats';

  @override
  String get starredMessagesTitle => 'Markierte Nachrichten';

  @override
  String get noArchivedChats => 'Keine archivierten Chats';

  @override
  String get noStarredMessages => 'Keine markierten Nachrichten';

  @override
  String incomingInvitesTab(int count) {
    return 'Einladungen ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Anfragen ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'Keine offenen Gruppeneinladungen';

  @override
  String get noPendingInvitesDesc =>
      'Wenn dich jemand in eine Gruppe einlädt, erscheint die Einladung hier.';

  @override
  String get noPendingRequestsTitle => 'Keine offenen Beitrittsanfragen';

  @override
  String get noPendingRequestsDesc =>
      'Beitrittsanfragen für deine verwalteten Räume erscheinen hier.';

  @override
  String get accept => 'Annehmen';

  @override
  String get reject => 'Ablehnen';

  @override
  String get approve => 'Genehmigen';

  @override
  String get newChatTitle => 'Neuer Chat';

  @override
  String get tabSearchPeople => 'Kontakte';

  @override
  String get tabCreateRoom => 'Erstellen';

  @override
  String get tabJoinCode => 'Code';

  @override
  String get tabDiscover => 'Entdecken';

  @override
  String get searchPeopleHint => '@Benutzername, Name oder Telefon suchen...';

  @override
  String get fileVaultTitle => 'Dateitresor';

  @override
  String get tabDocs => 'Dokumente';

  @override
  String get tabMedia => 'Medien';

  @override
  String get tabLinks => 'Links';

  @override
  String get threadTitle => 'Thread';

  @override
  String get threadReplyHint => 'Im Thread antworten...';

  @override
  String get tapToStartChat => 'Tippen, um den Chat zu starten';

  @override
  String daysStreak(int count) {
    return '$count Tage';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Level $level • $days-Tage-Serie';
  }

  @override
  String get editMessage => 'Nachricht bearbeiten';

  @override
  String get roomNameHint => 'Raumname (z. B. Projektteam)';

  @override
  String get roomDescHint => 'Kurze Beschreibung (optional)';

  @override
  String get createRoomButton => 'Chatraum erstellen';

  @override
  String get inviteCodeHint => 'z. B. A7K9-M2P4';

  @override
  String get joinRoomButton => 'Raum beitreten';

  @override
  String get discoverRoomsHint => 'Öffentliche Räume suchen...';

  @override
  String get bioHint => 'Über mich / Bio';

  @override
  String get phoneHint => 'Telefon (+49XXXXXXXXXX)';

  @override
  String get sendResetLink => 'Link senden';

  @override
  String get offOption => 'Aus';

  @override
  String get codeCopied => 'Codeblock kopiert.';

  @override
  String get sendPoll => 'Umfrage senden';

  @override
  String get sendEvent => 'Termin senden';

  @override
  String get appTagline => 'Sicherer Chat & Dateitresor';

  @override
  String get verifyingSession => 'Sichere Sitzung wird geprüft...';

  @override
  String get membersOnlyNote => 'Nur für registrierte Mitglieder';

  @override
  String get authSubtitle => 'Sicherer Zugang zu Chaträumen und Dateitresor';

  @override
  String get phoneOptionalHint => 'Telefon (optional)';

  @override
  String get resetLinkSent =>
      'Link zum Zurücksetzen wurde per E-Mail gesendet.';

  @override
  String get biometricActiveNote => 'Biometrischer Sitzungsschutz aktiv';

  @override
  String get photoBgApplied => 'Ausgewähltes Foto als Hintergrund übernommen.';

  @override
  String get avatarUpdated => 'Profilbild aktualisiert.';

  @override
  String get avatarRemoved => 'Profilbild entfernt.';

  @override
  String get pickFromGallery => 'Foto aus Galerie wählen';

  @override
  String get removeAvatar => 'Profilbild entfernen';

  @override
  String get openRoom => 'Raum öffnen';

  @override
  String inviteAcceptedMsg(String room) {
    return '„$room“ beigetreten!';
  }

  @override
  String get inviteRejectedMsg => 'Gruppeneinladung abgelehnt.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user wurde in „$room“ aufgenommen.';
  }

  @override
  String get requestRejectedMsg => 'Anfrage abgelehnt.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) hat dich eingeladen';
  }

  @override
  String get publicRoomTitle => 'Öffentlicher Raum';

  @override
  String get publicRoomSubtitle => 'Im Entdecken-Tab und in der Suche sichtbar';

  @override
  String get categoryLabel => 'Kategorie';

  @override
  String get approvalRequiredTitle => 'Genehmigung erforderlich';

  @override
  String get approvalRequiredSubtitle =>
      'Neue Mitglieder warten auf Admin-Freigabe';

  @override
  String get joinWithCodeTitle => 'Mit Einladungscode beitreten';

  @override
  String get noPublicRoomsTitle =>
      'Keine öffentlichen Räume in dieser Kategorie';

  @override
  String get noPublicRoomsSubtitle =>
      'Erstelle die erste öffentliche Community im Erstellen-Tab.';

  @override
  String get openBtn => 'Öffnen';

  @override
  String get pendingBtn => 'Ausstehend';

  @override
  String get sendRequestBtn => 'Anfragen';

  @override
  String get joinBtn => 'Beitreten';

  @override
  String joinRequestSentMsg(String room) {
    return 'Anfrage an „$room“ gesendet. Du wirst nach Freigabe hinzugefügt.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members Mitglieder • Level $level';
  }

  @override
  String get approvedBadge => 'Mit Freigabe';

  @override
  String get starredEmptySubtitle =>
      'Halte eine Nachricht gedrückt und wähle Markieren, um sie hier zu sehen.';

  @override
  String get firstReplyPrompt => 'Schreibe die erste Antwort in diesen Thread';

  @override
  String get threadEmptySubtitle => 'Fokussierter Thread';

  @override
  String get threadInputHint => 'Antwort schreiben...';

  @override
  String get onlyStarredTooltip => 'Nur Markierte';

  @override
  String get undoTooltip => 'Rückgängig';

  @override
  String get drawOnPhotoTooltip => 'Auf Foto zeichnen';

  @override
  String get changeBgTooltip => 'Hintergrundfarbe ändern';

  @override
  String get cancelRecordTooltip => 'Aufnahme abbrechen';

  @override
  String get statusAvailable => 'Verfügbar';

  @override
  String get statusWorking => 'Arbeitet';

  @override
  String get statusBreak => 'Pause';

  @override
  String get statusBusy => 'Beschäftigt';

  @override
  String get noOtherOnlineMembers => 'Keine weiteren Mitglieder online';

  @override
  String get nudgeAction => 'Anstupsen';

  @override
  String get effectStandard => 'Standard';

  @override
  String get effectConfetti => 'Konfetti';

  @override
  String get effectGift => 'Geschenk';

  @override
  String get effectWhisper => 'Flüstern';

  @override
  String get effectEmphasis => 'Betonung';

  @override
  String get spoilerLabel => 'Spoiler';

  @override
  String get silentLabel => 'Lautlos';

  @override
  String get scheduleLabel => 'Planen';

  @override
  String get pinnedBadge => 'Angeheftet';

  @override
  String get editedLabel => 'bearbeitet';

  @override
  String get deletedMessageText => 'Diese Nachricht wurde gelöscht';

  @override
  String threadRepliesLink(int count) {
    return '$count Antworten • Thread ansehen';
  }

  @override
  String get pickAnyEmojiTitle => 'Beliebiges Emoji wählen';

  @override
  String get pickAnyEmojiHint => 'Tippe auf ein beliebiges Emoji...';

  @override
  String get fileLinkNotFound => 'Dateilink nicht gefunden.';

  @override
  String downloadingPercent(int percent) {
    return 'Wird heruntergeladen... $percent%';
  }

  @override
  String get tapToOpenFile => 'Zum Öffnen tippen';

  @override
  String get drawingFailed => 'Zeichnung konnte nicht geladen werden';

  @override
  String get drawingShared => 'Zeichnung geteilt';

  @override
  String get startChatPrompt => 'Sende die erste Nachricht, um zu chatten';

  @override
  String get announcementOnlyBanner =>
      'Ankündigungsmodus • Nur Admins schreiben';

  @override
  String get pinnedMessageTitle => 'Angeheftete Nachricht';

  @override
  String get pinnedContentFallback => 'Angehefteter Inhalt';

  @override
  String get replyingFallback => 'Antwort auf Nachricht';

  @override
  String get viewVotes => 'Stimmen ansehen';

  @override
  String votesCount(int count) {
    return '$count Stimmen';
  }

  @override
  String get rsvpGoing => 'Zugesagt';

  @override
  String get rsvpMaybe => 'Vielleicht';

  @override
  String get rsvpNotGoing => 'Abgesagt';

  @override
  String get viewAttendees => 'Teilnehmer ansehen';

  @override
  String get editGroupInfoTitle => 'Gruppeninfo bearbeiten';

  @override
  String get groupNameLabel => 'Gruppenname';

  @override
  String get groupDescLabel => 'Gruppenbeschreibung';

  @override
  String get addBtn => 'Hinzufügen';

  @override
  String get memberTagHint => 'z. B. Backend, Designer, Kapitän';

  @override
  String get disappearing7Days => '7 Tage';

  @override
  String get disappearing30Days => '30 Tage';

  @override
  String get muteOpen => 'Ein';

  @override
  String get muteAlways => 'Immer stumm';

  @override
  String get transferAndLeave => 'Übertragen & Verlassen';

  @override
  String get leaveBtn => 'Verlassen';

  @override
  String get roleOwner => 'Gründer';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Mitglied';

  @override
  String get vaultEmptyMessage =>
      'In diesem Tresor wurden noch keine Dateien geteilt';

  @override
  String get mainMessageLabel => 'Hauptnachricht';

  @override
  String mainMessageByAuthor(String author) {
    return 'Hauptnachricht • $author';
  }

  @override
  String get themeLightName => 'Hell';

  @override
  String get themeDarkName => 'Dunkel';

  @override
  String get themeAmoledName => 'AMOLED Schwarz';

  @override
  String get aiPromptSample1 => 'Kariertes Barcelona-Trikot';

  @override
  String get aiPromptSample2 =>
      'Foto eines beleuchteten Kiefernwaldes bei Nacht';

  @override
  String get aiPromptSample3 => 'Messi Stadionnacht';

  @override
  String get aiPromptSample4 => 'Diagonal gestreiftes Cyberpunk-Neon';

  @override
  String get catAll => 'Alle';

  @override
  String get catGeneral => 'Allgemein';

  @override
  String get catSoftware => 'Software';

  @override
  String get catGaming => 'Gaming';

  @override
  String get catSports => 'Sport';

  @override
  String get catEducation => 'Bildung';

  @override
  String get catMusic => 'Musik';

  @override
  String get catChat => 'Chat';

  @override
  String get sendOptionsTitle => 'Benutzerdefinierte Sendeoptionen';

  @override
  String get messageEffectLabel => 'Nachrichteneffekt';

  @override
  String get spoilerHideTitle => 'Spoiler verbergen';

  @override
  String get spoilerHideSubtitle => 'Text bleibt bis zum Antippen unscharf';

  @override
  String get silentSendTitle => 'Lautlos senden';

  @override
  String get silentSendSubtitle => 'Ohne Benachrichtigungston zugestellt';

  @override
  String get addScheduledSend => 'Geplanten Versand hinzufügen';

  @override
  String scheduledFor(String date) {
    return 'Geplant: $date';
  }

  @override
  String get sendWithThisSetting => 'Mit dieser Einstellung senden';

  @override
  String get scheduleAndSend => 'Planen und senden';

  @override
  String get selectLiveStatusTitle => 'Live-Raumstatus wählen';

  @override
  String nudgeWithStatus(String status) {
    return 'Anstupsen • $status';
  }

  @override
  String get memberTypingActivity => 'Ein Mitglied schreibt...';

  @override
  String get memberRecordingVoiceActivity =>
      'Ein Mitglied nimmt Sprachnachricht auf...';

  @override
  String get memberRecordingVideoActivity =>
      'Ein Mitglied nimmt Videonotiz auf...';

  @override
  String get memberUploadingFileActivity =>
      'Ein Mitglied lädt eine Datei hoch...';

  @override
  String get filesTabLabel => 'Dateien';

  @override
  String get messageActionLabel => 'Nachricht';

  @override
  String get aboutLabel => 'Info';

  @override
  String get personFallback => 'Kontakt';

  @override
  String get chatRoomFallback => 'Chatraum';

  @override
  String streakDaysBadge(int count) {
    return '$count-Tage-Serie';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Stufe $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Mediensichtbarkeit';

  @override
  String get mediaVisibilityDmSubtitle =>
      'Wenn aktiv, werden Medien dieses Chats in der Galerie gespeichert';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'Wenn aktiv, werden Medien dieses Raums in der Galerie gespeichert';

  @override
  String get archiveChatAction => 'Chat archivieren';

  @override
  String blockPersonAction(String name) {
    return '$name blockieren';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name wurde blockiert.';
  }

  @override
  String get blockUserAction => 'Benutzer blockieren';

  @override
  String get cancelBtn => 'Abbrechen';

  @override
  String get groupInfoUpdatedMsg => 'Gruppeninfo aktualisiert.';

  @override
  String get pickGroupPhotoFromGallery => 'Gruppenfoto aus Galerie wählen';

  @override
  String get removeGroupPhoto => 'Gruppenfoto entfernen';

  @override
  String get groupPhotoUpdatedMsg => 'Gruppenfoto aktualisiert.';

  @override
  String get groupPhotoRemovedMsg => 'Gruppenfoto entfernt.';

  @override
  String get addMemberToRoomTitle => 'Mitglied zum Raum hinzufügen';

  @override
  String get searchMinCharsHint =>
      'Mindestens 2 Zeichen für die Suche eingeben';

  @override
  String groupInviteSentMsg(String name) {
    return 'Gruppeneinladung an $name gesendet.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name ist bereits Mitglied dieses Raums.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Mitglieds-Tag';
  }

  @override
  String get transferAndLeaveGroupTitle =>
      'Inhaberschaft übertragen & verlassen';

  @override
  String get leaveGroupTitle => 'Gruppe verlassen';

  @override
  String get leaveLastMemberWarning =>
      'Du bist das letzte Mitglied. Beim Verlassen wird diese Gruppe gelöscht.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Neuen Inhaber vor dem Verlassen wählen:';

  @override
  String get confirmLeaveGroup =>
      'Möchtest du diese Gruppe wirklich verlassen?';

  @override
  String get leaveSilentlyLabel => 'Still verlassen (ohne Systemnachricht)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Einladungscode kopiert: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Ausstehende Beitrittsanfragen ($count)';
  }

  @override
  String get addMemberBtn => 'Mitglied hinzufügen';

  @override
  String memberRemovedMsg(String name) {
    return '$name aus dem Raum entfernt.';
  }

  @override
  String get editPersonTagAction => 'Mitglieds-Tag bearbeiten';

  @override
  String get removeAdminAction => 'Adminrechte entziehen';

  @override
  String get makeAdminAction => 'Zum Admin ernennen';

  @override
  String get removeFromRoomAction => 'Aus Raum entfernen';

  @override
  String get publicRoomToggleTitle => 'Öffentlicher Raum';

  @override
  String get publicRoomToggleSubtitle =>
      'Im Entdecken-Tab sichtbar; sonst nur per Einladungscode';

  @override
  String get joinApprovalToggleTitle => 'Beitrittsgenehmigung';

  @override
  String get joinApprovalToggleSubtitle =>
      'Nutzer mit Code warten auf Admin-Genehmigung';

  @override
  String get threadsToggleTitle => 'Unterthemen (Threads)';

  @override
  String get threadsToggleSubtitle =>
      'Wenn aktiv, können Mitglieder Threads unter Nachrichten starten';

  @override
  String get announcementModeSubtitle =>
      'Nur Inhaber und Admins können Nachrichten senden';

  @override
  String get disappearingMessagesTitle => 'Selbstlöschende Nachrichten';

  @override
  String get disappearingMessagesSubtitle =>
      'Neue Nachrichten werden nach der gewählten Zeit gelöscht';

  @override
  String get disappearing24Hours => '24 Stunden';

  @override
  String get roomNotificationsTitle => 'Raum-Benachrichtigungen';

  @override
  String get roomNotificationsSubtitle =>
      'Benachrichtigungen dieses Raums stummschalten';

  @override
  String get mute8Hours => '8 Std. stumm';

  @override
  String get mute1Week => '1 Woche stumm';

  @override
  String get transferOwnershipAndLeave =>
      'Inhaberschaft übertragen & verlassen';

  @override
  String get deleteGroupForEveryone => 'Gruppe für alle endgültig löschen';

  @override
  String get deleteGroupConfirmTitle => 'Gruppe endgültig löschen?';

  @override
  String get deleteGroupConfirmBody =>
      'Diese Gruppe und alle Nachrichten werden für alle gelöscht.';

  @override
  String get nudgeReceivedMsg => 'Ein Raummitglied hat dich angestupst!';

  @override
  String get messageScheduledMsg =>
      'Nachricht für den gewählten Zeitpunkt geplant.';

  @override
  String get reminderSet1HourMsg => 'Erinnerung für in 1 Stunde eingestellt.';

  @override
  String get messageUnpinnedMsg => 'Nachricht gelöst.';

  @override
  String get messageAddedToStarredMsg => 'Nachricht zu Favoriten hinzugefügt.';

  @override
  String forwardedPrefix(String text) {
    return 'Weitergeleitet: $text';
  }

  @override
  String get mediaFallbackLabel => 'Medien';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Nachricht an „$room“ weitergeleitet.';
  }

  @override
  String get nudgeSentMsg => 'Anstupser gesendet.';

  @override
  String get brushPen => 'Stift';

  @override
  String get brushNeon => 'Neon';

  @override
  String get brushHighlighter => 'Textmarker';

  @override
  String get brushEraser => 'Radiergummi';

  @override
  String get sendBtn => 'Senden';

  @override
  String get pausedLabel => 'Pausiert';

  @override
  String get noCameraAvailable => 'Keine Kamera auf diesem Gerät verfügbar.';

  @override
  String cameraInitFailed(String error) {
    return 'Kamera konnte nicht gestartet werden: $error';
  }

  @override
  String get viewOnceBadge => 'Einmal ansehen';

  @override
  String get screenshotProtectionActive => 'Screenshot-Schutz aktiv';

  @override
  String get fullscreenMediaPreview => 'Vollbild-Medienvorschau';

  @override
  String get pollResultsTitle => 'Umfrageergebnisse';

  @override
  String get noVotesYet => 'Noch keine Stimmen';

  @override
  String get selectOneOrMore => 'Eine oder mehrere wählen';

  @override
  String get selectSingleOption => 'Eine Option wählen';

  @override
  String get eventResponsesTitle => 'Veranstaltungsantworten';

  @override
  String get createPollTitle => 'Umfrage erstellen';

  @override
  String get optionsLabel => 'Optionen';

  @override
  String optionNumberHint(int num) {
    return '+ Option $num';
  }

  @override
  String get allowMultipleAnswers => 'Mehrere Antworten erlauben';

  @override
  String get createEventTitle => 'Veranstaltung erstellen';

  @override
  String get eventNameHint => 'Veranstaltungsname';

  @override
  String get descriptionOptionalHint => 'Beschreibung (optional)';

  @override
  String get locationOrVenueHint => 'Ort oder Veranstaltungsort';

  @override
  String get messageActionsSemantic => 'Nachrichtenaktionen';

  @override
  String get mediaOrFileMessage => 'Medien- / Dateinachricht';

  @override
  String get mediaOrSpecialMessage => 'Medien / Sondernachricht';

  @override
  String operationFailed(String error) {
    return 'Vorgang fehlgeschlagen: $error';
  }

  @override
  String get resetPasswordHint =>
      'Gib deine registrierte E-Mail ein, wir senden einen Link.';

  @override
  String get userFallback => 'Benutzer';

  @override
  String memberAddedMsg(String name) {
    return '$name zum Raum hinzugefügt.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Einladungscode: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name in den Raum aufgenommen.';
  }

  @override
  String get roomCategoryLabel => 'Raumkategorie';

  @override
  String get announcementModeTitle => 'Ankündigungsmodus';

  @override
  String get drawingLabel => 'Zeichnung';

  @override
  String get voiceMessageLabel => 'Sprachnachricht';

  @override
  String get videoNoteLabel => 'Videonachricht';

  @override
  String get fileLabel => 'Datei';

  @override
  String get newMessageLabel => 'Neue Nachricht';

  @override
  String get selfChatSubtitle =>
      'Privater Bereich für deine Notizen, Dateien und Medien';

  @override
  String get galleryPhotoVideoTitle => 'Galerie (Foto & Video)';

  @override
  String get galleryPhotoVideoSubtitle => 'Foto oder Video vom Telefon wählen';

  @override
  String get cameraCaptureTitle => 'Kamera';

  @override
  String get cameraCaptureSubtitle => 'Foto aufnehmen oder Video drehen';

  @override
  String get mediaPreviewTitle => 'Medien senden';

  @override
  String get captionHint => 'Bildunterschrift hinzufügen (optional)...';

  @override
  String get viewOnceSubtitle =>
      'Verschwindet nach dem Öffnen durch den Empfänger';

  @override
  String get viewOncePhotoLabel => 'Einmal ansehen • Foto';

  @override
  String get viewOnceVideoLabel => 'Einmal ansehen • Video';

  @override
  String get viewOnceOpenedLabel => 'Geöffnet';

  @override
  String get photoLabel => 'Foto';

  @override
  String get videoLabel => 'Video';

  @override
  String get saveToGalleryTooltip => 'In Galerie speichern';

  @override
  String get savedToGalleryMsg => 'In Galerie gespeichert.';

  @override
  String get aiSourceLabel => 'Bildquelle';

  @override
  String get aiSourceAuto => 'Automatisch';

  @override
  String get aiSourceWeb => 'Im Internet finden';

  @override
  String get aiSourceAi => 'Mit KI generieren';

  @override
  String get aiBadgeWebFound => 'Online gefunden';

  @override
  String get aiBadgeAiGenerated => 'KI-generiert';

  @override
  String get confirmLogoutTitle => 'Abmelden?';

  @override
  String get confirmLogoutBody =>
      'Deine Sitzung wird beendet und der lokale Cache geleert.';

  @override
  String get confirmDeleteMsgTitle => 'Nachricht löschen?';

  @override
  String get confirmDeleteMsgBody =>
      'Diese Nachricht wird für alle dauerhaft gelöscht.';

  @override
  String confirmBlockUserBody(String name) {
    return '$name wird blockiert. Du erhältst keine Nachrichten mehr.';
  }

  @override
  String get confirmRemoveMemberTitle => 'Mitglied entfernen?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name wird aus diesem Raum entfernt.';
  }

  @override
  String get confirmAdminChangeTitle => 'Rolle ändern?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name wird zum Raum-Admin ernannt.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return 'Adminrechte von $name werden entzogen.';
  }

  @override
  String get confirmRemovePhotoTitle => 'Foto entfernen?';

  @override
  String get confirmRemovePhotoBody => 'Das aktuelle Foto wird entfernt.';

  @override
  String get confirmArchiveTitle => 'Chat archivieren?';

  @override
  String get confirmArchiveBody => 'Dieser Chat wird ins Archiv verschoben.';

  @override
  String get confirmAiQuotaTitle => 'Tageskontingent nutzen?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'Diese Aktion verbraucht 1 Tagesversuch (übrig: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Tageslimit erreicht • Öffnet wieder in $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Verbleibende Tagesversuche: $remaining/5';
  }

  @override
  String get confirmBtn => 'Bestätigen';

  @override
  String get deleteBtn => 'Löschen';

  @override
  String get unarchiveChatAction => 'Aus Archiv holen';

  @override
  String get confirmUnarchiveTitle => 'Chat aus Archiv holen?';

  @override
  String get confirmUnarchiveBody =>
      'Dieser Chat wird wieder in deine Hauptliste verschoben.';

  @override
  String get chatUnarchivedMsg => 'Chat aus dem Archiv geholt.';

  @override
  String get unblockUserAction => 'Blockierung aufheben';

  @override
  String unblockPersonAction(String name) {
    return '$name entblocken';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return '$name wird entblockt. Ihr könnt wieder Nachrichten senden.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name wurde entblockt.';
  }

  @override
  String get blockedUsersTitle => 'Blockierte Benutzer';

  @override
  String get blockedUsersSubtitle =>
      'Blockierte Personen anzeigen oder entblocken';

  @override
  String get noBlockedUsers => 'Keine blockierten Benutzer.';

  @override
  String get chooseDeleteOptionTitle => 'Nachricht löschen';

  @override
  String get deleteForMeAction => 'Für mich löschen';

  @override
  String get deleteForEveryoneAction => 'Für alle löschen';

  @override
  String get confirmDeleteForMeTitle => 'Für dich löschen?';

  @override
  String get confirmDeleteForMeBody =>
      'Diese Nachricht wird nur für dich gelöscht. Andere sehen sie weiterhin.';
}
