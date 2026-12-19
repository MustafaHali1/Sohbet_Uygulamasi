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
}
