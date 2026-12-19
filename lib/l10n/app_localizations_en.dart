// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class UygulamaMetinleriEn extends UygulamaMetinleri {
  UygulamaMetinleriEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Chat';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabStarred => 'Starred';

  @override
  String get tabSettings => 'Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get send => 'Send';

  @override
  String get close => 'Close';

  @override
  String get ok => 'OK';

  @override
  String get search => 'Search';

  @override
  String get loading => 'Loading...';

  @override
  String get authLogin => 'Sign In';

  @override
  String get authRegister => 'Sign Up';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authUsername => 'Username';

  @override
  String get authDisplayName => 'Display Name';

  @override
  String get authForgotPassword => 'Forgot Password';

  @override
  String get authResetPasswordTitle => 'Reset Password';

  @override
  String get lockTitle => 'App Locked';

  @override
  String get lockSubtitle => 'Use biometric authentication to continue';

  @override
  String get lockUnlockButton => 'Unlock';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get filterAll => 'All';

  @override
  String get filterUnread => 'Unread';

  @override
  String get filterGroups => 'Groups';

  @override
  String get filterPeople => 'People';

  @override
  String get savedMessages => 'Saved Messages';

  @override
  String get archive => 'Archive';

  @override
  String get emptyChatsTitle => 'No active chats yet';

  @override
  String get emptyChatsSubtitle =>
      'Tap + at the top right to create a room, join with an invite code, or search for someone.';

  @override
  String get newChatOrRoom => 'New Chat / Room';

  @override
  String get requestsAndInvites => 'Requests & Invites';

  @override
  String get onlineStatus => 'Online';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get today => 'Today';

  @override
  String get messageHint => 'Type a message... (```code``` or *bold*)';

  @override
  String get reply => 'Reply';

  @override
  String get thread => 'Thread';

  @override
  String get remindMe => 'Remind in 1h';

  @override
  String get star => 'Star';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get forward => 'Forward';

  @override
  String get messageInfo => 'Message Info';

  @override
  String readByCount(int count) {
    return 'Read by ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'Delivered to ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Not delivered yet ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'No delivery info available yet.';

  @override
  String get someoneNudgedYou => 'A room member nudged you!';

  @override
  String get nudgeSent => 'Nudge sent.';

  @override
  String get addContentToRoom => 'Add to Room';

  @override
  String get uploadFileTitle => 'Upload File (500 MB)';

  @override
  String get uploadFileSubtitle => 'Share PDF, ZIP, APK, code, or media';

  @override
  String get pollTitle => 'Poll';

  @override
  String get pollSubtitle => 'WhatsApp-style single or multi-choice poll';

  @override
  String get eventTitle => 'Event';

  @override
  String get eventSubtitle => 'Date, location, and RSVP card';

  @override
  String get drawingTitle => 'Drawing Board';

  @override
  String get drawingSubtitle => 'Instagram-style brushes and neon drawing';

  @override
  String get roomInfoTitle => 'Room Info';

  @override
  String membersCount(int count) {
    return 'Members ($count)';
  }

  @override
  String get mediaVisibility => 'Room Media Visibility';

  @override
  String get leaveRoom => 'Leave Room';

  @override
  String get deleteRoom => 'Delete Room';

  @override
  String get accountAndPrivacy => 'Account & Privacy';

  @override
  String get accountAndPrivacySubtitle =>
      'Phone visibility, last seen, blue ticks, online dot';

  @override
  String get appearanceAndThemes => 'Appearance & Jersey Modes';

  @override
  String get appearanceAndThemesSubtitle =>
      'Light, Dark, AMOLED, and 6 Team Jersey Modes';

  @override
  String get aiThemeStudio => 'AI Theme Studio';

  @override
  String get aiThemeStudioSubtitle =>
      'Generate any team or style theme instantly with AI';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Messages, mentions, reactions, invites, and lockscreen privacy';

  @override
  String get storageAndSecurity => 'Storage & Security';

  @override
  String get storageAndSecuritySubtitle =>
      'Cache cleanup, lockscreen privacy, biometric lock';

  @override
  String get appLanguage => 'App Language';

  @override
  String get phoneLanguage => 'Phone Language';

  @override
  String get phoneLanguageDesc => 'Automatically follows device language';

  @override
  String get languageChanged => 'App language updated.';

  @override
  String get readReceiptsTitle => 'Read Receipts (Blue Ticks)';

  @override
  String get onlineDotTitle => 'Online Status (Green Dot)';

  @override
  String get onlineDotSubtitle =>
      'When off, nobody sees a green dot when you open the app';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get settingsSaved => 'Profile and privacy settings saved.';

  @override
  String get safeLogout => 'Sign Out Safely';

  @override
  String get safeLogoutSubtitle =>
      'Local cache and notification token will be cleared';
}
