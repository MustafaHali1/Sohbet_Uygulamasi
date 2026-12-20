// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class UygulamaMetinleriEs extends UygulamaMetinleri {
  UygulamaMetinleriEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Chat';

  @override
  String get tabChats => 'Chats';

  @override
  String get tabStarred => 'Destacados';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get send => 'Enviar';

  @override
  String get close => 'Cerrar';

  @override
  String get ok => 'Aceptar';

  @override
  String get search => 'Buscar';

  @override
  String get loading => 'Cargando...';

  @override
  String get authLogin => 'Iniciar sesión';

  @override
  String get authRegister => 'Registrarse';

  @override
  String get authEmail => 'Correo electrónico';

  @override
  String get authPassword => 'Contraseña';

  @override
  String get authUsername => 'Nombre de usuario';

  @override
  String get authDisplayName => 'Nombre visible';

  @override
  String get authForgotPassword => 'Olvidé mi contraseña';

  @override
  String get authResetPasswordTitle => 'Restablecer contraseña';

  @override
  String get lockTitle => 'Aplicación bloqueada';

  @override
  String get lockSubtitle => 'Usa la autenticación biométrica para continuar';

  @override
  String get lockUnlockButton => 'Desbloquear';

  @override
  String get chatsTitle => 'Chats';

  @override
  String get filterAll => 'Todos';

  @override
  String get filterUnread => 'No leídos';

  @override
  String get filterGroups => 'Grupos';

  @override
  String get filterPeople => 'Personas';

  @override
  String get savedMessages => 'Mensajes guardados';

  @override
  String get archive => 'Archivo';

  @override
  String get emptyChatsTitle => 'Aún no tienes chats activos';

  @override
  String get emptyChatsSubtitle =>
      'Pulsa + arriba a la derecha para crear una sala, unirte con código o buscar a alguien.';

  @override
  String get newChatOrRoom => 'Nuevo chat / sala';

  @override
  String get requestsAndInvites => 'Solicitudes e invitaciones';

  @override
  String get onlineStatus => 'En línea';

  @override
  String get yesterday => 'Ayer';

  @override
  String get today => 'Hoy';

  @override
  String get messageHint => 'Escribe un mensaje... (```código``` o *negrita*)';

  @override
  String get reply => 'Responder';

  @override
  String get thread => 'Hilo';

  @override
  String get remindMe => 'Recordar en 1h';

  @override
  String get star => 'Destacar';

  @override
  String get pin => 'Fijar';

  @override
  String get unpin => 'Desfijar';

  @override
  String get forward => 'Reenviar';

  @override
  String get messageInfo => 'Info. del mensaje';

  @override
  String readByCount(int count) {
    return 'Leído por ($count)';
  }

  @override
  String deliveredToCount(int count) {
    return 'Entregado a ($count)';
  }

  @override
  String pendingDeliveryCount(int count) {
    return 'Aún no entregado ($count)';
  }

  @override
  String get noDeliveryInfoYet => 'Aún no hay información de entrega.';

  @override
  String get someoneNudgedYou => '¡Un miembro de la sala te dio un toque!';

  @override
  String get nudgeSent => 'Toque enviado.';

  @override
  String get addContentToRoom => 'Añadir a la sala';

  @override
  String get uploadFileTitle => 'Subir archivo (500 MB)';

  @override
  String get uploadFileSubtitle =>
      'Comparte PDF, ZIP, APK, código o multimedia';

  @override
  String get pollTitle => 'Encuesta';

  @override
  String get pollSubtitle =>
      'Encuesta estilo WhatsApp de opción única o múltiple';

  @override
  String get eventTitle => 'Evento';

  @override
  String get eventSubtitle => 'Tarjeta de fecha, ubicación y asistencia';

  @override
  String get drawingTitle => 'Pizarra de dibujo';

  @override
  String get drawingSubtitle => 'Pinceles y neón estilo Instagram';

  @override
  String get roomInfoTitle => 'Info. de la sala';

  @override
  String membersCount(int count) {
    return 'Miembros ($count)';
  }

  @override
  String get mediaVisibility => 'Visibilidad de medios de la sala';

  @override
  String get leaveRoom => 'Salir de la sala';

  @override
  String get deleteRoom => 'Eliminar sala';

  @override
  String get accountAndPrivacy => 'Cuenta y privacidad';

  @override
  String get accountAndPrivacySubtitle =>
      'Visibilidad del teléfono, última vez, doble check azul, punto verde';

  @override
  String get appearanceAndThemes => 'Apariencia y modos de camiseta';

  @override
  String get appearanceAndThemesSubtitle =>
      'Claro, Oscuro, AMOLED y 6 modos de equipos';

  @override
  String get aiThemeStudio => 'Estudio de temas IA';

  @override
  String get aiThemeStudioSubtitle =>
      'Genera cualquier tema o estilo al instante con IA';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get notificationsSubtitle =>
      'Mensajes, menciones, reacciones, invitaciones y privacidad';

  @override
  String get storageAndSecurity => 'Almacenamiento y seguridad';

  @override
  String get storageAndSecuritySubtitle =>
      'Limpieza de caché, pantalla de bloqueo y biometría';

  @override
  String get appLanguage => 'Idioma de la app';

  @override
  String get phoneLanguage => 'Idioma del teléfono';

  @override
  String get phoneLanguageDesc =>
      'Sigue automáticamente el idioma del dispositivo';

  @override
  String get languageChanged => 'Idioma de la app actualizado.';

  @override
  String get readReceiptsTitle => 'Confirmación de lectura (doble check azul)';

  @override
  String get onlineDotTitle => 'Estado en línea (punto verde)';

  @override
  String get onlineDotSubtitle =>
      'Si se desactiva, nadie verá el punto verde al abrir la app';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get settingsSaved => 'Perfil y ajustes de privacidad guardados.';

  @override
  String get safeLogout => 'Cerrar sesión seguro';

  @override
  String get safeLogoutSubtitle =>
      'Se limpiará la caché local y el token de notificaciones';

  @override
  String get phoneVisibilityTitle => 'Visibilidad del número de teléfono';

  @override
  String get phoneVisibilitySubtitle =>
      '¿Quién puede ver tu número de teléfono?';

  @override
  String get visibilityEveryone => 'Todos';

  @override
  String get visibilitySharedRooms => 'Salas compartidas';

  @override
  String get visibilityNobody => 'Nadie';

  @override
  String get groupAddPolicyTitle => '¿Quién puede añadirte a grupos?';

  @override
  String get groupAddPolicySubtitle =>
      '¿Qué pasa cuando alguien intenta añadirte a un grupo?';

  @override
  String get policyApprovalRequired => 'Pedir permiso primero';

  @override
  String get policyEveryone => 'Todos pueden añadir';

  @override
  String get notifSettingsTitle => 'Ajustes de notificaciones';

  @override
  String get notifDirectTitle => 'Mensajes directos';

  @override
  String get notifDirectSubtitle => 'Notificaciones de chats privados';

  @override
  String get notifGroupTitle => 'Mensajes de grupo e hilos';

  @override
  String get notifGroupSubtitle => 'Chats grupales y respuestas en hilos';

  @override
  String get notifMentionsTitle => '@Menciones y toques';

  @override
  String get notifMentionsSubtitle =>
      'Cuando alguien te menciona o te da un toque';

  @override
  String get notifReactionsTitle => 'Reacciones con emoji';

  @override
  String get notifReactionsSubtitle => 'Cuando alguien reacciona a tu mensaje';

  @override
  String get notifInvitesTitle => 'Invitaciones y solicitudes de grupo';

  @override
  String get notifInvitesSubtitle =>
      'Nuevas invitaciones, solicitudes y aprobaciones';

  @override
  String get notifRemindersTitle => 'Recordatorios (Recordarme)';

  @override
  String get notifRemindersSubtitle =>
      'Cuando llega la hora de un recordatorio';

  @override
  String get notifOverrideMuteTitle =>
      'Notificar @menciones en salas silenciadas';

  @override
  String get notifOverrideMuteSubtitle =>
      'Recibir alertas de @menciones incluso si la sala está silenciada';

  @override
  String get hideLockscreenTitle =>
      'Ocultar vista previa en pantalla de bloqueo';

  @override
  String get hideLockscreenSubtitle =>
      'Las notificaciones solo muestran \"Nueva notificación\"';

  @override
  String get notifSoundTitle => 'Sonido y vibración';

  @override
  String get notifSoundSubtitle =>
      'Al desactivarlo, las notificaciones llegan en silencio';

  @override
  String get notifSaveButton => 'Guardar ajustes de notificaciones';

  @override
  String get notifSaved => 'Ajustes de notificaciones guardados.';

  @override
  String get notifSaveFailed => 'No se pudieron guardar los ajustes.';

  @override
  String get biometricLockTitle => 'Bloqueo biométrico de la app';

  @override
  String get biometricLockSubtitle =>
      'Solicita huella o PIN del dispositivo al reabrir la app';

  @override
  String get biometricEnabled => 'Bloqueo biométrico activado.';

  @override
  String get biometricDisabled => 'Bloqueo biométrico desactivado.';

  @override
  String get biometricFailed =>
      'Verificación biométrica cancelada o sin bloqueo de pantalla configurado.';

  @override
  String get cacheLimitTitle => 'Límite de caché local (500 MB LRU)';

  @override
  String get cacheLimitSubtitle =>
      'Limpieza automática activa; se conservan los archivos de la nube y galería.';

  @override
  String get standardModesTitle => 'Modos estándar';

  @override
  String get teamJerseyModesTitle => 'Modos de camiseta de equipos';

  @override
  String get aiTeamCardTitle => 'Crea tu equipo con IA';

  @override
  String get aiTeamCardSubtitle =>
      'Genera un tema personalizado con contraste WCAG para cualquier equipo o estilo.';

  @override
  String get openAiThemeStudio => 'Abrir Estudio de temas IA';

  @override
  String get themeDeviceOnlyNote =>
      'El tema elegido solo se muestra en tu dispositivo en todas las páginas.';

  @override
  String get wcagProtected => 'Protegido WCAG';

  @override
  String get liveChatPreview => 'Vista previa del chat en vivo';

  @override
  String get previewMsgIncoming => '¡Este nuevo tema se ve genial!';

  @override
  String get previewMsgOutgoing => 'Generado con IA en 5 segundos.';

  @override
  String get describeTheme => 'Describe tu tema';

  @override
  String get describeThemeHint =>
      'Ej: Camiseta a rayas del Liverpool, tema nocturno suave';

  @override
  String get aiGenerateAndApply => 'Generar y aplicar tema IA';

  @override
  String get pickPhotoBackground => 'Elegir foto de fondo de la galería';

  @override
  String get aiThemeApplied => 'Tema IA aplicado con verificación WCAG.';

  @override
  String get archivedChatsTitle => 'Chats archivados';

  @override
  String get starredMessagesTitle => 'Mensajes destacados';

  @override
  String get noArchivedChats => 'No hay chats archivados';

  @override
  String get noStarredMessages => 'No hay mensajes destacados';

  @override
  String incomingInvitesTab(int count) {
    return 'Invitaciones ($count)';
  }

  @override
  String roomRequestsTab(int count) {
    return 'Solicitudes ($count)';
  }

  @override
  String get noPendingInvitesTitle => 'Sin invitaciones pendientes';

  @override
  String get noPendingInvitesDesc =>
      'Cuando alguien te invite a un grupo, aparecerá aquí para tu aprobación.';

  @override
  String get noPendingRequestsTitle => 'Sin solicitudes pendientes';

  @override
  String get noPendingRequestsDesc =>
      'Las solicitudes para las salas que administras aparecen aquí.';

  @override
  String get accept => 'Aceptar';

  @override
  String get reject => 'Rechazar';

  @override
  String get approve => 'Aprobar';

  @override
  String get newChatTitle => 'Nuevo chat';

  @override
  String get tabSearchPeople => 'Personas';

  @override
  String get tabCreateRoom => 'Crear';

  @override
  String get tabJoinCode => 'Código';

  @override
  String get tabDiscover => 'Explorar';

  @override
  String get searchPeopleHint => 'Buscar @usuario, nombre o teléfono...';

  @override
  String get fileVaultTitle => 'Bóveda de archivos';

  @override
  String get tabDocs => 'Docs';

  @override
  String get tabMedia => 'Medios';

  @override
  String get tabLinks => 'Enlaces';

  @override
  String get threadTitle => 'Hilo';

  @override
  String get threadReplyHint => 'Responder al hilo...';

  @override
  String get tapToStartChat => 'Toca para empezar a chatear';

  @override
  String daysStreak(int count) {
    return '$count Días';
  }

  @override
  String levelAndStreak(int level, int days) {
    return 'Nivel $level • racha de $days días';
  }

  @override
  String get editMessage => 'Editar mensaje';

  @override
  String get roomNameHint => 'Nombre de la sala (ej. Equipo)';

  @override
  String get roomDescHint => 'Descripción corta (opcional)';

  @override
  String get createRoomButton => 'Crear sala de chat';

  @override
  String get inviteCodeHint => 'Ej: A7K9-M2P4';

  @override
  String get joinRoomButton => 'Unirse a la sala';

  @override
  String get discoverRoomsHint => 'Buscar salas públicas...';

  @override
  String get bioHint => 'Acerca de / Biografía';

  @override
  String get phoneHint => 'Teléfono (+34XXXXXXXXX)';

  @override
  String get sendResetLink => 'Enviar enlace';

  @override
  String get offOption => 'Desactivado';

  @override
  String get codeCopied => 'Bloque de código copiado.';

  @override
  String get sendPoll => 'Enviar encuesta';

  @override
  String get sendEvent => 'Enviar evento';
}
