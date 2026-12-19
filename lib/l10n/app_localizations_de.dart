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
}
