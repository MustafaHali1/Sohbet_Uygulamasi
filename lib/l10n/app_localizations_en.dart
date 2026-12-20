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

  @override
  String get phoneVisibilityTitle => 'Phone Number Visibility';

  @override
  String get phoneVisibilitySubtitle => 'Who can see your phone number?';

  @override
  String get visibilityEveryone => 'Everyone';

  @override
  String get visibilitySharedRooms => 'Shared Rooms';

  @override
  String get visibilityNobody => 'Nobody';

  @override
  String get groupAddPolicyTitle => 'Who Can Add to Groups?';

  @override
  String get groupAddPolicySubtitle =>
      'What happens when someone tries to add you to a group?';

  @override
  String get policyApprovalRequired => 'Ask Permission First';

  @override
  String get policyEveryone => 'Anyone Can Add';

  @override
  String get notifSettingsTitle => 'Notification Settings';

  @override
  String get notifDirectTitle => 'Direct Messages';

  @override
  String get notifDirectSubtitle => 'Message notifications from private chats';

  @override
  String get notifGroupTitle => 'Group Messages & Threads';

  @override
  String get notifGroupSubtitle => 'Group chats and thread replies';

  @override
  String get notifMentionsTitle => '@Mentions & Nudges';

  @override
  String get notifMentionsSubtitle => 'When someone mentions or nudges you';

  @override
  String get notifReactionsTitle => 'Emoji Reactions';

  @override
  String get notifReactionsSubtitle => 'When someone reacts to your message';

  @override
  String get notifInvitesTitle => 'Group Invites & Join Requests';

  @override
  String get notifInvitesSubtitle =>
      'New group invites, join requests, and approvals';

  @override
  String get notifRemindersTitle => 'Reminders (Remind Me)';

  @override
  String get notifRemindersSubtitle =>
      'When a scheduled message reminder triggers';

  @override
  String get notifOverrideMuteTitle => 'Notify @Mentions in Muted Rooms';

  @override
  String get notifOverrideMuteSubtitle =>
      'Receive @mention alerts even when a room is muted';

  @override
  String get hideLockscreenTitle => 'Hide Message Preview on Lock Screen';

  @override
  String get hideLockscreenSubtitle =>
      'Notifications only show \"New notification\"';

  @override
  String get notifSoundTitle => 'Notification Sound & Vibration';

  @override
  String get notifSoundSubtitle => 'When off, notifications arrive silently';

  @override
  String get notifSaveButton => 'Save Notification Settings';

  @override
  String get notifSaved => 'Notification settings saved.';

  @override
  String get notifSaveFailed => 'Could not save notification settings.';

  @override
  String get biometricLockTitle => 'Biometric App Lock';

  @override
  String get biometricLockSubtitle =>
      'Requires fingerprint or device PIN when reopening the app';

  @override
  String get biometricEnabled => 'Biometric app lock enabled.';

  @override
  String get biometricDisabled => 'Biometric app lock disabled.';

  @override
  String get biometricFailed =>
      'Biometric verification cancelled or no screen lock set on device.';

  @override
  String get cacheLimitTitle => 'Local Cache Limit (500 MB LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Auto-cleanup active; cloud and gallery files are kept.';

  @override
  String get standardModesTitle => 'Standard Modes';

  @override
  String get teamJerseyModesTitle => 'Jersey Pattern Team Modes';

  @override
  String get aiTeamCardTitle => 'Create Your Team with AI';

  @override
  String get aiTeamCardSubtitle =>
      'Generate a custom WCAG-compliant theme for any team or style.';

  @override
  String get openAiThemeStudio => 'Open AI Theme Studio';

  @override
  String get themeDeviceOnlyNote =>
      'Your selected theme is visible across all screens on your device only.';

  @override
  String get wcagProtected => 'WCAG Protected';

  @override
  String get liveChatPreview => 'Live Chat Preview';

  @override
  String get previewMsgIncoming => 'This new theme looks really sleek!';

  @override
  String get previewMsgOutgoing => 'Generated with AI in 5 seconds.';

  @override
  String get describeTheme => 'Describe Your Theme';

  @override
  String get describeThemeHint =>
      'e.g. Liverpool striped, eye-friendly night theme';

  @override
  String get aiGenerateAndApply => 'Generate & Apply AI Theme';

  @override
  String get pickPhotoBackground => 'Pick Photo Background from Gallery';

  @override
  String get aiThemeApplied => 'AI theme applied with WCAG verification.';

  @override
  String get archivedChatsTitle => 'Archived Chats';

  @override
  String get starredMessagesTitle => 'Starred Messages';

  @override
  String get noArchivedChats => 'No archived chats';

  @override
  String get noStarredMessages => 'No starred messages';

  @override
  String incomingInvitesTab(int count) {
    return 'Invites ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Requests ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'No pending group invites';

  @override
  String get noPendingInvitesDesc =>
      'When someone invites you to a group, it will appear here for your approval.';

  @override
  String get noPendingRequestsTitle => 'No pending join requests';

  @override
  String get noPendingRequestsDesc =>
      'Join requests for rooms you manage appear here.';

  @override
  String get accept => 'Accept';

  @override
  String get reject => 'Reject';

  @override
  String get approve => 'Approve';

  @override
  String get newChatTitle => 'New Chat';

  @override
  String get tabSearchPeople => 'People';

  @override
  String get tabCreateRoom => 'Create';

  @override
  String get tabJoinCode => 'Code';

  @override
  String get tabDiscover => 'Discover';

  @override
  String get searchPeopleHint => 'Search @username, name, or phone...';

  @override
  String get fileVaultTitle => 'File Vault';

  @override
  String get tabDocs => 'Docs';

  @override
  String get tabMedia => 'Media';

  @override
  String get tabLinks => 'Links';

  @override
  String get threadTitle => 'Thread';

  @override
  String get threadReplyHint => 'Reply to thread...';

  @override
  String get tapToStartChat => 'Tap to start chatting';

  @override
  String daysStreak(int count) {
    return '$count Days';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Level $level • $days day streak';
  }

  @override
  String get editMessage => 'Edit Message';

  @override
  String get roomNameHint => 'Room Name (e.g. Project Team)';

  @override
  String get roomDescHint => 'Short description (optional)';

  @override
  String get createRoomButton => 'Create Chat Room';

  @override
  String get inviteCodeHint => 'e.g. A7K9-M2P4';

  @override
  String get joinRoomButton => 'Join Room';

  @override
  String get discoverRoomsHint => 'Search public rooms...';

  @override
  String get bioHint => 'About / Bio';

  @override
  String get phoneHint => 'Phone (+1XXXXXXXXXX)';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get offOption => 'Off';

  @override
  String get codeCopied => 'Code block copied.';

  @override
  String get sendPoll => 'Send Poll';

  @override
  String get sendEvent => 'Send Event';

  @override
  String get appTagline => 'Secure Chat & File Vault';

  @override
  String get verifyingSession => 'Verifying secure session...';

  @override
  String get membersOnlyNote => 'Registered members only';

  @override
  String get authSubtitle => 'Secure access to chat rooms and file vault';

  @override
  String get phoneOptionalHint => 'Phone (optional)';

  @override
  String get resetLinkSent => 'Reset link has been sent to your email.';

  @override
  String get biometricActiveNote => 'Biometric session protection active';

  @override
  String get photoBgApplied => 'Selected photo applied as app background.';

  @override
  String get avatarUpdated => 'Profile photo updated.';

  @override
  String get avatarRemoved => 'Profile photo removed.';

  @override
  String get pickFromGallery => 'Pick Photo from Gallery';

  @override
  String get removeAvatar => 'Remove Profile Photo';

  @override
  String get openRoom => 'Open Room';

  @override
  String inviteAcceptedMsg(String room) {
    return 'Joined \"$room\"!';
  }

  @override
  String get inviteRejectedMsg => 'Group invite declined.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user was accepted into \"$room\".';
  }

  @override
  String get requestRejectedMsg => 'Join request declined.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) invited you';
  }

  @override
  String get publicRoomTitle => 'Public Room';

  @override
  String get publicRoomSubtitle => 'Visible in Discover tab and search results';

  @override
  String get categoryLabel => 'Category';

  @override
  String get approvalRequiredTitle => 'Approval Required';

  @override
  String get approvalRequiredSubtitle => 'New members wait for admin approval';

  @override
  String get joinWithCodeTitle => 'Join Group with Invite Code';

  @override
  String get noPublicRoomsTitle => 'No public rooms in this category';

  @override
  String get noPublicRoomsSubtitle =>
      'You can start the first public community from the Create tab.';

  @override
  String get openBtn => 'Open';

  @override
  String get pendingBtn => 'Pending';

  @override
  String get sendRequestBtn => 'Request';

  @override
  String get joinBtn => 'Join';

  @override
  String joinRequestSentMsg(String room) {
    return 'Join request sent to \"$room\". You will be added once approved.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members members • Level $level';
  }

  @override
  String get approvedBadge => 'Approved';

  @override
  String get starredEmptySubtitle =>
      'Long-press any message in a chat and tap Star to see it here.';

  @override
  String get firstReplyPrompt => 'Be the first to reply to this thread';

  @override
  String get threadEmptySubtitle => 'Focused thread';

  @override
  String get threadInputHint => 'Reply to this thread...';

  @override
  String get onlyStarredTooltip => 'Starred Only';

  @override
  String get undoTooltip => 'Undo';

  @override
  String get drawOnPhotoTooltip => 'Draw on Photo';

  @override
  String get changeBgTooltip => 'Change Background Color';

  @override
  String get cancelRecordTooltip => 'Cancel Recording';

  @override
  String get statusAvailable => 'Available';

  @override
  String get statusWorking => 'Working';

  @override
  String get statusBreak => 'On a break';

  @override
  String get statusBusy => 'Busy';

  @override
  String get noOtherOnlineMembers => 'No other members online in room';

  @override
  String get nudgeAction => 'Nudge';

  @override
  String get effectStandard => 'Standard';

  @override
  String get effectConfetti => 'Confetti';

  @override
  String get effectGift => 'Gift';

  @override
  String get effectWhisper => 'Whisper';

  @override
  String get effectEmphasis => 'Emphasis';

  @override
  String get spoilerLabel => 'Spoiler';

  @override
  String get silentLabel => 'Silent';

  @override
  String get scheduleLabel => 'Schedule';

  @override
  String get pinnedBadge => 'Pinned';

  @override
  String get editedLabel => 'edited';

  @override
  String get deletedMessageText => 'This message was deleted';

  @override
  String threadRepliesLink(int count) {
    return '$count replies • View thread';
  }

  @override
  String get pickAnyEmojiTitle => 'Pick Any Emoji from Keyboard';

  @override
  String get pickAnyEmojiHint => 'Tap any emoji on your keyboard...';

  @override
  String get fileLinkNotFound => 'File link not found.';

  @override
  String downloadingPercent(int percent) {
    return 'Downloading... $percent%';
  }

  @override
  String get tapToOpenFile => 'Tap to open';

  @override
  String get drawingFailed => 'Failed to load drawing';

  @override
  String get drawingShared => 'Drawing shared';

  @override
  String get startChatPrompt => 'Send the first message to start chatting';

  @override
  String get announcementOnlyBanner =>
      'Announcement Mode on • Only owner & admins can write';

  @override
  String get pinnedMessageTitle => 'Pinned Message';

  @override
  String get pinnedContentFallback => 'Pinned content';

  @override
  String get replyingFallback => 'Replying to message';

  @override
  String get viewVotes => 'View Votes';

  @override
  String votesCount(int count) {
    return '$count votes';
  }

  @override
  String get rsvpGoing => 'Going';

  @override
  String get rsvpMaybe => 'Maybe';

  @override
  String get rsvpNotGoing => 'Can\'t go';

  @override
  String get viewAttendees => 'View Attendees';

  @override
  String get editGroupInfoTitle => 'Edit Group Info';

  @override
  String get groupNameLabel => 'Group Name';

  @override
  String get groupDescLabel => 'Group Description';

  @override
  String get addBtn => 'Add';

  @override
  String get memberTagHint => 'e.g. Backend, Designer, Captain';

  @override
  String get disappearing7Days => '7 Days';

  @override
  String get disappearing30Days => '30 Days';

  @override
  String get muteOpen => 'On';

  @override
  String get muteAlways => 'Always Muted';

  @override
  String get transferAndLeave => 'Transfer & Leave';

  @override
  String get leaveBtn => 'Leave';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Member';
}
