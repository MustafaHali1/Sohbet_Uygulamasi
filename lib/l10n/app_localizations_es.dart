// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class UygulamaMetinleriEs extends UygulamaMetinleri {
  UygulamaMetinleriEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Direct';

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
  String get savedMessages => 'Notas personales';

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

  @override
  String get appTagline => 'Chat seguro y bóveda de archivos';

  @override
  String get verifyingSession => 'Verificando sesión segura...';

  @override
  String get membersOnlyNote => 'Solo para miembros registrados';

  @override
  String get authSubtitle => 'Acceso seguro a salas y bóveda de archivos';

  @override
  String get phoneOptionalHint => 'Teléfono (opcional)';

  @override
  String get resetLinkSent => 'Enlace de restablecimiento enviado a tu correo.';

  @override
  String get biometricActiveNote => 'Protección biométrica activa';

  @override
  String get photoBgApplied => 'Foto aplicada como fondo de la app.';

  @override
  String get avatarUpdated => 'Foto de perfil actualizada.';

  @override
  String get avatarRemoved => 'Foto de perfil eliminada.';

  @override
  String get pickFromGallery => 'Elegir foto de la galería';

  @override
  String get removeAvatar => 'Eliminar foto de perfil';

  @override
  String get openRoom => 'Abrir sala';

  @override
  String inviteAcceptedMsg(String room) {
    return '¡Te uniste a \"$room\"!';
  }

  @override
  String get inviteRejectedMsg => 'Invitación rechazada.';

  @override
  String requestApprovedMsg(String user, String room) {
    return '$user fue aceptado en \"$room\".';
  }

  @override
  String get requestRejectedMsg => 'Solicitud rechazada.';

  @override
  String invitedYouMsg(String name, String username) {
    return '$name (@$username) te invitó';
  }

  @override
  String get publicRoomTitle => 'Sala pública';

  @override
  String get publicRoomSubtitle =>
      'Visible en Explorar y resultados de búsqueda';

  @override
  String get categoryLabel => 'Categoría';

  @override
  String get approvalRequiredTitle => 'Aprobación requerida';

  @override
  String get approvalRequiredSubtitle =>
      'Los nuevos miembros esperan aprobación';

  @override
  String get joinWithCodeTitle => 'Unirse con código de invitación';

  @override
  String get noPublicRoomsTitle => 'No hay salas públicas en esta categoría';

  @override
  String get noPublicRoomsSubtitle =>
      'Crea la primera comunidad pública desde Crear.';

  @override
  String get openBtn => 'Abrir';

  @override
  String get pendingBtn => 'Pendiente';

  @override
  String get sendRequestBtn => 'Solicitar';

  @override
  String get joinBtn => 'Unirse';

  @override
  String joinRequestSentMsg(String room) {
    return 'Solicitud enviada a \"$room\". Se te añadirá al aprobarse.';
  }

  @override
  String publicRoomMeta(int members, int level) {
    return '$members miembros • Nivel $level';
  }

  @override
  String get approvedBadge => 'Con aprobación';

  @override
  String get starredEmptySubtitle =>
      'Mantén pulsado un mensaje y elige Destacar para verlo aquí.';

  @override
  String get firstReplyPrompt => 'Sé el primero en responder a este hilo';

  @override
  String get threadEmptySubtitle => 'Hilo enfocado';

  @override
  String get threadInputHint => 'Escribe una respuesta...';

  @override
  String get onlyStarredTooltip => 'Solo destacados';

  @override
  String get undoTooltip => 'Deshacer';

  @override
  String get drawOnPhotoTooltip => 'Dibujar sobre foto';

  @override
  String get changeBgTooltip => 'Cambiar color de fondo';

  @override
  String get cancelRecordTooltip => 'Cancelar grabación';

  @override
  String get statusAvailable => 'Disponible';

  @override
  String get statusWorking => 'Trabajando';

  @override
  String get statusBreak => 'En pausa';

  @override
  String get statusBusy => 'Ocupado';

  @override
  String get noOtherOnlineMembers => 'No hay otros miembros en línea';

  @override
  String get nudgeAction => 'Toque';

  @override
  String get effectStandard => 'Estándar';

  @override
  String get effectConfetti => 'Confeti';

  @override
  String get effectGift => 'Regalo';

  @override
  String get effectWhisper => 'Susurro';

  @override
  String get effectEmphasis => 'Énfasis';

  @override
  String get spoilerLabel => 'Spoiler';

  @override
  String get silentLabel => 'Silencioso';

  @override
  String get scheduleLabel => 'Programar';

  @override
  String get pinnedBadge => 'Fijado';

  @override
  String get editedLabel => 'editado';

  @override
  String get deletedMessageText => 'Este mensaje fue eliminado';

  @override
  String threadRepliesLink(int count) {
    return '$count respuestas • Ver hilo';
  }

  @override
  String get pickAnyEmojiTitle => 'Elige cualquier emoji del teclado';

  @override
  String get pickAnyEmojiHint => 'Pulsa cualquier emoji en tu teclado...';

  @override
  String get fileLinkNotFound => 'Enlace del archivo no encontrado.';

  @override
  String downloadingPercent(int percent) {
    return 'Descargando... $percent%';
  }

  @override
  String get tapToOpenFile => 'Toca para abrir';

  @override
  String get drawingFailed => 'No se pudo cargar el dibujo';

  @override
  String get drawingShared => 'Dibujo compartido';

  @override
  String get startChatPrompt => 'Envía el primer mensaje para empezar';

  @override
  String get announcementOnlyBanner =>
      'Modo solo anuncios • Solo administradores escriben';

  @override
  String get pinnedMessageTitle => 'Mensaje fijado';

  @override
  String get pinnedContentFallback => 'Contenido fijado';

  @override
  String get replyingFallback => 'Respondiendo al mensaje';

  @override
  String get viewVotes => 'Ver votos';

  @override
  String votesCount(int count) {
    return '$count votos';
  }

  @override
  String get rsvpGoing => 'Asistiré';

  @override
  String get rsvpMaybe => 'Quizás';

  @override
  String get rsvpNotGoing => 'No asistiré';

  @override
  String get viewAttendees => 'Ver asistentes';

  @override
  String get editGroupInfoTitle => 'Editar info del grupo';

  @override
  String get groupNameLabel => 'Nombre del grupo';

  @override
  String get groupDescLabel => 'Descripción del grupo';

  @override
  String get addBtn => 'Añadir';

  @override
  String get memberTagHint => 'Ej: Backend, Diseñador, Capitán';

  @override
  String get disappearing7Days => '7 días';

  @override
  String get disappearing30Days => '30 días';

  @override
  String get muteOpen => 'Activado';

  @override
  String get muteAlways => 'Siempre silenciado';

  @override
  String get transferAndLeave => 'Transferir y salir';

  @override
  String get leaveBtn => 'Salir';

  @override
  String get roleOwner => 'Fundador';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleMember => 'Miembro';

  @override
  String get vaultEmptyMessage =>
      'Aún no hay archivos compartidos en esta bóveda';

  @override
  String get mainMessageLabel => 'Mensaje principal';

  @override
  String mainMessageByAuthor(String author) {
    return 'Mensaje principal • $author';
  }

  @override
  String get themeLightName => 'Claro';

  @override
  String get themeDarkName => 'Oscuro';

  @override
  String get themeAmoledName => 'Negro AMOLED';

  @override
  String get aiPromptSample1 => 'Camiseta a cuadros del Barcelona';

  @override
  String get aiPromptSample2 => 'Foto de bosque de pinos iluminado de noche';

  @override
  String get aiPromptSample3 => 'Noche de Messi en el estadio';

  @override
  String get aiPromptSample4 => 'Neón ciberpunk con rayas diagonales';

  @override
  String get catAll => 'Todo';

  @override
  String get catGeneral => 'General';

  @override
  String get catSoftware => 'Software';

  @override
  String get catGaming => 'Juegos';

  @override
  String get catSports => 'Deportes';

  @override
  String get catEducation => 'Educación';

  @override
  String get catMusic => 'Música';

  @override
  String get catChat => 'Chat';

  @override
  String get sendOptionsTitle => 'Opciones de envío personalizadas';

  @override
  String get messageEffectLabel => 'Efecto de mensaje';

  @override
  String get spoilerHideTitle => 'Ocultar spoiler';

  @override
  String get spoilerHideSubtitle => 'El texto se ve borroso hasta tocarlo';

  @override
  String get silentSendTitle => 'Enviar en silencio';

  @override
  String get silentSendSubtitle => 'Se entrega sin sonido de notificación';

  @override
  String get addScheduledSend => 'Añadir envío programado';

  @override
  String scheduledFor(String date) {
    return 'Programado: $date';
  }

  @override
  String get sendWithThisSetting => 'Enviar con esta configuración';

  @override
  String get scheduleAndSend => 'Programar y enviar';

  @override
  String get selectLiveStatusTitle => 'Seleccionar estado en vivo';

  @override
  String nudgeWithStatus(String status) {
    return 'Toque • $status';
  }

  @override
  String get memberTypingActivity => 'Un miembro está escribiendo...';

  @override
  String get memberRecordingVoiceActivity =>
      'Un miembro está grabando audio...';

  @override
  String get memberRecordingVideoActivity =>
      'Un miembro está grabando videonota...';

  @override
  String get memberUploadingFileActivity =>
      'Un miembro está subiendo un archivo...';

  @override
  String get filesTabLabel => 'Archivos';

  @override
  String get messageActionLabel => 'Mensaje';

  @override
  String get aboutLabel => 'Acerca de';

  @override
  String get personFallback => 'Contacto';

  @override
  String get chatRoomFallback => 'Sala de chat';

  @override
  String streakDaysBadge(int count) {
    return 'Racha de $count días';
  }

  @override
  String levelXpBadge(int level, int xp) {
    return 'Nivel $level • $xp XP';
  }

  @override
  String get mediaVisibilityTitle => 'Visibilidad de archivos';

  @override
  String get mediaVisibilityDmSubtitle =>
      'Cuando está activo, los medios de este chat se guardan en la galería';

  @override
  String get mediaVisibilityRoomSubtitle =>
      'Cuando está activo, los medios de esta sala se guardan en la galería';

  @override
  String get archiveChatAction => 'Archivar chat';

  @override
  String blockPersonAction(String name) {
    return 'Bloquear a $name';
  }

  @override
  String personBlockedMsg(String name) {
    return '$name ha sido bloqueado.';
  }

  @override
  String get blockUserAction => 'Bloquear usuario';

  @override
  String get cancelBtn => 'Cancelar';

  @override
  String get groupInfoUpdatedMsg => 'Información del grupo actualizada.';

  @override
  String get pickGroupPhotoFromGallery => 'Elegir foto del grupo de la galería';

  @override
  String get removeGroupPhoto => 'Eliminar foto del grupo';

  @override
  String get groupPhotoUpdatedMsg => 'Foto del grupo actualizada.';

  @override
  String get groupPhotoRemovedMsg => 'Foto del grupo eliminada.';

  @override
  String get addMemberToRoomTitle => 'Añadir miembro a la sala';

  @override
  String get searchMinCharsHint => 'Escribe al menos 2 caracteres para buscar';

  @override
  String groupInviteSentMsg(String name) {
    return 'Invitación enviada a $name.';
  }

  @override
  String alreadyRoomMemberMsg(String name) {
    return '$name ya es miembro de esta sala.';
  }

  @override
  String personTagTitle(String name) {
    return '$name — Etiqueta de miembro';
  }

  @override
  String get transferAndLeaveGroupTitle => 'Transferir propiedad y salir';

  @override
  String get leaveGroupTitle => 'Salir del grupo';

  @override
  String get leaveLastMemberWarning =>
      'Eres el último miembro. Al salir se eliminará este grupo y sus mensajes.';

  @override
  String get selectNewOwnerBeforeLeave =>
      'Selecciona un nuevo propietario antes de salir:';

  @override
  String get confirmLeaveGroup => '¿Seguro que quieres salir de este grupo?';

  @override
  String get leaveSilentlyLabel =>
      'Salir en silencio (sin mensaje del sistema)';

  @override
  String inviteCodeCopiedMsg(String code) {
    return 'Código de invitación copiado: $code';
  }

  @override
  String pendingJoinRequestsTitle(int count) {
    return 'Solicitudes pendientes ($count)';
  }

  @override
  String get addMemberBtn => 'Añadir miembro';

  @override
  String memberRemovedMsg(String name) {
    return '$name eliminado de la sala.';
  }

  @override
  String get editPersonTagAction => 'Editar etiqueta';

  @override
  String get removeAdminAction => 'Quitar administrador';

  @override
  String get makeAdminAction => 'Hacer administrador';

  @override
  String get removeFromRoomAction => 'Sacar de la sala';

  @override
  String get publicRoomToggleTitle => 'Sala pública';

  @override
  String get publicRoomToggleSubtitle =>
      'Visible en Descubrir; si está desactivado, solo con código';

  @override
  String get joinApprovalToggleTitle => 'Aprobación para unirse';

  @override
  String get joinApprovalToggleSubtitle =>
      'Quienes ingresen el código esperan aprobación del admin';

  @override
  String get threadsToggleTitle => 'Hilos secundarios';

  @override
  String get threadsToggleSubtitle =>
      'Cuando está activo, los miembros pueden iniciar hilos';

  @override
  String get announcementModeSubtitle =>
      'Solo propietario y administradores pueden escribir';

  @override
  String get disappearingMessagesTitle => 'Mensajes temporales';

  @override
  String get disappearingMessagesSubtitle =>
      'Los nuevos mensajes se borran tras el tiempo elegido';

  @override
  String get disappearing24Hours => '24 horas';

  @override
  String get roomNotificationsTitle => 'Notificaciones de la sala';

  @override
  String get roomNotificationsSubtitle =>
      'Silenciar notificaciones de esta sala temporal o permanentemente';

  @override
  String get mute8Hours => 'Silenciar 8 horas';

  @override
  String get mute1Week => 'Silenciar 1 semana';

  @override
  String get transferOwnershipAndLeave => 'Transferir propiedad y salir';

  @override
  String get deleteGroupForEveryone => 'Eliminar grupo para todos';

  @override
  String get deleteGroupConfirmTitle => '¿Eliminar grupo permanentemente?';

  @override
  String get deleteGroupConfirmBody =>
      'Este grupo y todos sus mensajes se eliminarán para todos.';

  @override
  String get nudgeReceivedMsg => '¡Un miembro de la sala te dio un toque!';

  @override
  String get messageScheduledMsg => 'Mensaje programado para la fecha elegida.';

  @override
  String get reminderSet1HourMsg =>
      'Recordatorio configurado para dentro de 1 hora.';

  @override
  String get messageUnpinnedMsg => 'Mensaje desfijado.';

  @override
  String get messageAddedToStarredMsg => 'Mensaje añadido a Destacados.';

  @override
  String forwardedPrefix(String text) {
    return 'Reenviado: $text';
  }

  @override
  String get mediaFallbackLabel => 'Multimedia';

  @override
  String messageForwardedToRoomMsg(String room) {
    return 'Mensaje reenviado a \"$room\".';
  }

  @override
  String get nudgeSentMsg => 'Toque enviado.';

  @override
  String get brushPen => 'Lápiz';

  @override
  String get brushNeon => 'Neón';

  @override
  String get brushHighlighter => 'Resaltador';

  @override
  String get brushEraser => 'Borrador';

  @override
  String get sendBtn => 'Enviar';

  @override
  String get pausedLabel => 'Pausado';

  @override
  String get noCameraAvailable =>
      'No hay cámara disponible en este dispositivo.';

  @override
  String cameraInitFailed(String error) {
    return 'Error al iniciar la cámara: $error';
  }

  @override
  String get viewOnceBadge => 'Ver una vez';

  @override
  String get screenshotProtectionActive => 'Protección de captura activa';

  @override
  String get fullscreenMediaPreview => 'Vista previa a pantalla completa';

  @override
  String get pollResultsTitle => 'Resultados de la encuesta';

  @override
  String get noVotesYet => 'Sin votos aún';

  @override
  String get selectOneOrMore => 'Selecciona una o más';

  @override
  String get selectSingleOption => 'Selecciona una opción';

  @override
  String get eventResponsesTitle => 'Respuestas del evento';

  @override
  String get createPollTitle => 'Crear encuesta';

  @override
  String get optionsLabel => 'Opciones';

  @override
  String optionNumberHint(int num) {
    return '+ Opción $num';
  }

  @override
  String get allowMultipleAnswers => 'Permitir múltiples respuestas';

  @override
  String get createEventTitle => 'Crear evento';

  @override
  String get eventNameHint => 'Nombre del evento (ej. Café)';

  @override
  String get descriptionOptionalHint => 'Descripción (opcional)';

  @override
  String get locationOrVenueHint => 'Ubicación o lugar';

  @override
  String get messageActionsSemantic => 'Acciones del mensaje';

  @override
  String get mediaOrFileMessage => 'Mensaje multimedia / archivo';

  @override
  String get mediaOrSpecialMessage => 'Multimedia / Mensaje especial';

  @override
  String operationFailed(String error) {
    return 'Error en la operación: $error';
  }

  @override
  String get resetPasswordHint =>
      'Ingresa tu correo registrado y te enviaremos un enlace.';

  @override
  String get userFallback => 'Usuario';

  @override
  String memberAddedMsg(String name) {
    return '$name añadido a la sala.';
  }

  @override
  String inviteCodeLabel(String code) {
    return 'Código de invitación: $code';
  }

  @override
  String memberAcceptedMsg(String name) {
    return '$name aceptado en la sala.';
  }

  @override
  String get roomCategoryLabel => 'Categoría de sala';

  @override
  String get announcementModeTitle => 'Modo anuncios';

  @override
  String get drawingLabel => 'Dibujo';

  @override
  String get voiceMessageLabel => 'Mensaje de voz';

  @override
  String get videoNoteLabel => 'Videonota';

  @override
  String get fileLabel => 'Archivo';

  @override
  String get newMessageLabel => 'Nuevo mensaje';

  @override
  String get selfChatSubtitle =>
      'Espacio privado para tus notas, archivos y medios';

  @override
  String get galleryPhotoVideoTitle => 'Galería (Foto y Video)';

  @override
  String get galleryPhotoVideoSubtitle =>
      'Elige una foto o video de tu teléfono';

  @override
  String get cameraCaptureTitle => 'Cámara';

  @override
  String get cameraCaptureSubtitle => 'Toma una foto o graba un video';

  @override
  String get mediaPreviewTitle => 'Enviar multimedia';

  @override
  String get captionHint => 'Añade un comentario o nota (opcional)...';

  @override
  String get viewOnceSubtitle =>
      'Desaparece después de que el destinatario lo abra';

  @override
  String get viewOncePhotoLabel => 'Ver una vez • Foto';

  @override
  String get viewOnceVideoLabel => 'Ver una vez • Video';

  @override
  String get viewOnceOpenedLabel => 'Abierto';

  @override
  String get photoLabel => 'Foto';

  @override
  String get videoLabel => 'Video';

  @override
  String get saveToGalleryTooltip => 'Guardar en galería';

  @override
  String get savedToGalleryMsg => 'Guardado en la galería.';

  @override
  String get aiSourceLabel => 'Fuente de imagen';

  @override
  String get aiSourceAuto => 'Automático';

  @override
  String get aiSourceWeb => 'Buscar en la web';

  @override
  String get aiSourceAi => 'Generar con IA';

  @override
  String get aiBadgeWebFound => 'Encontrado en la web';

  @override
  String get aiBadgeAiGenerated => 'Generado por IA';

  @override
  String get confirmLogoutTitle => '¿Cerrar sesión?';

  @override
  String get confirmLogoutBody =>
      'Se cerrará tu sesión y se limpiará la caché local.';

  @override
  String get confirmDeleteMsgTitle => '¿Eliminar mensaje?';

  @override
  String get confirmDeleteMsgBody =>
      'Este mensaje se eliminará permanentemente para todos.';

  @override
  String confirmBlockUserBody(String name) {
    return 'Se bloqueará a $name. No recibirás sus mensajes.';
  }

  @override
  String get confirmRemoveMemberTitle => '¿Eliminar miembro?';

  @override
  String confirmRemoveMemberBody(String name) {
    return '$name será eliminado de esta sala.';
  }

  @override
  String get confirmAdminChangeTitle => '¿Cambiar rol?';

  @override
  String confirmMakeAdminBody(String name) {
    return '$name será administrador de la sala.';
  }

  @override
  String confirmRemoveAdminBody(String name) {
    return 'Se quitará el rol de administrador a $name.';
  }

  @override
  String get confirmRemovePhotoTitle => '¿Eliminar foto?';

  @override
  String get confirmRemovePhotoBody => 'Se eliminará la foto actual.';

  @override
  String get confirmArchiveTitle => '¿Archivar chat?';

  @override
  String get confirmArchiveBody =>
      'Este chat se ocultará y se moverá al Archivo.';

  @override
  String get confirmAiQuotaTitle => '¿Usar cuota diaria?';

  @override
  String confirmAiQuotaBody(int remaining) {
    return 'Esta acción usa 1 crédito diario (restantes: $remaining/5).';
  }

  @override
  String aiLimitReachedCountdown(String time) {
    return 'Límite diario alcanzado • Se reabre en $time';
  }

  @override
  String aiRemainingQuotaLabel(int remaining) {
    return 'Créditos diarios restantes: $remaining/5';
  }

  @override
  String get confirmBtn => 'Confirmar';

  @override
  String get deleteBtn => 'Eliminar';

  @override
  String get unarchiveChatAction => 'Desarchivar chat';

  @override
  String get confirmUnarchiveTitle => '¿Desarchivar chat?';

  @override
  String get confirmUnarchiveBody =>
      'Este chat volverá a tu lista principal de chats.';

  @override
  String get chatUnarchivedMsg => 'Chat desarchivado.';

  @override
  String get unblockUserAction => 'Desbloquear usuario';

  @override
  String unblockPersonAction(String name) {
    return 'Desbloquear a $name';
  }

  @override
  String confirmUnblockUserBody(String name) {
    return 'Se desbloqueará a $name. Podrán enviarse mensajes de nuevo.';
  }

  @override
  String personUnblockedMsg(String name) {
    return '$name desbloqueado.';
  }

  @override
  String get blockedUsersTitle => 'Usuarios bloqueados';

  @override
  String get blockedUsersSubtitle => 'Ver o desbloquear personas bloqueadas';

  @override
  String get noBlockedUsers => 'No hay usuarios bloqueados.';

  @override
  String get chooseDeleteOptionTitle => 'Eliminar mensaje';

  @override
  String get deleteForMeAction => 'Eliminar para mí';

  @override
  String get deleteForEveryoneAction => 'Eliminar para todos';

  @override
  String get confirmDeleteForMeTitle => '¿Eliminar para ti?';

  @override
  String get confirmDeleteForMeBody =>
      'Este mensaje solo se eliminará para ti. Los demás seguirán viéndolo.';
}
