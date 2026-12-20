// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class UygulamaMetinleriDe extends UygulamaMetinleri {
  UygulamaMetinleriDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Chat';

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
  String get savedMessages => 'Gespeicherte Nachrichten';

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
  String get requestRejectedMsg => 'Beitrittsanfrage abgelehnt.';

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
}
