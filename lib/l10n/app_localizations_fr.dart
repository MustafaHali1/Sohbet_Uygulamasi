// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class UygulamaMetinleriFr extends UygulamaMetinleri {
  UygulamaMetinleriFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Discussion';

  @override
  String get tabChats => 'Discussions';

  @override
  String get tabStarred => 'Favoris';

  @override
  String get tabSettings => 'Paramètres';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get edit => 'Modifier';

  @override
  String get send => 'Envoyer';

  @override
  String get close => 'Fermer';

  @override
  String get ok => 'OK';

  @override
  String get search => 'Rechercher';

  @override
  String get loading => 'Chargement...';

  @override
  String get authLogin => 'Se connecter';

  @override
  String get authRegister => 'S\'inscrire';

  @override
  String get authEmail => 'E-mail';

  @override
  String get authPassword => 'Mot de passe';

  @override
  String get authUsername => 'Nom d\'utilisateur';

  @override
  String get authDisplayName => 'Nom affiché';

  @override
  String get authForgotPassword => 'Mot de passe oublié';

  @override
  String get authResetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get lockTitle => 'Application verrouillée';

  @override
  String get lockSubtitle =>
      'Utilisez l\'authentification biométrique pour continuer';

  @override
  String get lockUnlockButton => 'Déverrouiller';

  @override
  String get chatsTitle => 'Discussions';

  @override
  String get filterAll => 'Tout';

  @override
  String get filterUnread => 'Non lus';

  @override
  String get filterGroups => 'Groupes';

  @override
  String get filterPeople => 'Personnes';

  @override
  String get savedMessages => 'Notes personnelles';

  @override
  String get archive => 'Archive';

  @override
  String get emptyChatsTitle => 'Aucune discussion active';

  @override
  String get emptyChatsSubtitle =>
      'Appuyez sur + en haut à droite pour créer un salon, rejoindre avec un code ou chercher un contact.';

  @override
  String get newChatOrRoom => 'Nouvelle discussion / salon';

  @override
  String get requestsAndInvites => 'Demandes et invitations';

  @override
  String get onlineStatus => 'En ligne';

  @override
  String get yesterday => 'Hier';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get messageHint => 'Écrire un message... (```code``` ou *gras*)';

  @override
  String get reply => 'Répondre';

  @override
  String get thread => 'Fil';

  @override
  String get remindMe => 'Rappel dans 1 h';

  @override
  String get star => 'Ajouter aux favoris';

  @override
  String get pin => 'Épingler';

  @override
  String get unpin => 'Désépingler';

  @override
  String get forward => 'Transférer';

  @override
  String get messageInfo => 'Infos du message';

  @override
  String readByCount(int count) {
    return 'Lu par ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'Distribué à ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Pas encore distribué ($count)';
  }

  @override
  String get noDeliveryInfoYet =>
      'Aucune information de livraison pour le moment.';

  @override
  String get someoneNudgedYou => 'Un membre du salon vous a envoyé un nudge !';

  @override
  String get nudgeSent => 'Nudge envoyé.';

  @override
  String get addContentToRoom => 'Ajouter au salon';

  @override
  String get uploadFileTitle => 'Envoyer un fichier (500 Mo)';

  @override
  String get uploadFileSubtitle => 'Partager PDF, ZIP, APK, code ou média';

  @override
  String get pollTitle => 'Sondage';

  @override
  String get pollSubtitle =>
      'Sondage style WhatsApp à choix unique ou multiple';

  @override
  String get eventTitle => 'Événement';

  @override
  String get eventSubtitle => 'Carte avec date, lieu et participation';

  @override
  String get drawingTitle => 'Tableau de dessin';

  @override
  String get drawingSubtitle => 'Pinceaux et néon style Instagram';

  @override
  String get roomInfoTitle => 'Infos du salon';

  @override
  String membersCount(int count) {
    return 'Membres ($count)';
  }

  @override
  String get mediaVisibility => 'Visibilité des médias du salon';

  @override
  String get leaveRoom => 'Quitter le salon';

  @override
  String get deleteRoom => 'Supprimer le salon';

  @override
  String get accountAndPrivacy => 'Compte et confidentialité';

  @override
  String get accountAndPrivacySubtitle =>
      'Visibilité du numéro, dernière connexion, coches bleues, point vert';

  @override
  String get appearanceAndThemes => 'Apparence et modes maillot';

  @override
  String get appearanceAndThemesSubtitle =>
      'Clair, Sombre, AMOLED et 6 modes d\'équipe';

  @override
  String get aiThemeStudio => 'Studio de thèmes IA';

  @override
  String get aiThemeStudioSubtitle =>
      'Générez instantanément n\'importe quel thème avec l\'IA';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Messages, mentions, réactions, invitations et écran verrouillé';

  @override
  String get storageAndSecurity => 'Stockage et sécurité';

  @override
  String get storageAndSecuritySubtitle =>
      'Nettoyage du cache, confidentialité et biométrie';

  @override
  String get appLanguage => 'Langue de l\'application';

  @override
  String get phoneLanguage => 'Langue du téléphone';

  @override
  String get phoneLanguageDesc =>
      'Suit automatiquement la langue de l\'appareil';

  @override
  String get languageChanged => 'Langue de l\'application mise à jour.';

  @override
  String get readReceiptsTitle => 'Confirmations de lecture (coches bleues)';

  @override
  String get onlineDotTitle => 'Statut en ligne (point vert)';

  @override
  String get onlineDotSubtitle =>
      'Si désactivé, personne ne voit le point vert quand vous ouvrez l\'app';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get settingsSaved =>
      'Profil et paramètres de confidentialité enregistrés.';

  @override
  String get safeLogout => 'Déconnexion sécurisée';

  @override
  String get safeLogoutSubtitle =>
      'Le cache local et le jeton de notification seront effacés';

  @override
  String get phoneVisibilityTitle => 'Visibilité du numéro de téléphone';

  @override
  String get phoneVisibilitySubtitle =>
      'Qui peut voir votre numéro de téléphone ?';

  @override
  String get visibilityEveryone => 'Tout le monde';

  @override
  String get visibilitySharedRooms => 'Salons communs';

  @override
  String get visibilityNobody => 'Personne';

  @override
  String get groupAddPolicyTitle => 'Qui peut vous ajouter aux groupes ?';

  @override
  String get groupAddPolicySubtitle =>
      'Que faire lorsqu\'on tente de vous ajouter à un groupe ?';

  @override
  String get policyApprovalRequired => 'Demander la permission d\'abord';

  @override
  String get policyEveryone => 'Tout le monde peut ajouter';

  @override
  String get notifSettingsTitle => 'Paramètres de notification';

  @override
  String get notifDirectTitle => 'Messages directs';

  @override
  String get notifDirectSubtitle => 'Notifications des discussions privées';

  @override
  String get notifGroupTitle => 'Messages de groupe et fils';

  @override
  String get notifGroupSubtitle => 'Discussions de groupe et réponses aux fils';

  @override
  String get notifMentionsTitle => '@Mentions et nudges';

  @override
  String get notifMentionsSubtitle =>
      'Quand quelqu\'un vous mentionne ou vous envoie un nudge';

  @override
  String get notifReactionsTitle => 'Réactions émoji';

  @override
  String get notifReactionsSubtitle =>
      'Quand quelqu\'un réagit à votre message';

  @override
  String get notifInvitesTitle => 'Invitations et demandes d\'adhésion';

  @override
  String get notifInvitesSubtitle =>
      'Nouvelles invitations, demandes et approbations';

  @override
  String get notifRemindersTitle => 'Rappels (Me rappeler)';

  @override
  String get notifRemindersSubtitle => 'À l\'heure programmée d\'un message';

  @override
  String get notifOverrideMuteTitle => 'Notifier les @mentions en mode muet';

  @override
  String get notifOverrideMuteSubtitle =>
      'Recevoir les @mentions même si le salon est en sourdine';

  @override
  String get hideLockscreenTitle => 'Masquer l\'aperçu sur l\'écran verrouillé';

  @override
  String get hideLockscreenSubtitle =>
      'Les notifications affichent uniquement « Nouvelle notification »';

  @override
  String get notifSoundTitle => 'Son et vibrations';

  @override
  String get notifSoundSubtitle =>
      'Si désactivé, les notifications sont silencieuses';

  @override
  String get notifSaveButton => 'Enregistrer les notifications';

  @override
  String get notifSaved => 'Paramètres de notification enregistrés.';

  @override
  String get notifSaveFailed => 'Impossible d\'enregistrer les paramètres.';

  @override
  String get biometricLockTitle => 'Verrouillage biométrique';

  @override
  String get biometricLockSubtitle =>
      'Demande l\'empreinte ou le code de l\'appareil à la réouverture';

  @override
  String get biometricEnabled => 'Verrouillage biométrique activé.';

  @override
  String get biometricDisabled => 'Verrouillage biométrique désactivé.';

  @override
  String get biometricFailed =>
      'Vérification annulée ou aucun verrouillage configuré.';

  @override
  String get cacheLimitTitle => 'Limite du cache local (500 Mo LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Nettoyage automatique actif ; fichiers cloud et galerie conservés.';

  @override
  String get standardModesTitle => 'Modes standard';

  @override
  String get teamJerseyModesTitle => 'Modes maillots d\'équipe';

  @override
  String get aiTeamCardTitle => 'Créez votre équipe avec l\'IA';

  @override
  String get aiTeamCardSubtitle =>
      'Générez un thème personnalisé conforme WCAG pour toute équipe ou style.';

  @override
  String get openAiThemeStudio => 'Ouvrir le Studio de thèmes IA';

  @override
  String get themeDeviceOnlyNote =>
      'Le thème choisi n\'est visible que sur votre appareil sur toutes les pages.';

  @override
  String get wcagProtected => 'Protégé WCAG';

  @override
  String get liveChatPreview => 'Aperçu de discussion en direct';

  @override
  String get previewMsgIncoming => 'Ce nouveau thème est vraiment élégant !';

  @override
  String get previewMsgOutgoing => 'Généré avec l\'IA en 5 secondes.';

  @override
  String get describeTheme => 'Décrivez votre thème';

  @override
  String get describeThemeHint =>
      'Ex. : rayures Liverpool, thème nocturne doux';

  @override
  String get aiGenerateAndApply => 'Générer et appliquer le thème IA';

  @override
  String get pickPhotoBackground => 'Choisir une photo de fond dans la galerie';

  @override
  String get aiThemeApplied => 'Thème IA appliqué avec vérification WCAG.';

  @override
  String get archivedChatsTitle => 'Discussions archivées';

  @override
  String get starredMessagesTitle => 'Messages favoris';

  @override
  String get noArchivedChats => 'Aucune discussion archivée';

  @override
  String get noStarredMessages => 'Aucun message favori';

  @override
  String incomingInvitesTab(int count) {
    return 'Invitations ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Demandes ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'Aucune invitation en attente';

  @override
  String get noPendingInvitesDesc =>
      'Lorsque quelqu\'un vous invite dans un groupe, l\'invitation apparaîtra ici.';

  @override
  String get noPendingRequestsTitle => 'Aucune demande en attente';

  @override
  String get noPendingRequestsDesc =>
      'Les demandes d\'adhésion aux salons que vous gérez apparaissent ici.';

  @override
  String get accept => 'Accepter';

  @override
  String get reject => 'Refuser';

  @override
  String get approve => 'Approuver';

  @override
  String get newChatTitle => 'Nouvelle discussion';

  @override
  String get tabSearchPeople => 'Personnes';

  @override
  String get tabCreateRoom => 'Créer';

  @override
  String get tabJoinCode => 'Code';

  @override
  String get tabDiscover => 'Découvrir';

  @override
  String get searchPeopleHint => 'Rechercher @pseudo, nom ou téléphone...';

  @override
  String get fileVaultTitle => 'Coffre de fichiers';

  @override
  String get tabDocs => 'Docs';

  @override
  String get tabMedia => 'Médias';

  @override
  String get tabLinks => 'Liens';

  @override
  String get threadTitle => 'Fil de discussion';

  @override
  String get threadReplyHint => 'Répondre au fil...';

  @override
  String get tapToStartChat => 'Appuyez pour démarrer la discussion';

  @override
  String daysStreak(int count) {
    return '$count Jours';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Niveau $level • série de $days jours';
  }

  @override
  String get editMessage => 'Modifier le message';

  @override
  String get roomNameHint => 'Nom du salon (ex. Équipe)';

  @override
  String get roomDescHint => 'Courte description (facultatif)';

  @override
  String get createRoomButton => 'Créer un salon';

  @override
  String get inviteCodeHint => 'Ex. : A7K9-M2P4';

  @override
  String get joinRoomButton => 'Rejoindre le salon';

  @override
  String get discoverRoomsHint => 'Rechercher des salons publics...';

  @override
  String get bioHint => 'À propos / Bio';

  @override
  String get phoneHint => 'Téléphone (+33XXXXXXXXX)';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get offOption => 'Désactivé';

  @override
  String get codeCopied => 'Bloc de code copié.';

  @override
  String get sendPoll => 'Envoyer le sondage';

  @override
  String get sendEvent => 'Envoyer l\'événement';

  @override
  String get appTagline => 'Discussion sécurisée & Coffre';

  @override
  String get verifyingSession => 'Vérification de la session sécurisée...';

  @override
  String get membersOnlyNote => 'Réservé aux membres inscrits';

  @override
  String get authSubtitle =>
      'Accès sécurisé aux salons et au coffre de fichiers';

  @override
  String get phoneOptionalHint => 'Téléphone (facultatif)';

  @override
  String get resetLinkSent => 'Lien de réinitialisation envoyé par e-mail.';

  @override
  String get biometricActiveNote => 'Protection biométrique active';

  @override
  String get photoBgApplied => 'Photo appliquée comme arrière-plan.';

  @override
  String get avatarUpdated => 'Photo de profil mise à jour.';

  @override
  String get avatarRemoved => 'Photo de profil supprimée.';

  @override
  String get pickFromGallery => 'Choisir dans la galerie';

  @override
  String get removeAvatar => 'Supprimer la photo de profil';

  @override
  String get openRoom => 'Ouvrir le salon';

  @override
  String inviteAcceptedMsg(String room) {
    return 'Vous avez rejoint « $room » !';
  }

  @override
  String get inviteRejectedMsg => 'Invitation refusée.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user a été accepté dans « $room ».';
  }

  @override
  String get requestRejectedMsg => 'Demande refusée.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) vous a invité';
  }

  @override
  String get publicRoomTitle => 'Salon public';

  @override
  String get publicRoomSubtitle => 'Visible dans Découvrir et les recherches';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get approvalRequiredTitle => 'Approbation requise';

  @override
  String get approvalRequiredSubtitle =>
      'Les nouveaux membres attendent l\'approbation';

  @override
  String get joinWithCodeTitle => 'Rejoindre avec un code d\'invitation';

  @override
  String get noPublicRoomsTitle => 'Aucun salon public dans cette catégorie';

  @override
  String get noPublicRoomsSubtitle =>
      'Créez la première communauté publique depuis Créer.';

  @override
  String get openBtn => 'Ouvrir';

  @override
  String get pendingBtn => 'En attente';

  @override
  String get sendRequestBtn => 'Demander';

  @override
  String get joinBtn => 'Rejoindre';

  @override
  String joinRequestSentMsg(String room) {
    return 'Demande envoyée à « $room ». Vous serez ajouté après validation.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members membres • Niveau $level';
  }

  @override
  String get approvedBadge => 'Sur approbation';

  @override
  String get starredEmptySubtitle =>
      'Appuyez longuement sur un message et choisissez Favori pour le voir ici.';

  @override
  String get firstReplyPrompt => 'Soyez le premier à répondre à ce fil';

  @override
  String get threadEmptySubtitle => 'Fil ciblé';

  @override
  String get threadInputHint => 'Écrire une réponse...';

  @override
  String get onlyStarredTooltip => 'Favoris uniquement';

  @override
  String get undoTooltip => 'Annuler';

  @override
  String get drawOnPhotoTooltip => 'Dessiner sur photo';

  @override
  String get changeBgTooltip => 'Changer la couleur de fond';

  @override
  String get cancelRecordTooltip => 'Annuler l\'enregistrement';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusWorking => 'Au travail';

  @override
  String get statusBreak => 'En pause';

  @override
  String get statusBusy => 'Occupé';

  @override
  String get noOtherOnlineMembers => 'Aucun autre membre en ligne';

  @override
  String get nudgeAction => 'Nudge';

  @override
  String get effectStandard => 'Standard';

  @override
  String get effectConfetti => 'Confettis';

  @override
  String get effectGift => 'Cadeau';

  @override
  String get effectWhisper => 'Chuchotement';

  @override
  String get effectEmphasis => 'Accent';

  @override
  String get spoilerLabel => 'Spoiler';

  @override
  String get silentLabel => 'Silencieux';

  @override
  String get scheduleLabel => 'Planifier';

  @override
  String get pinnedBadge => 'Épinglé';

  @override
  String get editedLabel => 'modifié';

  @override
  String get deletedMessageText => 'Ce message a été supprimé';

  @override
  String threadRepliesLink(int count) {
    return '$count réponses • Voir le fil';
  }

  @override
  String get pickAnyEmojiTitle => 'Choisir un émoji du clavier';

  @override
  String get pickAnyEmojiHint => 'Appuyez sur n\'importe quel émoji...';

  @override
  String get fileLinkNotFound => 'Lien du fichier introuvable.';

  @override
  String downloadingPercent(int percent) {
    return 'Téléchargement... $percent%';
  }

  @override
  String get tapToOpenFile => 'Appuyez pour ouvrir';

  @override
  String get drawingFailed => 'Impossible de charger le dessin';

  @override
  String get drawingShared => 'Dessin partagé';

  @override
  String get startChatPrompt => 'Envoyez le premier message pour commencer';

  @override
  String get announcementOnlyBanner =>
      'Mode annonces • Seuls les admins peuvent écrire';

  @override
  String get pinnedMessageTitle => 'Message épinglé';

  @override
  String get pinnedContentFallback => 'Contenu épinglé';

  @override
  String get replyingFallback => 'Réponse au message';

  @override
  String get viewVotes => 'Voir les votes';

  @override
  String votesCount(int count) {
    return '$count votes';
  }

  @override
  String get rsvpGoing => 'J\'y vais';

  @override
  String get rsvpMaybe => 'Peut-être';

  @override
  String get rsvpNotGoing => 'Absent';

  @override
  String get viewAttendees => 'Voir les participants';

  @override
  String get editGroupInfoTitle => 'Modifier les infos du groupe';

  @override
  String get groupNameLabel => 'Nom du groupe';

  @override
  String get groupDescLabel => 'Description du groupe';

  @override
  String get addBtn => 'Ajouter';

  @override
  String get memberTagHint => 'Ex. : Backend, Designer, Capitaine';

  @override
  String get disappearing7Days => '7 jours';

  @override
  String get disappearing30Days => '30 jours';

  @override
  String get muteOpen => 'Activé';

  @override
  String get muteAlways => 'Toujours muet';

  @override
  String get transferAndLeave => 'Transférer et quitter';

  @override
  String get leaveBtn => 'Quitter';

  @override
  String get roleOwner => 'Fondateur';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Membre';

  @override
  String get vaultEmptyMessage =>
      'Aucun fichier partagé dans ce coffre pour le moment';

  @override
  String get mainMessageLabel => 'Message principal';

  @override
  String mainMessageByAuthor(String author) {
    return 'Message principal • $author';
  }

  @override
  String get themeLightName => 'Clair';

  @override
  String get themeDarkName => 'Sombre';

  @override
  String get themeAmoledName => 'Noir AMOLED';

  @override
  String get aiPromptSample1 => 'Maillot à damier du Barcelone';

  @override
  String get aiPromptSample2 => 'Photo de forêt de pins illuminée la nuit';

  @override
  String get aiPromptSample3 => 'Soirée de Messi au stade';

  @override
  String get aiPromptSample4 => 'Néon cyberpunk à rayures diagonales';

  @override
  String get catAll => 'Tout';

  @override
  String get catGeneral => 'Général';

  @override
  String get catSoftware => 'Logiciel';

  @override
  String get catGaming => 'Jeux';

  @override
  String get catSports => 'Sport';

  @override
  String get catEducation => 'Éducation';

  @override
  String get catMusic => 'Musique';

  @override
  String get catChat => 'Discussion';

  @override
  String get sendOptionsTitle => 'Options d\'envoi personnalisées';

  @override
  String get messageEffectLabel => 'Effet de message';

  @override
  String get spoilerHideTitle => 'Masquer le spoiler';

  @override
  String get spoilerHideSubtitle => 'Le texte reste flouté jusqu\'au toucher';

  @override
  String get silentSendTitle => 'Envoyer en silence';

  @override
  String get silentSendSubtitle => 'Livré sans son de notification';

  @override
  String get addScheduledSend => 'Ajouter un envoi programmé';

  @override
  String scheduledFor(String date) {
    return 'Programmé : $date';
  }

  @override
  String get sendWithThisSetting => 'Envoyer avec ce réglage';

  @override
  String get scheduleAndSend => 'Programmer et envoyer';

  @override
  String get selectLiveStatusTitle => 'Choisir le statut en direct';

  @override
  String nudgeWithStatus(String status) {
    return 'Signaler • $status';
  }

  @override
  String get memberTypingActivity => 'Un membre écrit...';

  @override
  String get memberRecordingVoiceActivity => 'Un membre enregistre un vocal...';

  @override
  String get memberRecordingVideoActivity =>
      'Un membre enregistre une note vidéo...';

  @override
  String get memberUploadingFileActivity => 'Un membre envoie un fichier...';

  @override
  String get filesTabLabel => 'Fichiers';

  @override
  String get messageActionLabel => 'Message';

  @override
  String get aboutLabel => 'À propos';

  @override
  String get personFallback => 'Contact';

  @override
  String get chatRoomFallback => 'Salon de discussion';

  @override
  String streakDaysBadge(int count) {
    return 'Série de $count j';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Niveau $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Visibilité des médias';

  @override
  String get mediaVisibilityDmSubtitle =>
      'Activé, les médias de cette discussion sont enregistrés dans la galerie';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'Activé, les médias de ce salon sont enregistrés dans la galerie';

  @override
  String get archiveChatAction => 'Archiver la discussion';

  @override
  String blockPersonAction(String name) {
    return 'Bloquer $name';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name a été bloqué.';
  }

  @override
  String get blockUserAction => 'Bloquer l\'utilisateur';

  @override
  String get cancelBtn => 'Annuler';

  @override
  String get groupInfoUpdatedMsg => 'Informations du groupe mises à jour.';

  @override
  String get pickGroupPhotoFromGallery =>
      'Choisir la photo du groupe dans la galerie';

  @override
  String get removeGroupPhoto => 'Supprimer la photo du groupe';

  @override
  String get groupPhotoUpdatedMsg => 'Photo du groupe mise à jour.';

  @override
  String get groupPhotoRemovedMsg => 'Photo du groupe supprimée.';

  @override
  String get addMemberToRoomTitle => 'Ajouter un membre au salon';

  @override
  String get searchMinCharsHint =>
      'Saisissez au moins 2 caractères pour rechercher';

  @override
  String groupInviteSentMsg(String name) {
    return 'Invitation envoyée à $name.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name est déjà membre de ce salon.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Étiquette du membre';
  }

  @override
  String get transferAndLeaveGroupTitle => 'Transférer la propriété et quitter';

  @override
  String get leaveGroupTitle => 'Quitter le groupe';

  @override
  String get leaveLastMemberWarning =>
      'Vous êtes le dernier membre. Quitter supprimera ce groupe et ses messages.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Choisissez un nouveau propriétaire avant de quitter :';

  @override
  String get confirmLeaveGroup => 'Voulez-vous vraiment quitter ce groupe ?';

  @override
  String get leaveSilentlyLabel => 'Quitter en silence (sans message système)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Code d\'invitation copié : $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Demandes d\'adhésion en attente ($count)';
  }

  @override
  String get addMemberBtn => 'Ajouter un membre';

  @override
  String memberRemovedMsg(String name) {
    return '$name retiré du salon.';
  }

  @override
  String get editPersonTagAction => 'Modifier l\'étiquette';

  @override
  String get removeAdminAction => 'Retirer le rôle d\'admin';

  @override
  String get makeAdminAction => 'Nommer administrateur';

  @override
  String get removeFromRoomAction => 'Retirer du salon';

  @override
  String get publicRoomToggleTitle => 'Salon public';

  @override
  String get publicRoomToggleSubtitle =>
      'Visible dans Découvrir ; si désactivé, accès par code uniquement';

  @override
  String get joinApprovalToggleTitle => 'Approbation d\'adhésion';

  @override
  String get joinApprovalToggleSubtitle =>
      'Les utilisateurs avec code attendent l\'approbation';

  @override
  String get threadsToggleTitle => 'Fils de discussion';

  @override
  String get threadsToggleSubtitle =>
      'Activé, les membres peuvent lancer des fils sous les messages';

  @override
  String get announcementModeSubtitle =>
      'Seuls le propriétaire et les admins peuvent écrire';

  @override
  String get disappearingMessagesTitle => 'Messages éphémères';

  @override
  String get disappearingMessagesSubtitle =>
      'Les nouveaux messages disparaissent après le délai choisi';

  @override
  String get disappearing24Hours => '24 heures';

  @override
  String get roomNotificationsTitle => 'Notifications du salon';

  @override
  String get roomNotificationsSubtitle =>
      'Couper temporairement ou définitivement les notifications';

  @override
  String get mute8Hours => 'Muet 8 heures';

  @override
  String get mute1Week => 'Muet 1 semaine';

  @override
  String get transferOwnershipAndLeave => 'Transférer la propriété et quitter';

  @override
  String get deleteGroupForEveryone => 'Supprimer le groupe pour tous';

  @override
  String get deleteGroupConfirmTitle => 'Supprimer définitivement le groupe ?';

  @override
  String get deleteGroupConfirmBody =>
      'Ce groupe et tous ses messages seront supprimés pour tous.';

  @override
  String get nudgeReceivedMsg => 'Un membre du salon vous a signalé !';

  @override
  String get messageScheduledMsg => 'Message programmé pour l\'heure choisie.';

  @override
  String get reminderSet1HourMsg => 'Rappel défini dans 1 heure.';

  @override
  String get messageUnpinnedMsg => 'Message désépinglé.';

  @override
  String get messageAddedToStarredMsg => 'Message ajouté aux Favoris.';

  @override
  String forwardedPrefix(String text) {
    return 'Transféré : $text';
  }

  @override
  String get mediaFallbackLabel => 'Média';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Message transféré vers « $room ».';
  }

  @override
  String get nudgeSentMsg => 'Signal envoyé.';

  @override
  String get brushPen => 'Stylo';

  @override
  String get brushNeon => 'Néon';

  @override
  String get brushHighlighter => 'Surligneur';

  @override
  String get brushEraser => 'Gomme';

  @override
  String get sendBtn => 'Envoyer';

  @override
  String get pausedLabel => 'En pause';

  @override
  String get noCameraAvailable => 'Aucune caméra disponible sur cet appareil.';

  @override
  String cameraInitFailed(String error) {
    return 'Échec du démarrage de la caméra : $error';
  }

  @override
  String get viewOnceBadge => 'Vue unique';

  @override
  String get screenshotProtectionActive =>
      'Protection contre les captures active';

  @override
  String get fullscreenMediaPreview => 'Aperçu plein écran';

  @override
  String get pollResultsTitle => 'Résultats du sondage';

  @override
  String get noVotesYet => 'Aucun vote pour l\'instant';

  @override
  String get selectOneOrMore => 'Sélectionnez une ou plusieurs options';

  @override
  String get selectSingleOption => 'Sélectionnez une option';

  @override
  String get eventResponsesTitle => 'Réponses à l\'événement';

  @override
  String get createPollTitle => 'Créer un sondage';

  @override
  String get optionsLabel => 'Options';

  @override
  String optionNumberHint(int num) {
    return '+ Option $num';
  }

  @override
  String get allowMultipleAnswers => 'Autoriser plusieurs réponses';

  @override
  String get createEventTitle => 'Créer un événement';

  @override
  String get eventNameHint => 'Nom de l\'événement';

  @override
  String get descriptionOptionalHint => 'Description (facultatif)';

  @override
  String get locationOrVenueHint => 'Lieu ou adresse';

  @override
  String get messageActionsSemantic => 'Actions du message';

  @override
  String get mediaOrFileMessage => 'Message média / fichier';

  @override
  String get mediaOrSpecialMessage => 'Média / Message spécial';

  @override
  String operationFailed(String error) {
    return 'Échec de l\'opération : $error';
  }

  @override
  String get resetPasswordHint =>
      'Entrez votre e-mail et nous enverrons un lien de réinitialisation.';

  @override
  String get userFallback => 'Utilisateur';

  @override
  String memberAddedMsg(String name) {
    return '$name ajouté au salon.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Code d\'invitation : $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name accepté dans le salon.';
  }

  @override
  String get roomCategoryLabel => 'Catégorie du salon';

  @override
  String get announcementModeTitle => 'Mode annonces';

  @override
  String get drawingLabel => 'Dessin';

  @override
  String get voiceMessageLabel => 'Message vocal';

  @override
  String get videoNoteLabel => 'Note vidéo';

  @override
  String get fileLabel => 'Fichier';

  @override
  String get newMessageLabel => 'Nouveau message';

  @override
  String get selfChatSubtitle =>
      'Espace privé pour vos notes, fichiers et médias';

  @override
  String get galleryPhotoVideoTitle => 'Galerie (Photo & Vidéo)';

  @override
  String get galleryPhotoVideoSubtitle =>
      'Choisir une photo ou vidéo sur votre téléphone';

  @override
  String get cameraCaptureTitle => 'Caméra';

  @override
  String get cameraCaptureSubtitle =>
      'Prendre une photo ou enregistrer une vidéo';

  @override
  String get mediaPreviewTitle => 'Envoyer un média';

  @override
  String get captionHint => 'Ajouter une légende ou note (facultatif)...';

  @override
  String get viewOnceSubtitle =>
      'Disparaît après ouverture par le destinataire';

  @override
  String get viewOncePhotoLabel => 'Vue unique • Photo';

  @override
  String get viewOnceVideoLabel => 'Vue unique • Vidéo';

  @override
  String get viewOnceOpenedLabel => 'Ouvert';

  @override
  String get photoLabel => 'Photo';

  @override
  String get videoLabel => 'Vidéo';

  @override
  String get saveToGalleryTooltip => 'Enregistrer dans la galerie';

  @override
  String get savedToGalleryMsg => 'Enregistré dans la galerie.';

  @override
  String get aiSourceLabel => 'Source de l\'image';

  @override
  String get aiSourceAuto => 'Auto';

  @override
  String get aiSourceWeb => 'Trouver en ligne';

  @override
  String get aiSourceAi => 'Générer par IA';

  @override
  String get aiBadgeWebFound => 'Trouvé en ligne';

  @override
  String get aiBadgeAiGenerated => 'Généré par IA';

  @override
  String get confirmLogoutTitle => 'Se déconnecter ?';

  @override
  String get confirmLogoutBody =>
      'Votre session sera fermée et le cache local effacé.';

  @override
  String get confirmDeleteMsgTitle => 'Supprimer le message ?';

  @override
  String get confirmDeleteMsgBody =>
      'Ce message sera définitivement supprimé pour tout le monde.';

  @override
  String confirmBlockUserBody(String name) {
    return '$name sera bloqué. Vous ne recevrez plus ses messages.';
  }

  @override
  String get confirmRemoveMemberTitle => 'Retirer le membre ?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name sera retiré de ce salon.';
  }

  @override
  String get confirmAdminChangeTitle => 'Modifier le rôle ?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name deviendra administrateur du salon.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return 'Le rôle d\'administrateur de $name sera retiré.';
  }

  @override
  String get confirmRemovePhotoTitle => 'Supprimer la photo ?';

  @override
  String get confirmRemovePhotoBody => 'La photo actuelle sera supprimée.';

  @override
  String get confirmArchiveTitle => 'Archiver la discussion ?';

  @override
  String get confirmArchiveBody =>
      'Cette discussion sera déplacée dans les archives.';

  @override
  String get confirmAiQuotaTitle => 'Utiliser le quota quotidien ?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'Cette action utilise 1 crédit quotidien (restant : $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Limite quotidienne atteinte • Réouverture dans $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Crédits quotidiens restants : $remaining/5';
  }

  @override
  String get confirmBtn => 'Confirmer';

  @override
  String get deleteBtn => 'Supprimer';

  @override
  String get unarchiveChatAction => 'Désarchiver la discussion';

  @override
  String get confirmUnarchiveTitle => 'Désarchiver la discussion ?';

  @override
  String get confirmUnarchiveBody =>
      'Cette discussion retournera dans votre liste principale.';

  @override
  String get chatUnarchivedMsg => 'Discussion désarchivée.';

  @override
  String get unblockUserAction => 'Débloquer l\'utilisateur';

  @override
  String unblockPersonAction(String name) {
    return 'Débloquer $name';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return '$name sera débloqué(e). Vous pourrez à nouveau discuter.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name a été débloqué(e).';
  }

  @override
  String get blockedUsersTitle => 'Utilisateurs bloqués';

  @override
  String get blockedUsersSubtitle => 'Afficher ou débloquer des contacts';

  @override
  String get noBlockedUsers => 'Aucun utilisateur bloqué.';

  @override
  String get chooseDeleteOptionTitle => 'Supprimer le message';

  @override
  String get deleteForMeAction => 'Supprimer pour moi';

  @override
  String get deleteForEveryoneAction => 'Supprimer pour tout le monde';

  @override
  String get confirmDeleteForMeTitle => 'Supprimer pour vous ?';

  @override
  String get confirmDeleteForMeBody =>
      'Ce message sera supprimé uniquement pour vous. Les autres le verront toujours.';
}
