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
}
