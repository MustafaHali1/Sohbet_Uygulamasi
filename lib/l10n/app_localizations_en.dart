// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class UygulamaMetinleriEn extends UygulamaMetinleri {
  UygulamaMetinleriEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Direct';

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
  String get savedMessages => 'Note to Self';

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
  String get appTagline => 'Messaging, made direct.';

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
  String get requestRejectedMsg => 'Request rejected.';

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

  @override
  String get vaultEmptyMessage => 'No files shared in this vault yet';

  @override
  String get mainMessageLabel => 'Main Message';

  @override
  String mainMessageByAuthor(String author) {
    return 'Main Message • $author';
  }

  @override
  String get themeLightName => 'Light';

  @override
  String get themeDarkName => 'Dark';

  @override
  String get themeAmoledName => 'AMOLED Black';

  @override
  String get aiPromptSample1 => 'Checkered Barcelona jersey';

  @override
  String get aiPromptSample2 => 'Illuminated night pine forest photo';

  @override
  String get aiPromptSample3 => 'Messi stadium night';

  @override
  String get aiPromptSample4 => 'Diagonal striped cyberpunk neon';

  @override
  String get catAll => 'All';

  @override
  String get catGeneral => 'General';

  @override
  String get catSoftware => 'Software';

  @override
  String get catGaming => 'Gaming';

  @override
  String get catSports => 'Sports';

  @override
  String get catEducation => 'Education';

  @override
  String get catMusic => 'Music';

  @override
  String get catChat => 'Chat';

  @override
  String get sendOptionsTitle => 'Custom Send Options';

  @override
  String get messageEffectLabel => 'Message Effect';

  @override
  String get spoilerHideTitle => 'Spoiler Blur';

  @override
  String get spoilerHideSubtitle => 'Text appears blurred until tapped';

  @override
  String get silentSendTitle => 'Send Silently';

  @override
  String get silentSendSubtitle => 'Delivered without notification sound';

  @override
  String get addScheduledSend => 'Add Scheduled Send';

  @override
  String scheduledFor(String date) {
    return 'Scheduled: $date';
  }

  @override
  String get sendWithThisSetting => 'Send with This Setting';

  @override
  String get scheduleAndSend => 'Schedule and Send';

  @override
  String get selectLiveStatusTitle => 'Select Live Room Status';

  @override
  String nudgeWithStatus(String status) {
    return 'Nudge • $status';
  }

  @override
  String get memberTypingActivity => 'A member is typing...';

  @override
  String get memberRecordingVoiceActivity => 'A member is recording voice...';

  @override
  String get memberRecordingVideoActivity =>
      'A member is recording video note...';

  @override
  String get memberUploadingFileActivity => 'A member is uploading a file...';

  @override
  String get filesTabLabel => 'Files';

  @override
  String get messageActionLabel => 'Message';

  @override
  String get aboutLabel => 'About';

  @override
  String get personFallback => 'Contact';

  @override
  String get chatRoomFallback => 'Chat Room';

  @override
  String streakDaysBadge(int count) {
    return '$count Day Streak';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Level $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Media Visibility';

  @override
  String get mediaVisibilityDmSubtitle =>
      'When on, media from this chat saves to your phone gallery';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'When on, media from this room saves to your phone gallery';

  @override
  String get archiveChatAction => 'Archive Chat';

  @override
  String blockPersonAction(String name) {
    return 'Block $name';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name has been blocked.';
  }

  @override
  String get blockUserAction => 'Block User';

  @override
  String get cancelBtn => 'Cancel';

  @override
  String get groupInfoUpdatedMsg => 'Group info updated.';

  @override
  String get pickGroupPhotoFromGallery => 'Choose Group Photo from Gallery';

  @override
  String get removeGroupPhoto => 'Remove Group Photo';

  @override
  String get groupPhotoUpdatedMsg => 'Group photo updated.';

  @override
  String get groupPhotoRemovedMsg => 'Group photo removed.';

  @override
  String get addMemberToRoomTitle => 'Add Member to Room';

  @override
  String get searchMinCharsHint => 'Type at least 2 characters to search';

  @override
  String groupInviteSentMsg(String name) {
    return 'Group invite sent to $name.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name is already a member of this room.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Member Tag';
  }

  @override
  String get transferAndLeaveGroupTitle => 'Transfer Ownership and Leave';

  @override
  String get leaveGroupTitle => 'Leave Group';

  @override
  String get leaveLastMemberWarning =>
      'You are the last member. Leaving will automatically delete this group and its messages.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Select a new owner before leaving the group:';

  @override
  String get confirmLeaveGroup => 'Are you sure you want to leave this group?';

  @override
  String get leaveSilentlyLabel => 'Leave silently (without system message)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Invite code copied: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Pending Join Requests ($count)';
  }

  @override
  String get addMemberBtn => 'Add Member';

  @override
  String memberRemovedMsg(String name) {
    return '$name removed from room.';
  }

  @override
  String get editPersonTagAction => 'Edit Member Tag';

  @override
  String get removeAdminAction => 'Remove Admin';

  @override
  String get makeAdminAction => 'Make Admin';

  @override
  String get removeFromRoomAction => 'Remove from Room';

  @override
  String get publicRoomToggleTitle => 'Public Room';

  @override
  String get publicRoomToggleSubtitle =>
      'Visible in Discover; when off, joinable only with invite code';

  @override
  String get joinApprovalToggleTitle => 'Join Approval Required';

  @override
  String get joinApprovalToggleSubtitle =>
      'Users entering invite code wait for admin approval';

  @override
  String get threadsToggleTitle => 'Sub-Threads';

  @override
  String get threadsToggleSubtitle =>
      'When on, members can start threads under messages';

  @override
  String get announcementModeSubtitle =>
      'Only owner and admins can send messages';

  @override
  String get disappearingMessagesTitle => 'Disappearing Messages';

  @override
  String get disappearingMessagesSubtitle =>
      'New messages auto-delete after selected duration';

  @override
  String get disappearing24Hours => '24 Hours';

  @override
  String get roomNotificationsTitle => 'Room Notifications';

  @override
  String get roomNotificationsSubtitle =>
      'Temporarily or permanently mute notifications from this room';

  @override
  String get mute8Hours => 'Mute 8 Hours';

  @override
  String get mute1Week => 'Mute 1 Week';

  @override
  String get transferOwnershipAndLeave => 'Transfer Ownership & Leave Group';

  @override
  String get deleteGroupForEveryone => 'Delete Group for Everyone';

  @override
  String get deleteGroupConfirmTitle => 'Delete Group Permanently?';

  @override
  String get deleteGroupConfirmBody =>
      'This group and all its messages will be permanently deleted for everyone.';

  @override
  String get nudgeReceivedMsg => 'A room member nudged you!';

  @override
  String get messageScheduledMsg => 'Message scheduled for the selected time.';

  @override
  String get reminderSet1HourMsg => 'Reminder set for 1 hour from now.';

  @override
  String get messageUnpinnedMsg => 'Message unpinned.';

  @override
  String get messageAddedToStarredMsg => 'Message added to Starred.';

  @override
  String forwardedPrefix(String text) {
    return 'Forwarded: $text';
  }

  @override
  String get mediaFallbackLabel => 'Media';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Message forwarded to \"$room\".';
  }

  @override
  String get nudgeSentMsg => 'Nudge sent.';

  @override
  String get brushPen => 'Pen';

  @override
  String get brushNeon => 'Neon';

  @override
  String get brushHighlighter => 'Highlighter';

  @override
  String get brushEraser => 'Eraser';

  @override
  String get sendBtn => 'Send';

  @override
  String get pausedLabel => 'Paused';

  @override
  String get noCameraAvailable => 'No available camera on this device.';

  @override
  String cameraInitFailed(String error) {
    return 'Failed to start camera: $error';
  }

  @override
  String get viewOnceBadge => 'View Once';

  @override
  String get screenshotProtectionActive => 'Screenshot protection active';

  @override
  String get fullscreenMediaPreview => 'Fullscreen media preview';

  @override
  String get pollResultsTitle => 'Poll Results';

  @override
  String get noVotesYet => 'No votes yet';

  @override
  String get selectOneOrMore => 'Select one or more';

  @override
  String get selectSingleOption => 'Select one option';

  @override
  String get eventResponsesTitle => 'Event Responses';

  @override
  String get createPollTitle => 'Create Poll';

  @override
  String get optionsLabel => 'Options';

  @override
  String optionNumberHint(int num) {
    return '+ Option $num';
  }

  @override
  String get allowMultipleAnswers => 'Allow multiple answers';

  @override
  String get createEventTitle => 'Create Event';

  @override
  String get eventNameHint => 'Event name (e.g., Evening Coffee)';

  @override
  String get descriptionOptionalHint => 'Description (optional)';

  @override
  String get locationOrVenueHint => 'Location or venue name';

  @override
  String get messageActionsSemantic => 'Message Actions';

  @override
  String get mediaOrFileMessage => 'Media / File message';

  @override
  String get mediaOrSpecialMessage => 'Media / Special Message';

  @override
  String operationFailed(String error) {
    return 'Operation failed: $error';
  }

  @override
  String get resetPasswordHint =>
      'Enter your registered email and we\'ll send a reset link right away.';

  @override
  String get userFallback => 'User';

  @override
  String memberAddedMsg(String name) {
    return '$name added to room.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Invite Code: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name accepted into the room.';
  }

  @override
  String get roomCategoryLabel => 'Room Category';

  @override
  String get announcementModeTitle => 'Announcement Mode';

  @override
  String get drawingLabel => 'Drawing';

  @override
  String get voiceMessageLabel => 'Voice message';

  @override
  String get videoNoteLabel => 'Video note';

  @override
  String get fileLabel => 'File';

  @override
  String get newMessageLabel => 'New message';

  @override
  String get selfChatSubtitle =>
      'Private space for your notes, files, and media';

  @override
  String get galleryPhotoVideoTitle => 'Gallery (Photo & Video)';

  @override
  String get galleryPhotoVideoSubtitle =>
      'Pick a photo or video from your phone';

  @override
  String get cameraCaptureTitle => 'Camera';

  @override
  String get cameraCaptureSubtitle => 'Take a photo or record a video';

  @override
  String get mediaPreviewTitle => 'Send Media';

  @override
  String get captionHint => 'Add a caption or note (optional)...';

  @override
  String get viewOnceSubtitle => 'Disappears after the recipient opens it';

  @override
  String get viewOncePhotoLabel => 'View Once • Photo';

  @override
  String get viewOnceVideoLabel => 'View Once • Video';

  @override
  String get viewOnceOpenedLabel => 'Opened';

  @override
  String get photoLabel => 'Photo';

  @override
  String get videoLabel => 'Video';

  @override
  String get saveToGalleryTooltip => 'Save to Gallery';

  @override
  String get savedToGalleryMsg => 'Saved to gallery.';

  @override
  String get aiSourceLabel => 'Image Source';

  @override
  String get aiSourceAuto => 'Auto';

  @override
  String get aiSourceWeb => 'Find Online';

  @override
  String get aiSourceAi => 'Generate with AI';

  @override
  String get aiBadgeWebFound => 'Found Online';

  @override
  String get aiBadgeAiGenerated => 'AI Generated';

  @override
  String get confirmLogoutTitle => 'Log Out?';

  @override
  String get confirmLogoutBody =>
      'Your session will end and local cache on this device will be cleared.';

  @override
  String get confirmDeleteMsgTitle => 'Delete Message?';

  @override
  String get confirmDeleteMsgBody =>
      'This message will be permanently deleted for everyone.';

  @override
  String confirmBlockUserBody(String name) {
    return '$name will be blocked. You won\'t receive messages from them.';
  }

  @override
  String get confirmRemoveMemberTitle => 'Remove Member?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name will be removed from this room.';
  }

  @override
  String get confirmAdminChangeTitle => 'Change Role?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name will be made a room admin.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return '$name\'s admin role will be removed.';
  }

  @override
  String get confirmRemovePhotoTitle => 'Remove Photo?';

  @override
  String get confirmRemovePhotoBody => 'The current photo will be removed.';

  @override
  String get confirmArchiveTitle => 'Archive Chat?';

  @override
  String get confirmArchiveBody =>
      'This chat will be hidden from the main list and moved to Archive.';

  @override
  String get confirmAiQuotaTitle => 'Use Daily Quota?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'This action uses 1 daily credit (remaining: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Daily limit reached • Reopens in $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Remaining daily credits: $remaining/5';
  }

  @override
  String get confirmBtn => 'Confirm';

  @override
  String get deleteBtn => 'Delete';

  @override
  String get unarchiveChatAction => 'Unarchive Chat';

  @override
  String get confirmUnarchiveTitle => 'Unarchive Chat?';

  @override
  String get confirmUnarchiveBody =>
      'This chat will be moved back to your main chat list.';

  @override
  String get chatUnarchivedMsg => 'Chat unarchived.';

  @override
  String get unblockUserAction => 'Unblock User';

  @override
  String unblockPersonAction(String name) {
    return 'Unblock $name';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return '$name will be unblocked. You will be able to message each other again.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name unblocked.';
  }

  @override
  String get blockedUsersTitle => 'Blocked Users';

  @override
  String get blockedUsersSubtitle => 'View or unblock people you blocked';

  @override
  String get noBlockedUsers => 'No blocked users.';

  @override
  String get chooseDeleteOptionTitle => 'Delete Message';

  @override
  String get deleteForMeAction => 'Delete for Me';

  @override
  String get deleteForEveryoneAction => 'Delete for Everyone';

  @override
  String get confirmDeleteForMeTitle => 'Delete for You?';

  @override
  String get confirmDeleteForMeBody =>
      'This message will only be deleted for you. Others will still see it.';
}
