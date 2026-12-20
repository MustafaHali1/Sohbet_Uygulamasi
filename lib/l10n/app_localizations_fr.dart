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
  String get savedMessages => 'Messages enregistrés';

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
}
