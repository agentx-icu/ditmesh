// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SEs extends S {
  SEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => 'Chat';

  @override
  String get navGroups => 'Grupos';

  @override
  String get navMe => 'Yo';

  @override
  String get navReference => 'Referencia';

  @override
  String get navChatDescription => 'Conversaciones Morse individuales sin servidor a través de Tox P2P.';

  @override
  String get navGroupsDescription => 'Redes de grupo: varios operadores transmiten en un canal compartido.';

  @override
  String get navReferenceDescription => 'Alfabeto, señales de procedimiento, códigos Q, abreviaturas y un traductor bidireccional.';

  @override
  String get navMeDescription => 'Tu indicativo, identidad Tox, progreso y ajustes.';

  @override
  String get shellOfflineBanner => 'Sin conexión a la red Tox. Los mensajes se enviarán cuando vuelvas a conectarte.';

  @override
  String get actionOk => 'Aceptar';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Guardar';

  @override
  String get actionDelete => 'Eliminar';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionShare => 'Compartir';

  @override
  String get actionRetry => 'Reintentar';

  @override
  String get actionClose => 'Cerrar';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionSettings => 'Ajustes';

  @override
  String get connectionConnecting => 'Conectando…';

  @override
  String get connectionOnline => 'En línea';

  @override
  String get connectionOffline => 'Sin conexión';

  @override
  String get messageStatusPending => 'En cola en este dispositivo';

  @override
  String get messageStatusPendingDetail => 'El mensaje está guardado localmente. Se enviará cuando ambas aplicaciones estén abiertas y puedan conectarse.';

  @override
  String get messageStatusSending => 'Enviando';

  @override
  String get messageStatusSent => 'Enviado';

  @override
  String get messageStatusUnconfirmed => 'Envío sin confirmar. Consulta con el destinatario antes de volver a enviar.';

  @override
  String get messageStatusFailed => 'Error al enviar';

  @override
  String get errorWrongPassword => 'Contraseña incorrecta. Inténtalo de nuevo.';

  @override
  String get errorPeerOffline => 'El contacto está desconectado. El mensaje queda en la cola local hasta que esté disponible.';

  @override
  String get errorInvalidToxId => 'El Tox ID no es válido (debe tener 76 caracteres hexadecimales).';

  @override
  String get errorAlreadyFriend => 'Este Tox ID ya está en tu lista de amigos.';

  @override
  String get errorOwnId => 'Ese es tu propio Tox ID.';

  @override
  String get errorGroupNotFound => 'No se encontró el grupo.';

  @override
  String get errorMessageTooLong => 'El texto supera el límite de un mensaje de Tox.';

  @override
  String get errorChatHistoryUnavailable => 'No se pudo guardar el historial del chat. Comprueba el almacenamiento del dispositivo.';

  @override
  String get errorChatSendHistoryUnconfirmed => 'Es posible que se haya enviado el mensaje, pero no se guardó el historial. Compruébalo antes de volver a enviarlo.';

  @override
  String get errorUnknown => 'Se ha producido un error';

  @override
  String get errorTeardownUnconfirmed => 'La sesión Tox anterior aún no se ha detenido por completo. Inténtalo de nuevo en un momento o reinicia la aplicación.';

  @override
  String get errorIdentityDeletionPending => 'Se eliminó la identidad. Falta limpiar los archivos locales. Comprueba el almacenamiento y vuelve a intentarlo.';

  @override
  String get errorIdentityRecoveryPending => 'Una identidad anterior sigue esperando a ser recuperada. Reinicia la aplicación para reintentarlo o elimina los datos de identidad para empezar de nuevo.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

  @override
  String get languageSaveFailed => 'No se pudo guardar el idioma. Inténtalo de nuevo.';

  @override
  String learnLessonOf(int lesson, int total) {
    return 'Lección $lesson de $total';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$correct de $total correctos';
  }

  @override
  String learnRoundOf(int round) {
    return 'Ronda $round';
  }

  @override
  String learnAccuracyPercent(int percent) {
    return '$percent%';
  }

  @override
  String learnCharsSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caracteres transmitidos',
      one: '$count carácter transmitido',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target omitido';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target oído como $answered';
  }

  @override
  String learnWpmValue(String wpm) {
    return '$wpm WPM';
  }

  @override
  String learnHzValue(String hz) {
    return '$hz Hz';
  }

  @override
  String learnCharsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count caracteres',
      one: '$count carácter',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entradas',
      one: '$count entrada',
    );
    return '$_temp0';
  }

  @override
  String referenceWpmValue(String wpm) {
    return '$wpm WPM';
  }

  @override
  String referenceHzValue(String hz) {
    return '$hz Hz';
  }

  @override
  String referenceSkippedChars(String chars) {
    return 'Omitidos (sin código Morse): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Posición Koch: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return 'Aproximadamente $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID copiado al portapapeles';

  @override
  String get accountShowQr => 'Mostrar código QR';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => 'Nombre visible';

  @override
  String get accountDisplayNameHint => 'Tu indicativo o apodo';

  @override
  String get accountDisplayNameRequired => 'Introduce un nombre visible';

  @override
  String get accountStatusMessage => 'Mensaje de estado';

  @override
  String get accountPassword => 'Contraseña';

  @override
  String get accountPasswordOptional => 'Contraseña (opcional)';

  @override
  String get accountConfirmPassword => 'Confirmar contraseña';

  @override
  String get accountPasswordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get accountShowPassword => 'Mostrar contraseña';

  @override
  String get accountHidePassword => 'Ocultar contraseña';

  @override
  String get accountStrengthWeak => 'Débil: usa al menos 8 caracteres';

  @override
  String get accountStrengthFair => 'Aceptable: mejor 12 o más caracteres de varios tipos';

  @override
  String get accountStrengthStrong => 'Fuerte';

  @override
  String get accountStartupInspecting => 'Comprobando tu identidad…';

  @override
  String get accountStartupOpening => 'Abriendo tu identidad…';

  @override
  String get accountStartupFailedTitle => 'No se pudo iniciar';

  @override
  String get accountStartupFailedBody => 'DitMesh no pudo leer tu identidad. No se ha cambiado nada; puedes intentarlo de nuevo.';

  @override
  String get accountConnectionTapToReconnect => 'Toca para volver a conectar';

  @override
  String get accountWelcomeTitle => 'Tu identidad reside en este dispositivo';

  @override
  String get accountWelcomeIntro => 'DitMesh usa la red entre pares de Tox. No requiere registro. Tu identidad es un par de claves guardado en este dispositivo.';

  @override
  String get accountWelcomePointNoServer => 'No hace falta un servidor central de mensajería, un número de teléfono ni un correo. La comunicación en Morse es directa.';

  @override
  String get accountWelcomePointTraining => 'Chatea con una persona o en grupo usando código Morse, con una llave recta o paletas iámbicas.';

  @override
  String get accountWelcomePointBackup => 'Nadie puede recuperar tu identidad por ti. Crea una copia de seguridad al terminar o la perderás junto con el dispositivo.';

  @override
  String get accountCreateIdentity => 'Crear identidad';

  @override
  String get accountRestoreFromBackup => 'Restaurar desde copia de seguridad';

  @override
  String get accountCreateTitle => 'Crea tu identidad';

  @override
  String get accountCreateBody => 'Elige un nombre que verán los demás. La contraseña cifra el archivo de identidad de este dispositivo; déjala vacía si prefieres abrir la aplicación sin ella.';

  @override
  String get accountCreateButton => 'Crear';

  @override
  String get accountCreating => 'Creando…';

  @override
  String get accountBackupTitle => 'Crea ahora una copia de tu identidad';

  @override
  String get accountBackupBody => 'Si pierdes los datos del equipo y no tienes una copia utilizable, no podrás recuperar esta identidad. Guarda el archivo y su frase de contraseña.';

  @override
  String get accountBackupWhatIsInside => 'La copia contiene tu clave de identidad, cifrada con tu contraseña, y tu progreso. Guárdala en un lugar seguro fuera de este dispositivo.';

  @override
  String get accountBackupWhatIsInsidePlain => 'La copia contiene tu clave de identidad sin cifrar y tu progreso. Cualquiera que obtenga este archivo puede usar tu identidad: establece primero una contraseña si quieres cifrar la clave y guarda el archivo en un lugar seguro.';

  @override
  String get accountPasswordScope => 'Tu contraseña cifra tu clave de identidad. El historial de mensajes queda sin cifrar en el disco; el cifrado del dispositivo puede protegerlo.';

  @override
  String get accountSectionNotifications => 'Notificaciones';

  @override
  String get accountNotificationsSystemManaged => 'El dispositivo administra los permisos de notificaciones.';

  @override
  String get accountNotificationsEnable => 'Mostrar notificaciones';

  @override
  String get accountNotificationsEnableSubtitle => 'Mensajes nuevos, solicitudes de amistad e invitaciones a grupos';

  @override
  String get accountNotificationsContent => 'Mostrar el contenido de los mensajes';

  @override
  String get accountNotificationsContentSubtitle => 'Al desactivarlo, los avisos de mensajes ocultan el nombre del chat, el remitente, el texto y el morse. El sistema controla la vista previa en pantalla bloqueada.';

  @override
  String get accountNotificationsAllow => 'Permitir notificaciones';

  @override
  String get accountNotificationsAllowSubtitle => 'Pedir permiso al sistema';

  @override
  String get accountNotificationsBlocked => 'Bloqueadas en los ajustes del sistema';

  @override
  String get accountNotificationsBlockedSubtitle => 'En Android, ve a Ajustes → Aplicaciones → DitMesh → Notificaciones y activa las notificaciones de mensajes.';

  @override
  String get accountNotificationsDenied => 'Las notificaciones de DitMesh están desactivadas en los ajustes del sistema.';

  @override
  String get accountBackupSaveFile => 'Guardar copia de seguridad';

  @override
  String get accountBackupShareFile => 'Compartir copia de seguridad';

  @override
  String get accountBackupSaved => 'Copia guardada. Busca el archivo .mcqbackup en la ubicación que elegiste.';

  @override
  String get accountBackupNotSaved => 'Se canceló este guardado. Puedes volver a exportar.';

  @override
  String get accountBackupShareReturned => 'Se abrió el menú del sistema para compartir. Busca el archivo .mcqbackup en la carpeta o en la aplicación de destino.';

  @override
  String get accountBackupFailed => 'No se pudo escribir la copia de seguridad';

  @override
  String get accountBackupAcknowledge => 'Entiendo que si el dispositivo pierde los datos y no tengo una copia de seguridad, no podré recuperar mi identidad.';

  @override
  String get accountBackupContinue => 'Continuar a DitMesh';

  @override
  String get accountBackupShowQrHint => 'Tus amigos te añaden con tu Tox ID. Compártelo como texto o como código QR.';

  @override
  String get accountRestoreTitle => 'Restaurar desde copia de seguridad';

  @override
  String get accountRestoreBody => 'Elige una copia de seguridad exportada desde DitMesh. Si la identidad tenía contraseña, tendrás que introducirla aquí.';

  @override
  String get accountRestoreChooseFile => 'Elegir copia de seguridad';

  @override
  String get accountRestoreNoFile => 'Elige primero una copia de seguridad';

  @override
  String get accountRestoreButton => 'Restaurar';

  @override
  String get accountRestoring => 'Restaurando…';

  @override
  String get accountRestoreInvalidFile => 'Este archivo no es una copia de DitMesh.';

  @override
  String get accountRestoreReplacesWarning => 'La restauración sustituye la identidad actual de este dispositivo.';

  @override
  String get accountUnlockTitle => 'Desbloquea tu identidad';

  @override
  String get accountUnlockBody => 'Tu archivo de identidad está cifrado. Introduce la contraseña para continuar.';

  @override
  String get accountUnlockButton => 'Desbloquear';

  @override
  String get accountUnlocking => 'Desbloqueando…';

  @override
  String get accountUnlockRestoreInstead => 'Restaurar desde copia de seguridad en su lugar';

  @override
  String get accountMeNoIdentity => 'No hay identidad cargada';

  @override
  String get accountSectionAccount => 'Cuenta';

  @override
  String get accountSectionTraining => 'Entrenamiento';

  @override
  String get accountSectionAbout => 'Acerca de';

  @override
  String get meNoteBackgroundTitle => 'Recepción en el teléfono';

  @override
  String get meNoteBackgroundBody => 'DitMesh es entre pares y no tiene servidor de notificaciones push, así que mantenlo abierto para recibir mensajes. En segundo plano el teléfono pronto pausa DitMesh: los mensajes que te envíen entonces pueden aparecer ya como enviados para tu contacto y llegan cuando vuelves a abrir DitMesh.';

  @override
  String get meNoteScreenReaderTitle => 'Lectores de pantalla y manipulación';

  @override
  String get meNoteScreenReaderBody => 'Con un lector de pantalla no se puede manipular con la llave vertical según el tiempo que la mantienes pulsada. En un chat, usa las acciones PUNTO y RAYA de la llave, activa una paleta una vez por elemento o manipula con un teclado físico.';

  @override
  String get accountSectionDanger => 'Zona de peligro';

  @override
  String get accountEditProfile => 'Editar perfil';

  @override
  String get accountEditProfileBody => 'Visible para tus contactos de la red Tox.';

  @override
  String get accountSetPassword => 'Establecer contraseña';

  @override
  String get accountChangePassword => 'Cambiar contraseña';

  @override
  String get accountRemovePassword => 'Quitar contraseña';

  @override
  String get accountCurrentPassword => 'Contraseña actual';

  @override
  String get accountNewPassword => 'Nueva contraseña';

  @override
  String get accountPasswordUpdated => 'Contraseña actualizada';

  @override
  String get accountPasswordRemoved => 'Contraseña eliminada';

  @override
  String get accountProfileUpdated => 'Perfil actualizado';

  @override
  String get accountExportBackup => 'Exportar copia de seguridad';

  @override
  String get accountExportBackupSubtitle => 'Guarda tu identidad y progreso en un archivo';

  @override
  String get accountTrainingDefaults => 'Valores de reproducción y entrenamiento';

  @override
  String get accountTrainingDefaultsSubtitle => 'Velocidad, tono y espaciado Farnsworth';

  @override
  String get accountAboutLicence => 'Licencia';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => 'Código fuente';

  @override
  String get accountAboutSourceCopied => 'Enlace al código copiado';

  @override
  String get accountAboutBackend => 'Motor interno';

  @override
  String get screenshotDemoBackend => 'Sesión de demostración con estado de red simulado';

  @override
  String get accountDeleteIdentity => 'Eliminar identidad';

  @override
  String get accountDeleteIdentitySubtitle => 'Borra la identidad, el historial y el progreso de este dispositivo';

  @override
  String get accountDeleteDialogTitle => '¿Eliminar esta identidad?';

  @override
  String get accountDeleteDialogBody => 'Se eliminarán tu identidad, historial de chat y progreso de este dispositivo. No podrás recuperarlos sin una copia de seguridad. Escribe DELETE para confirmar.';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => 'Escribe DELETE';

  @override
  String get accountDeleteButton => 'Eliminar';

  @override
  String get accountRecoveryPendingDiscard => 'Descartar la identidad pendiente y empezar de nuevo';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return 'Copia seleccionada ($bytes bytes)';
  }

  @override
  String get chatSearchConversations => 'Buscar conversaciones';

  @override
  String get chatNoConversations => 'Aún no hay conversaciones';

  @override
  String get chatNoSearchResults => 'No hay conversaciones que coincidan';

  @override
  String get chatPin => 'Fijar';

  @override
  String get chatUnpin => 'Desfijar';

  @override
  String get chatMarkRead => 'Marcar como leído';

  @override
  String get chatDelete => 'Eliminar';

  @override
  String get chatDeleteConversationTitle => '¿Eliminar conversación?';

  @override
  String get chatDeleteConversationBody => 'Se eliminará el historial local de esta conversación. Tox no conserva ninguna copia.';

  @override
  String get chatDraftPrefix => 'Borrador: ';

  @override
  String get chatSelectConversation => 'Selecciona una conversación';

  @override
  String get chatContacts => 'Contactos';

  @override
  String get chatNoMessages => 'Aún no hay mensajes: envía CQ para empezar.';

  @override
  String get chatTrainingMode => 'Modo de entrenamiento';

  @override
  String get chatTrainingModeOn => 'Entrenamiento activado: texto oculto';

  @override
  String get chatTrainingModeOff => 'Entrenamiento desactivado';

  @override
  String get chatAutoPlay => 'Reproducir automáticamente el Morse recibido';

  @override
  String get chatAutoPlayOn => 'Reproducción automática activada: los mensajes nuevos suenan al llegar';

  @override
  String get chatAutoPlayOff => 'Reproducción automática desactivada';

  @override
  String get chatReveal => 'Mostrar';

  @override
  String get chatHiddenText => 'Escucha primero y luego muestra el texto';

  @override
  String get chatPlay => 'Reproducir Morse';

  @override
  String get chatStop => 'Detener';

  @override
  String get chatPlaybackSettings => 'Ajustes de reproducción';

  @override
  String get chatCharacterSpeed => 'Velocidad de los caracteres';

  @override
  String get chatFarnsworthSpeed => 'Velocidad Farnsworth';

  @override
  String get chatTone => 'Tono';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => 'Miembros';

  @override
  String get chatLeaveGroup => 'Salir del grupo';

  @override
  String get chatLeaveGroupTitle => '¿Salir de este grupo?';

  @override
  String get chatLeaveGroupBody => 'Dejarás de recibir mensajes. Puedes volver a entrar con el ID del chat.';

  @override
  String get chatLeave => 'Salir';

  @override
  String get chatConferenceNote => 'Conferencia antigua: aquí no están disponibles los metadatos de transmisión Morse (v2). El texto sigue funcionando.';

  @override
  String get chatClearHistory => 'Borrar historial';

  @override
  String get chatModeStraightKey => 'Llave vertical';

  @override
  String get chatModePaddles => 'Paletas';

  @override
  String get chatKeyMessage => 'Transmite tu mensaje en Morse';

  @override
  String get chatSend => 'Enviar';

  @override
  String get chatTooLong => 'Supera el límite de un mensaje de Tox';

  @override
  String get chatKeyHint => 'Usa la zona de llave o pulsa Espacio';

  @override
  String get chatPaddleHint => 'Toca las paletas o mantén Ctrl (izquierdo: punto; derecho: raya)';

  @override
  String get chatDeleteLast => 'Eliminar último carácter';

  @override
  String get chatNoFriends => 'Aún no hay amigos. Añade uno con su Tox ID.';

  @override
  String get chatNoRequests => 'No hay solicitudes pendientes';

  @override
  String get chatAddFriend => 'Añadir amigo';

  @override
  String get chatMyToxId => 'Mi Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID (76 caracteres hexadecimales)';

  @override
  String get chatRequestPublicKey => 'Clave pública de la solicitud (64 caracteres hexadecimales)';

  @override
  String get chatToxIdInvalid => 'El Tox ID debe tener exactamente 76 caracteres hexadecimales';

  @override
  String get chatToxIdOwn => 'Ese es tu propio Tox ID';

  @override
  String get chatToxIdAlreadyFriend => 'Ya está en tu lista de amigos';

  @override
  String get chatRequestMessage => 'Mensaje';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => 'Enviar solicitud';

  @override
  String get chatRequestSent => 'Solicitud de amistad enviada';

  @override
  String get chatScanQr => 'Escanear QR';

  @override
  String get chatScanQrDesktopHint => 'El escaneo con cámara no está disponible en esta plataforma. Pega un ID de Tox.';

  @override
  String get chatScanQrManualHint => 'La cámara no está disponible. Pega el ID de Tox completo o vuelve a escanear.';

  @override
  String get chatScanQrTitle => 'Escanear un Tox ID';

  @override
  String get chatScanQrNotToxId => 'Este código QR no es un Tox ID';

  @override
  String get chatAccept => 'Aceptar';

  @override
  String get chatReject => 'Rechazar';

  @override
  String get chatCopied => 'Copiado al portapapeles';

  @override
  String get chatNoIdentity => 'No hay identidad cargada';

  @override
  String get chatRemoveFriend => 'Eliminar amigo';

  @override
  String get chatRemoveFriendTitle => '¿Eliminar a este amigo?';

  @override
  String get chatRemoveFriendBody => 'Ya no podrá enviarte mensajes.';

  @override
  String get chatRemove => 'Eliminar';

  @override
  String get chatNoGroups => 'Aún no hay grupos. Crea uno o entra con el ID del chat.';

  @override
  String get chatCreateGroup => 'Crear grupo';

  @override
  String get chatJoinGroup => 'Unirse a grupo';

  @override
  String get chatGroupName => 'Nombre del grupo';

  @override
  String get chatGroupNameRequired => 'Dale un nombre al grupo';

  @override
  String get chatAdvanced => 'Avanzado';

  @override
  String get chatLegacyConference => 'Conferencia antigua (clientes anteriores)';

  @override
  String get chatLegacyConferenceHint => 'No recomendado: sin ID permanente ni metadatos Morse.';

  @override
  String get chatCreate => 'Crear';

  @override
  String get chatChatIdLabel => 'ID del chat (64 caracteres hexadecimales)';

  @override
  String get chatChatIdInvalid => 'El ID del chat debe tener exactamente 64 caracteres hexadecimales';

  @override
  String get chatPassword => 'Contraseña (opcional)';

  @override
  String get chatJoin => 'Unirse';

  @override
  String get chatJoinRequested => 'Uniéndote: el grupo aparecerá cuando se encuentre un miembro.';

  @override
  String get chatConferenceBadge => 'Conferencia';

  @override
  String get chatCopyChatId => 'Copiar ID del chat';

  @override
  String get learnContinueLesson => 'Continuar lección';

  @override
  String get learnSettings => 'Ajustes de entrenamiento';

  @override
  String get learnIdentityRequired => 'Crea o desbloquea tu identidad para entrenar. El progreso se guarda con ella y se incluye en la copia de seguridad.';

  @override
  String get learnProgressSaveFailed => 'No se pudo guardar tu progreso. El resultado cuenta mientras DitMesh siga abierto.';

  @override
  String get toolsTitle => 'Herramientas de radio';

  @override
  String get toolsGridTitle => 'Localizador';

  @override
  String get toolsGridHint => 'Localizador por coordenadas, distancia y rumbo de antena';

  @override
  String get toolsBandsTitle => 'Bandas y antenas';

  @override
  String get toolsBandsHint => 'Banda de una frecuencia, longitud de onda y longitud del dipolo';

  @override
  String get toolsSpeedTitle => 'Velocidad CW';

  @override
  String get toolsSpeedHint => 'De WPM a duración del punto, intervalos y caracteres por minuto';

  @override
  String get toolsRstTitle => 'Reporte RST';

  @override
  String get toolsRstHint => 'Crea un reporte de señal y consulta el significado de cada dígito';

  @override
  String get toolsClockTitle => 'Reloj UTC';

  @override
  String get toolsClockHint => 'Hora UTC para el registro, junto a tu hora local';

  @override
  String get toolsGridFromCoordinates => 'Desde coordenadas';

  @override
  String get toolsGridLatitude => 'Latitud';

  @override
  String get toolsGridLongitude => 'Longitud';

  @override
  String get toolsGridCoordinatesHelp => 'Grados decimales; sur y oeste son negativos';

  @override
  String get toolsGridInvalidCoordinates => 'Latitud de -90 a 90, longitud de -180 a 180';

  @override
  String get toolsGridLocator => 'Localizador';

  @override
  String get toolsGridDistanceSection => 'Distancia y rumbo';

  @override
  String get toolsGridMine => 'Mi localizador';

  @override
  String get toolsGridTheirs => 'Localizador remoto';

  @override
  String get toolsGridInvalidLocator => 'Usa 2, 4, 6 u 8 caracteres, p. ej., OM89ex';

  @override
  String get toolsGridCenter => 'Centro de la cuadrícula';

  @override
  String get toolsGridDistance => 'Distancia';

  @override
  String get toolsGridShortPath => 'Rumbo por vía corta';

  @override
  String get toolsGridLongPath => 'Rumbo por vía larga';

  @override
  String get toolsBandsFrequency => 'Frecuencia (MHz)';

  @override
  String get toolsBandsInvalidFrequency => 'Introduce una frecuencia mayor que 0';

  @override
  String toolsBandsRegionLabel(int number) {
    return 'Región $number';
  }

  @override
  String get toolsBandsRegionHelp => '1: Europa, África, Oriente Medio · 2: América · 3: Asia-Pacífico';

  @override
  String toolsBandsInBand(String band) {
    return 'En la banda de radioaficionados de $band';
  }

  @override
  String get toolsBandsOutOfBand => 'Fuera de las bandas de radioaficionados';

  @override
  String get toolsBandsWavelength => 'Longitud de onda';

  @override
  String get toolsBandsDipole => 'Dipolo de media onda (total)';

  @override
  String get toolsBandsQuarterWave => 'Vertical de cuarto de onda';

  @override
  String get toolsBandsAntennaNote => 'Las longitudes incluyen un factor de acortamiento de 0,95; recorta hasta la resonancia.';

  @override
  String get toolsBandsTable => 'Límites de banda';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'Asignaciones de la ITU. Tu licencia y el plan nacional de bandas pueden ser más restrictivos.';

  @override
  String get toolsSpeedCharacter => 'Velocidad de los caracteres';

  @override
  String get toolsSpeedFarnsworth => 'Espaciado Farnsworth';

  @override
  String get toolsSpeedOverall => 'Velocidad global';

  @override
  String get toolsSpeedDit => 'Punto';

  @override
  String get toolsSpeedDah => 'Raya';

  @override
  String get toolsSpeedCharGap => 'Intervalo entre caracteres';

  @override
  String get toolsSpeedWordGap => 'Intervalo entre palabras';

  @override
  String get toolsSpeedCpm => 'Caracteres por minuto';

  @override
  String get toolsSpeedParis => 'Una palabra PARIS';

  @override
  String get toolsRstReadability => 'Legibilidad (R)';

  @override
  String get toolsRstStrength => 'Intensidad (S)';

  @override
  String get toolsRstTone => 'Tono (T)';

  @override
  String get toolsRstReport => 'Reporte';

  @override
  String get toolsRstCut => 'Forma de concurso';

  @override
  String get toolsRstPhone => 'En voz (sin tono)';

  @override
  String get toolsRstR1 => 'Ilegible';

  @override
  String get toolsRstR2 => 'Apenas legible, palabras sueltas';

  @override
  String get toolsRstR3 => 'Legible con mucha dificultad';

  @override
  String get toolsRstR4 => 'Legible casi sin dificultad';

  @override
  String get toolsRstR5 => 'Perfectamente legible';

  @override
  String get toolsRstS1 => 'Tenue, apenas perceptible';

  @override
  String get toolsRstS2 => 'Muy débil';

  @override
  String get toolsRstS3 => 'Débil';

  @override
  String get toolsRstS4 => 'Aceptable';

  @override
  String get toolsRstS5 => 'Bastante buena';

  @override
  String get toolsRstS6 => 'Buena';

  @override
  String get toolsRstS7 => 'Moderadamente fuerte';

  @override
  String get toolsRstS8 => 'Fuerte';

  @override
  String get toolsRstS9 => 'Extremadamente fuerte';

  @override
  String get toolsRstT1 => 'Muy áspero y ancho, AC sin rectificar';

  @override
  String get toolsRstT2 => 'AC muy áspera, estridente y ancha';

  @override
  String get toolsRstT3 => 'Áspero, rectificado sin filtrar';

  @override
  String get toolsRstT4 => 'Áspero, con algo de filtrado';

  @override
  String get toolsRstT5 => 'Filtrado, con fuerte modulación de rizado';

  @override
  String get toolsRstT6 => 'Filtrado, con rizado evidente';

  @override
  String get toolsRstT7 => 'Casi puro, con algo de rizado';

  @override
  String get toolsRstT8 => 'Casi perfecto, con leve modulación';

  @override
  String get toolsRstT9 => 'Tono perfecto, sin rizado';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => 'Hora local';

  @override
  String get toolsClockNote => 'Los registros de contactos y las tarjetas QSL usan UTC.';

  @override
  String get toolsPowerTitle => 'Potencia y dB';

  @override
  String get toolsPowerHint => 'Vatios a dBm, dB a relación, equivalente en el S-meter';

  @override
  String get toolsPowerSection => 'Nivel de potencia';

  @override
  String get toolsPowerValue => 'Potencia';

  @override
  String get toolsPowerInvalid => 'Introduce una potencia mayor que 0';

  @override
  String get toolsPowerLevel => 'Nivel';

  @override
  String get toolsPowerSMeterHf => 'S-meter por debajo de 30 MHz';

  @override
  String get toolsPowerSMeterVhf => 'S-meter por encima de 30 MHz';

  @override
  String get toolsPowerSMeterNote => 'Escala de la Región 1 de la IARU: S9 es -73 dBm en HF y -93 dBm en VHF; un punto S son 6 dB.';

  @override
  String get toolsPowerRatioSection => 'Decibelios a relación';

  @override
  String get toolsPowerDb => 'Ganancia o pérdida (dB)';

  @override
  String get toolsPowerRatio => 'Relación de potencia';

  @override
  String get toolsPowerVoltageRatio => 'Relación de tensión';

  @override
  String get toolsPowerSUnits => 'Puntos S';

  @override
  String get toolsPowerDbNote => 'Doblar la potencia añade 3 dB y multiplicarla por diez añade 10 dB. Un punto S son 6 dB, así que 10 dB más no llegan a dos puntos S en el otro extremo.';

  @override
  String get toolsSwrTitle => 'ROE';

  @override
  String get toolsSwrHint => 'Relación de ondas estacionarias a partir de potencias o impedancia, pérdidas de retorno';

  @override
  String get toolsSwrFromPower => 'A partir de la potencia directa y reflejada';

  @override
  String get toolsSwrForward => 'Potencia directa (W)';

  @override
  String get toolsSwrReflected => 'Potencia reflejada (W)';

  @override
  String get toolsSwrInvalidPower => 'La potencia directa debe ser mayor que 0 y la reflejada estar entre 0 y la directa';

  @override
  String get toolsSwrRatio => 'ROE';

  @override
  String get toolsSwrReturnLoss => 'Pérdidas de retorno';

  @override
  String get toolsSwrReflectedShare => 'Potencia reflejada';

  @override
  String get toolsSwrMismatchLoss => 'Pérdidas por desadaptación';

  @override
  String get toolsSwrCoefficient => 'Coeficiente de reflexión';

  @override
  String get toolsSwrFromImpedance => 'A partir de la impedancia de carga';

  @override
  String get toolsSwrResistance => 'Resistencia R (Ω)';

  @override
  String get toolsSwrReactance => 'Reactancia X (Ω)';

  @override
  String get toolsSwrReference => 'Impedancia de la línea Z₀ (Ω)';

  @override
  String get toolsSwrInvalidImpedance => 'La resistencia debe ser 0 o más y la impedancia de la línea mayor que 0';

  @override
  String get toolsSwrNote => 'Por debajo de 1,5:1 es excelente y 2:1 va bien en casi todos los equipos; muchos transceptores reducen la potencia por encima de 3:1.';

  @override
  String get toolsSunTitle => 'Amanecer y línea gris';

  @override
  String get toolsSunHint => 'Amanecer, mediodía solar y atardecer en UTC para tu locator y el del corresponsal';

  @override
  String get toolsSunDate => 'Hoy (UTC)';

  @override
  String get toolsSunSunrise => 'Amanecer';

  @override
  String get toolsSunNoon => 'Mediodía solar';

  @override
  String get toolsSunSunset => 'Atardecer';

  @override
  String get toolsSunDayLength => 'Duración del día';

  @override
  String get toolsSunPolarDay => 'Hoy el sol no se pone';

  @override
  String get toolsSunPolarNight => 'Hoy el sol no sale';

  @override
  String get toolsSunNote => 'Línea gris: durante una media hora alrededor del amanecer y del atardecer, las bandas bajas se abren a lo largo del límite entre el día y la noche. Compara ambos extremos del trayecto.';

  @override
  String get toolsBeaconsTitle => 'Balizas NCDXF';

  @override
  String get toolsBeaconsHint => 'Qué baliza IARU transmite ahora de 20 a 10 m y dónde está';

  @override
  String get toolsBeaconsOnAir => 'En el aire ahora';

  @override
  String get toolsBeaconsSlotRemaining => 'El turno termina en';

  @override
  String get toolsBeaconsLocatorHelp => 'Introduce tu locator para ver el rumbo y la distancia a cada baliza.';

  @override
  String get toolsBeaconsSchedule => 'Todas las balizas';

  @override
  String get toolsBeaconsOnAirNow => 'En el aire';

  @override
  String toolsBeaconsNextIn(String time) {
    return 'De nuevo en 20 m dentro de $time';
  }

  @override
  String get toolsBeaconsNote => 'Cada baliza envía su indicativo en CW a 22 WPM y luego rayas de un segundo a 100 W, 10 W, 1 W y 0,1 W, subiendo una banda cada 10 segundos en un ciclo de 3 minutos. El horario sigue el reloj de este dispositivo.';

  @override
  String get toolsBeaconsPlace4u1un => 'Naciones Unidas, Nueva York';

  @override
  String get toolsBeaconsPlaceVe8at => 'Inuvik, Territorios del Noroeste, Canadá';

  @override
  String get toolsBeaconsPlaceW6wx => 'Mt Umunhum, California';

  @override
  String get toolsBeaconsPlaceKh6rs => 'Maui, Hawái';

  @override
  String get toolsBeaconsPlaceZl6b => 'Masterton, Nueva Zelanda';

  @override
  String get toolsBeaconsPlaceVk6rbp => 'Rolystone, Australia Occidental';

  @override
  String get toolsBeaconsPlaceJa2igy => 'Monte Asama, Japón';

  @override
  String get toolsBeaconsPlaceRr9o => 'Novosibirsk, Rusia';

  @override
  String get toolsBeaconsPlaceVr2b => 'Hong Kong';

  @override
  String get toolsBeaconsPlace4s7b => 'Colombo, Sri Lanka';

  @override
  String get toolsBeaconsPlaceZs6dn => 'Pretoria, Sudáfrica';

  @override
  String get toolsBeaconsPlace5z4b => 'Kikuyu, Kenia';

  @override
  String get toolsBeaconsPlace4x6tu => 'Tel Aviv, Israel';

  @override
  String get toolsBeaconsPlaceOh2b => 'Lohja, Finlandia';

  @override
  String get toolsBeaconsPlaceCs3b => 'Madeira, Portugal';

  @override
  String get toolsBeaconsPlaceLu4aa => 'Buenos Aires, Argentina';

  @override
  String get toolsBeaconsPlaceOa4b => 'Lima, Perú';

  @override
  String get toolsBeaconsPlaceYv5b => 'Caracas, Venezuela';

  @override
  String get toolsFeedlineTitle => 'Pérdidas de la línea';

  @override
  String get toolsFeedlineHint => 'Pérdidas de un coaxial, ROE en el equipo, longitudes de tramos';

  @override
  String get toolsFeedlineCable => 'Cable';

  @override
  String get toolsFeedlineLength => 'Longitud (m)';

  @override
  String get toolsFeedlineFrequency => 'Frecuencia (MHz)';

  @override
  String get toolsFeedlineSwr => 'ROE en la antena';

  @override
  String get toolsFeedlinePower => 'Potencia entregada a la línea (W)';

  @override
  String get toolsFeedlineInvalid => 'Longitud ≥ 0, frecuencia y potencia > 0, ROE ≥ 1';

  @override
  String get toolsFeedlineMatchedLoss => 'Pérdidas con carga adaptada';

  @override
  String get toolsFeedlineTotalLoss => 'Pérdidas con esta ROE';

  @override
  String get toolsFeedlineSwrAtRadio => 'ROE vista desde el equipo';

  @override
  String get toolsFeedlinePowerAtAntenna => 'Potencia en la antena';

  @override
  String get toolsFeedlineElectricalLength => 'Longitud eléctrica';

  @override
  String get toolsFeedlineSections => 'Tramos de línea a esta frecuencia';

  @override
  String get toolsFeedlineImpedance => 'Impedancia';

  @override
  String get toolsFeedlineVelocityFactor => 'Factor de velocidad';

  @override
  String get toolsFeedlineQuarterWave => 'Cuarto de onda (λ/4)';

  @override
  String get toolsFeedlineHalfWave => 'Media onda (λ/2)';

  @override
  String get toolsFeedlineNote => 'Atenuaciones nominales: el cable real, sus conectores y su edad añaden más. Las pérdidas con ROE incluyen los viajes adicionales de la potencia reflejada por la línea.';

  @override
  String get toolsLinkTitle => 'Balance de enlace';

  @override
  String get toolsLinkHint => 'Horizonte radioeléctrico, pérdidas en espacio libre y señal recibida';

  @override
  String get toolsLinkHorizonSection => 'Horizonte radioeléctrico';

  @override
  String get toolsLinkHeightA => 'Altura de tu antena (m)';

  @override
  String get toolsLinkHeightB => 'Altura de su antena (m)';

  @override
  String get toolsLinkInvalidHeight => 'Alturas ≥ 0';

  @override
  String get toolsLinkHorizonA => 'Tu horizonte';

  @override
  String get toolsLinkHorizonB => 'Su horizonte';

  @override
  String get toolsLinkLineOfSight => 'Alcance en visión directa';

  @override
  String get toolsLinkPathSection => 'Trayecto';

  @override
  String get toolsLinkPower => 'Potencia del transmisor (W)';

  @override
  String get toolsLinkTxLoss => 'Pérdidas de la línea (dB)';

  @override
  String get toolsLinkTxGain => 'Ganancia de tu antena (dBi)';

  @override
  String get toolsLinkRxGain => 'Ganancia de su antena (dBi)';

  @override
  String get toolsLinkFrequency => 'Frecuencia (MHz)';

  @override
  String get toolsLinkDistance => 'Distancia (km)';

  @override
  String get toolsLinkInvalid => 'Potencia, frecuencia y distancia > 0; pérdidas de línea ≥ 0; las ganancias deben ser números';

  @override
  String get toolsLinkEirp => 'PIRE';

  @override
  String get toolsLinkErp => 'PRA';

  @override
  String get toolsLinkPathLoss => 'Pérdidas en espacio libre';

  @override
  String get toolsLinkReceived => 'Señal en el otro extremo';

  @override
  String get toolsLinkReceivedVoltage => 'Tensión en el otro extremo (50 Ω)';

  @override
  String get toolsLinkSMeter => 'S-meter';

  @override
  String get toolsLinkBeyondHorizon => 'Más allá del horizonte radioeléctrico para estas alturas';

  @override
  String get toolsLinkNote => 'Valores en espacio libre: el terreno, edificios, árboles y el suelo añaden pérdidas, así que es el mejor caso. La PRA se refiere a un dipolo y la PIRE a un radiador isotrópico, con 2,15 dB de diferencia.';

  @override
  String get toolsCircuitTitle => 'Circuitos de RF';

  @override
  String get toolsCircuitHint => 'Resonancia y reactancia LC, atenuadores, redes de adaptación';

  @override
  String get toolsCircuitResonanceSection => 'Circuito resonante';

  @override
  String get toolsCircuitFrequency => 'Frecuencia (MHz)';

  @override
  String get toolsCircuitInductance => 'Inductancia (µH)';

  @override
  String get toolsCircuitCapacitance => 'Capacidad (pF)';

  @override
  String get toolsCircuitInductanceResult => 'Inductancia';

  @override
  String get toolsCircuitCapacitanceResult => 'Capacidad';

  @override
  String get toolsCircuitResonanceHelp => 'Introduce dos valores; el tercero se calcula.';

  @override
  String get toolsCircuitInvalid => 'Los valores deben ser > 0';

  @override
  String get toolsCircuitResonantFrequency => 'Frecuencia de resonancia';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return 'Reactancia inductiva a $frequency';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return 'Reactancia capacitiva a $frequency';
  }

  @override
  String get toolsCircuitAttenuatorSection => 'Atenuador';

  @override
  String get toolsCircuitAttenuation => 'Atenuación (dB)';

  @override
  String get toolsCircuitImpedance => 'Impedancia (Ω)';

  @override
  String get toolsCircuitPiSeries => 'π: resistencia en serie';

  @override
  String get toolsCircuitPiShunt => 'π: resistencia a masa en cada extremo';

  @override
  String get toolsCircuitTeeSeries => 'T: resistencia en serie en cada extremo';

  @override
  String get toolsCircuitTeeShunt => 'T: resistencia a masa';

  @override
  String get toolsCircuitPadSection => 'Red de adaptación de pérdida mínima';

  @override
  String get toolsCircuitPadHigh => 'Impedancia mayor (Ω)';

  @override
  String get toolsCircuitPadLow => 'Impedancia menor (Ω)';

  @override
  String get toolsCircuitPadInvalid => 'Ambas impedancias deben ser > 0 y distintas';

  @override
  String get toolsCircuitPadSeries => 'Resistencia en serie (lado de mayor impedancia)';

  @override
  String get toolsCircuitPadShunt => 'Resistencia en paralelo (lado de menor impedancia)';

  @override
  String get toolsCircuitPadLoss => 'Pérdidas';

  @override
  String get toolsCircuitNote => 'Los valores de resistencia son exactos; elige los valores normalizados más cercanos y compruébalos con un polímetro. La red es la mínima pérdida que puede lograr una red resistiva entre dos impedancias, 5,7 dB de 75 Ω a 50 Ω.';

  @override
  String get toolsMatchTitle => 'Adaptación en L';

  @override
  String get toolsMatchHint => 'Valores de bobina y condensador para adaptar una antena a la línea';

  @override
  String get toolsMatchFrequency => 'Frecuencia (MHz)';

  @override
  String get toolsMatchResistance => 'Resistencia de la antena R (Ω)';

  @override
  String get toolsMatchReactance => 'Reactancia de la antena X (Ω)';

  @override
  String get toolsMatchReference => 'Impedancia de la línea Z₀ (Ω)';

  @override
  String get toolsMatchInvalid => 'Frecuencia, resistencia e impedancia de línea > 0; la reactancia debe ser un número';

  @override
  String get toolsMatchSwrBefore => 'ROE antes de adaptar';

  @override
  String get toolsMatchAlreadyMatched => 'Ya adaptada; no hace falta red.';

  @override
  String toolsMatchSolution(int index, String kind) {
    return 'Solución $index · $kind';
  }

  @override
  String get toolsMatchLowPass => 'paso bajo';

  @override
  String get toolsMatchHighPass => 'paso alto';

  @override
  String get toolsMatchSeriesAtAntenna => 'En serie con la antena';

  @override
  String get toolsMatchSeriesAtRadio => 'En serie con el equipo';

  @override
  String get toolsMatchShuntAcrossAntenna => 'En paralelo en la antena';

  @override
  String get toolsMatchShuntAcrossRadio => 'En paralelo en el equipo';

  @override
  String get toolsMatchQ => 'Q cargado';

  @override
  String get toolsMatchNoElement => 'No hace falta componente aquí';

  @override
  String get toolsMatchNote => 'Se suponen componentes sin pérdidas. «En serie» va entre ambos lados; «en paralelo» entre la línea y masa. La forma paso bajo también atenúa armónicos; la paso alto suele necesitar componentes más pequeños.';

  @override
  String get learnReceiveTitle => 'Recepción';

  @override
  String get learnListen => 'Reproduciendo';

  @override
  String get learnReady => 'Listo';

  @override
  String get learnReplay => 'Repetir audio';

  @override
  String get learnAnswerHint => 'Escribe lo que has oído';

  @override
  String get learnSubmit => 'Comprobar';

  @override
  String get learnNext => 'Siguiente';

  @override
  String get learnFinish => 'Finalizar';

  @override
  String get learnDone => 'Hecho';

  @override
  String get learnBackspace => 'Eliminar';

  @override
  String get learnSpace => 'Espacio';

  @override
  String get learnSent => 'Transmitido';

  @override
  String get learnYourCopy => 'Tu recepción';

  @override
  String get learnRoundPerfect => '¡Recepción perfecta!';

  @override
  String get learnSessionSummary => 'Resumen de la sesión';

  @override
  String get learnLessonPassed => 'Lección superada';

  @override
  String get learnLessonNotPassed => 'Sigue practicando: el 90% desbloquea el siguiente carácter';

  @override
  String get learnWeakChars => 'Por mejorar';

  @override
  String get learnConfusions => 'Confusiones';

  @override
  String get learnNoFeedbackWarning => 'Sonido, destellos y vibración desactivados: la pantalla parpadeará en su lugar.';

  @override
  String get learnStraightKeyLabel => 'LLAVE';

  @override
  String get learnDitLabel => 'PUNTO';

  @override
  String get learnDahLabel => 'RAYA';

  @override
  String get learnSettingsTitle => 'Ajustes de entrenamiento';

  @override
  String get learnCharacterSpeed => 'Velocidad de los caracteres';

  @override
  String get learnFarnsworth => 'Espaciado Farnsworth';

  @override
  String get learnFarnsworthHelp => 'Los caracteres siguen siendo rápidos; sus intervalos se alargan hasta esta velocidad.';

  @override
  String get learnEffectiveSpeed => 'Velocidad efectiva';

  @override
  String get learnTone => 'Tono';

  @override
  String get learnPlaySample => 'Reproducir ejemplo';

  @override
  String get learnSessionLength => 'Caracteres por sesión';

  @override
  String get learnFeedback => 'Respuesta sensorial';

  @override
  String get learnSound => 'Sonido';

  @override
  String get learnFlash => 'Destello de pantalla';

  @override
  String get learnHaptic => 'Vibración';

  @override
  String get referenceReferenceTitle => 'Referencia de Morse';

  @override
  String get referenceTranslatorTitle => 'Traductor';

  @override
  String get referencePlay => 'Reproducir';

  @override
  String get referenceStop => 'Detener';

  @override
  String get referenceClear => 'Borrar';

  @override
  String get referenceClose => 'Cerrar';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => 'Buscar caracteres, señales de procedimiento, códigos Q…';

  @override
  String get referenceClearSearch => 'Borrar búsqueda';

  @override
  String get referenceNoResults => 'No hay resultados para tu búsqueda.';

  @override
  String get referenceCategories => 'Todas las categorías';

  @override
  String get referenceSectionAlphabet => 'Alfabeto';

  @override
  String get referenceSectionPunctuation => 'Puntuación';

  @override
  String get referenceSectionProsigns => 'Señales de procedimiento';

  @override
  String get referenceSectionQCodes => 'Códigos Q';

  @override
  String get referenceSectionAbbreviations => 'Abreviaturas CW';

  @override
  String get referenceSectionKoch => 'Orden Koch';

  @override
  String get referenceAlphabetHint => 'Selecciona una tarjeta para escuchar el carácter y ver su regla mnemotécnica, si la tiene.';

  @override
  String get referenceKochHint => 'Orden de introducción de caracteres del método Koch (secuencia LCWO). Empieza con K y M; añade uno al alcanzar un 90% de recepción correcta.';

  @override
  String get referenceMnemonicTitle => 'Regla mnemotécnica';

  @override
  String get referenceMeaningLabel => 'Significado';

  @override
  String get referencePlaybackSettings => 'Ajustes de reproducción';

  @override
  String get referenceCharacterSpeed => 'Velocidad de los caracteres';

  @override
  String get referenceFarnsworth => 'Espaciado Farnsworth';

  @override
  String get referenceFarnsworthHelp => 'Los caracteres mantienen su velocidad; los intervalos se alargan hasta la velocidad efectiva.';

  @override
  String get referenceEffectiveSpeed => 'Velocidad efectiva';

  @override
  String get referenceTone => 'Tono';

  @override
  String get referenceModeTextToMorse => 'Texto → Morse';

  @override
  String get referenceModeMorseToText => 'Morse → Texto';

  @override
  String get referenceModeKey => 'Transmitir';

  @override
  String get referenceTextInputLabel => 'Texto';

  @override
  String get referenceTextInputHint => 'Escribe el texto que quieres codificar…';

  @override
  String get referencePatternOutputLabel => 'Morse';

  @override
  String get referenceCopyPattern => 'Copiar código';

  @override
  String get referencePatternCopied => 'Código copiado';

  @override
  String get referencePatternInputLabel => 'Morse';

  @override
  String get referencePatternInputHint => 'Escribe . y -, un espacio entre letras y / entre palabras';

  @override
  String get referenceTextOutputLabel => 'Texto';

  @override
  String get referenceCopyText => 'Copiar texto';

  @override
  String get referenceTextCopied => 'Texto copiado';

  @override
  String get referenceUnknownPatternHelp => 'Los códigos sin carácter correspondiente se muestran como <código>.';

  @override
  String get referenceKeypadDit => 'Punto';

  @override
  String get referenceKeypadDah => 'Raya';

  @override
  String get referenceKeypadCharGap => 'Intervalo entre letras';

  @override
  String get referenceKeypadWordGap => 'Intervalo entre palabras';

  @override
  String get referenceKeypadBackspace => 'Retroceso';

  @override
  String get referenceKeyHint => 'Mantén pulsada la llave para transmitir. Con un teclado, mantén Espacio.';

  @override
  String get referenceKeyLabel => 'LLAVE';

  @override
  String get referenceKeyDecodedLabel => 'Decodificado';

  @override
  String get referenceKeyPendingLabel => 'Transmitiendo';

  @override
  String get listenTitle => 'Escuchar';

  @override
  String get listenStart => 'Iniciar';

  @override
  String get listenStop => 'Detener';

  @override
  String get listenStarting => 'Iniciando micrófono...';

  @override
  String get listenClear => 'Borrar texto';

  @override
  String get listenCopy => 'Copiar texto';

  @override
  String get listenCopied => 'Texto decodificado copiado';

  @override
  String get listenSettings => 'Ajustes de escucha';

  @override
  String get listenDecoded => 'Decodificación en directo';

  @override
  String get listenEmptyHint => 'Acerca el micrófono a un tono Morse. El texto decodificado aparecerá aquí.';

  @override
  String get listenIdleHint => 'Toca Iniciar para escuchar un tono Morse.';

  @override
  String get listenNotListening => 'Escucha inactiva';

  @override
  String get listenPending => 'Recibiendo';

  @override
  String get listenSpeed => 'Velocidad';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => 'Señal';

  @override
  String get listenToneOn => 'Tono';

  @override
  String get listenTone => 'Frecuencia del tono';

  @override
  String get listenToneLocked => 'Tono fijado';

  @override
  String get listenToneSearching => 'Buscando';

  @override
  String get listenToneManual => 'Manual';

  @override
  String get listenAutoTune => 'Sintonización automática';

  @override
  String get listenAutoTuneHelp => 'Sigue el tono más fuerte entre 400 y 1000 Hz. Arrastra el control para sintonizar manualmente.';

  @override
  String get listenRetune => 'Automático';

  @override
  String get listenBlockSize => 'Bloque de análisis';

  @override
  String get listenBlockSizeHelp => 'Los bloques pequeños sitúan los bordes de los elementos con más precisión, pero captan más ruido. 256 muestras (5,3 ms) sirven para 5–40 WPM.';

  @override
  String get listenMinElement => 'Elemento más corto';

  @override
  String get listenMinElementHelp => 'Los tonos y pausas más cortos se ignoran como chasquidos y cortes de señal.';

  @override
  String get listenPermissionDenied => 'Se denegó el acceso al micrófono. Permítelo en los ajustes del sistema e inténtalo de nuevo.';

  @override
  String get listenPermissionRetry => 'Intentar de nuevo';

  @override
  String get listenStartFailed => 'No se pudo iniciar el micrófono.';

  @override
  String get listenNoInput => 'No se encontró ningún micrófono. Conecta uno e inténtalo de nuevo.';

  @override
  String get listenStreamFailed => 'El micrófono se detuvo inesperadamente. Inténtalo de nuevo.';

  @override
  String listenWpmValue(int wpm) {
    return '$wpm WPM';
  }

  @override
  String listenHzValue(int hz) {
    return '$hz Hz';
  }

  @override
  String listenBlockSamples(int samples, String ms) {
    return '$samples muestras ($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => 'La escucha se detuvo mientras la aplicación estaba en segundo plano.';

  @override
  String get notificationOpen => 'Abrir';

  @override
  String get notificationChannelMessages => 'Mensajes';

  @override
  String get notificationChannelMessagesDescription => 'Nuevos mensajes Morse de amigos y grupos';

  @override
  String get notificationChannelFriendRequests => 'Solicitudes de amistad';

  @override
  String get notificationChannelFriendRequestsDescription => 'Alguien quiere añadirte como amigo';

  @override
  String get notificationChannelGroupInvites => 'Invitaciones a grupos';

  @override
  String get notificationChannelGroupInvitesDescription => 'Un amigo te ha invitado a un grupo';

  @override
  String get notificationNewMessage => 'Nuevo mensaje';

  @override
  String get notificationFriendRequestTitle => 'Nueva solicitud de amistad';

  @override
  String get accountNewPasswordRequired => 'Introduce una nueva contraseña';

  @override
  String get accountToxIdQrSemantics => 'Código QR del Tox ID';

  @override
  String get accountBackupSaveDialogTitle => 'Guardar copia de DitMesh';

  @override
  String get accountBackupShareSubject => 'Copia de seguridad de identidad DitMesh';

  @override
  String get accountBackupChooseDialogTitle => 'Elegir copia de DitMesh';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes nuevos',
      one: '$count mensaje nuevo',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return 'Solicitud de amistad de $name';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name: $message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return 'Invitación a $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name te ha invitado';
  }

  @override
  String desktopTrayShow(String app) {
    return 'Mostrar $app';
  }

  @override
  String desktopTrayHide(String app) {
    return 'Ocultar $app';
  }

  @override
  String get desktopTraySoundOn => 'Sonido activado';

  @override
  String get desktopTraySoundOff => 'Sonido desactivado';

  @override
  String desktopTrayQuit(String app) {
    return 'Salir de $app';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes sin leer',
      one: '$count mensaje sin leer',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => 'Activado';

  @override
  String get listenStateOff => 'Desactivado';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Quedan $count bytes',
      one: 'Queda $count byte',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count miembros',
      one: '$count miembro',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return 'Amigos ($count)';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return 'Solicitudes de amistad ($count)';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return 'Invitaciones a grupos ($count)';
  }

  @override
  String chatMembersTitleCount(int count) {
    return 'Miembros · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return 'Invitado por $name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name (tú)';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label: $value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return 'Código telegráfico chino: $codes';
  }

  @override
  String get referenceTelegraphMainland => 'China continental 1983';

  @override
  String get referenceTelegraphTaiwan => 'Taiwán / Hong Kong';

  @override
  String get referenceTelegraphNone => 'No figura en este código';

  @override
  String get appearanceTitle => 'Apariencia';

  @override
  String get appearanceStyles => 'Estilo de interfaz';

  @override
  String get appearanceChoose => 'Elige un estilo, previsualízalo y aplícalo';

  @override
  String get appearanceMode => 'Brillo';

  @override
  String get appearancePreview => 'Vista previa';

  @override
  String get appearanceApply => 'Aplicar estilo';

  @override
  String get appearanceRestore => 'Restaurar valores predeterminados';

  @override
  String get appearanceApplied => 'Apariencia guardada';

  @override
  String get appearanceSaveFailed => 'No se pudo guardar la apariencia. Inténtalo de nuevo.';

  @override
  String get appearanceClassic => 'Manual de latón';

  @override
  String get appearanceWhite => 'Blanco minimalista';

  @override
  String get appearanceRadio => 'Radio nocturna';

  @override
  String get appearanceCartoon => 'Dibujos frescos';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceDark => 'Oscuro';

  @override
  String get appearanceSubtitle => 'Cinco estilos con modos claro y oscuro';

  @override
  String get chatHistoryConversationHideFailed => 'Se borró el historial local. No se pudo ocultar la conversación.';

  @override
  String get chatHistorySendPending => 'Espera a que termine la operación en curso o cancela los mensajes en cola. Luego inténtalo de nuevo.';

  @override
  String get chatClearHistoryBody => '¿Eliminar el historial de esta conversación de este dispositivo? Las copias de otros dispositivos no se verán afectadas. No se puede deshacer.';

  @override
  String get chatLoadEarlier => 'Cargar mensajes anteriores';

  @override
  String get chatHistoryLoadFailed => 'No se pudieron cargar los mensajes anteriores. Toca para reintentar.';

  @override
  String get chatRetryHistory => 'Reintentar';

  @override
  String chatNewMessages(int count) {
    return '$count mensajes nuevos';
  }

  @override
  String get chatSelfMe => 'Yo';

  @override
  String get chatSelfLocalOnly => 'Guardado solo en este dispositivo';

  @override
  String get chatSelfContactSubtitle => 'Borradores, práctica y notas · nunca se envían';

  @override
  String get learnLeaveDrillTitle => '¿Salir de esta sesión?';

  @override
  String get learnLeaveDrillBody => 'Las rondas de esta sesión no se guardarán.';

  @override
  String get learnLeaveDrillConfirm => 'Salir';

  @override
  String get chatScanQrPermissionDenied => 'DitMesh necesita acceso a la cámara para escanear un código QR. Permítelo en los ajustes del sistema.';

  @override
  String get chatScanQrCameraUnavailable => 'La cámara no está disponible en este dispositivo.';

  @override
  String get learnReplayAssistedNote => 'Repetido: esta sesión cuenta como práctica, pero no desbloquea lecciones ni actualiza repasos.';

  @override
  String get messageStatusCancelled => 'Cancelado: nunca se envió';

  @override
  String get chatMessageLearnActions => 'Acciones del mensaje';

  @override
  String get chatPracticeMessage => 'Practicar este mensaje';

  @override
  String get chatListenOnly => 'Entrenamiento solo de escucha';

  @override
  String get chatListenOnlyHidden => 'Solo escucha: pulsa reproducir';

  @override
  String get chatPracticeTitle => 'Práctica de copia';

  @override
  String chatPracticeUnsupported(String chars) {
    return 'Este mensaje tiene caracteres sin código Morse: $chars. Se omitirán.';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return 'Se pueden practicar $count símbolos.';
  }

  @override
  String get chatPracticeNothingTrainable => 'Nada en este mensaje se puede practicar en Morse.';

  @override
  String get chatPracticeConfirm => 'Practicar el resto';

  @override
  String get chatPracticeHint => 'Pista';

  @override
  String chatPracticeHintShown(String symbols) {
    return 'Pista: $symbols …';
  }

  @override
  String get chatPracticeAssisted => 'Con ayuda: cuenta como práctica, no para repasos ni consejo de velocidad.';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '$wrong incorrectos · $missed omitidos · $extra de más';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return 'Practicar errores: $symbols';
  }

  @override
  String get chatSearchMessages => 'Buscar mensajes';

  @override
  String get chatSearchHint => 'Buscar en esta conversación';

  @override
  String get chatSearchAnyone => 'Todos los remitentes';

  @override
  String get chatSearchMe => 'Yo';

  @override
  String get chatSearchThem => 'La otra persona';

  @override
  String get chatSearchAnyDate => 'Cualquier fecha';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => 'Guardados';

  @override
  String get chatSearchNoResults => 'No hay mensajes que coincidan.';

  @override
  String get chatSearchMore => 'Cargar más';

  @override
  String get chatAddBookmark => 'Guardar';

  @override
  String get chatRemoveBookmark => 'Quitar de guardados';

  @override
  String get chatBookmarked => 'Guardado';

  @override
  String get chatBookmarkFailed => 'No se pudo guardar.';

  @override
  String get chatRetrySend => 'Reintentar envío';

  @override
  String get chatCancelSend => 'Cancelar envío';

  @override
  String get chatRetryQueued => 'En cola de nuevo. Se enviará cuando tu contacto esté en línea.';

  @override
  String get chatSendCancelled => 'Cancelado. El mensaje no se envió.';

  @override
  String get chatRetryNotNeeded => 'Este mensaje ya no está fallido.';

  @override
  String get chatCancelTooLate => 'Demasiado tarde: el mensaje ya salió y puede llegar.';

  @override
  String get chatSendControlUnavailable => 'No disponible para este mensaje.';

  @override
  String get chatSendControlFailed => 'No funcionó. El mensaje mantiene su estado; inténtalo de nuevo.';

  @override
  String get workbenchTitle => 'Banco de grabaciones';

  @override
  String get workbenchOpen => 'Grabaciones';

  @override
  String get workbenchImport => 'Importar grabación';

  @override
  String get workbenchEmpty => 'Importa una grabación WAV para repetirla, decodificarla y copiarla. No hace falta micrófono.';

  @override
  String get workbenchFormats => 'WAV, PCM de 16 bits, mono o estéreo, 8/16/44,1/48 kHz; hasta 50 MB y 20 minutos.';

  @override
  String get workbenchBackupNote => 'Las grabaciones se quedan en este dispositivo y no entran en la copia de la identidad salvo que elijas incluirlas al exportar. Los títulos, notas y posiciones de las selecciones guardadas siempre se copian.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => 'mono';

  @override
  String get workbenchStereo => 'estéreo';

  @override
  String get workbenchTruncated => 'El archivo termina antes de tiempo; solo se usa el audio presente.';

  @override
  String get workbenchErrorNotWav => 'No es un archivo WAV.';

  @override
  String get workbenchErrorFormat => 'Por ahora solo se admite WAV PCM de 16 bits (no MP3, AAC ni WAV en coma flotante).';

  @override
  String get workbenchErrorChannels => 'Solo se admiten grabaciones mono o estéreo.';

  @override
  String get workbenchErrorRate => 'Frecuencia de muestreo no admitida. Usa 8, 16, 44,1 o 48 kHz.';

  @override
  String get workbenchErrorDamaged => 'El archivo está dañado o incompleto.';

  @override
  String get workbenchErrorTooLarge => 'El archivo supera los 50 MB.';

  @override
  String get workbenchErrorTooLong => 'La grabación dura más de 20 minutos.';

  @override
  String get workbenchErrorIo => 'No se pudo leer el archivo.';

  @override
  String get workbenchErrorMissing => 'Falta el archivo de la grabación.';

  @override
  String get workbenchStart => 'Inicio (s)';

  @override
  String get workbenchEnd => 'Fin (s)';

  @override
  String get workbenchSelectAll => 'Seleccionar todo';

  @override
  String get workbenchPlay => 'Reproducir selección';

  @override
  String get workbenchStop => 'Detener';

  @override
  String get workbenchLoop => 'Repetir';

  @override
  String get workbenchPlayLimit => 'De una selección más larga solo se reproducen los primeros 5 minutos.';

  @override
  String get workbenchAutoTune => 'Buscar el tono automáticamente';

  @override
  String workbenchManualTone(int hz) {
    return 'Tono: $hz Hz';
  }

  @override
  String get workbenchDecode => 'Decodificar selección';

  @override
  String get workbenchCancel => 'Cancelar';

  @override
  String workbenchDecoding(int percent) {
    return 'Decodificando… $percent %';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return 'Tono $hz Hz · unas $wpm PPM';
  }

  @override
  String get workbenchToneNotLocked => 'No se encontró un tono estable; prueba el ajuste manual.';

  @override
  String get workbenchNoText => 'No se decodificó nada en esta selección.';

  @override
  String workbenchUnknown(String patterns) {
    return 'Patrones desconocidos: $patterns';
  }

  @override
  String get workbenchEdgeCut => 'Un símbolo en el borde de la selección está cortado y puede ser erróneo.';

  @override
  String get workbenchToneNote => 'Fijar el tono no es una medida de confianza; comprueba el texto de oído.';

  @override
  String get workbenchModeDecoder => 'Decodificador';

  @override
  String get workbenchModeCopy => 'Copiarlo yo';

  @override
  String get workbenchDecoderHidden => 'El texto del decodificador está oculto mientras copias.';

  @override
  String get workbenchShowDecoder => 'Mostrar texto del decodificador';

  @override
  String get workbenchReference => 'Texto de referencia (opcional)';

  @override
  String get workbenchReferenceHelp => 'Pega el texto enviado; si no, tu copia se compara con la salida del decodificador.';

  @override
  String get workbenchAgainstDecoder => 'Comparado con la salida del decodificador, que también puede fallar.';

  @override
  String get workbenchSave => 'Guardar selección';

  @override
  String get workbenchSaveTitle => 'Título';

  @override
  String get workbenchSaveNote => 'Nota';

  @override
  String get workbenchSaved => 'Selección guardada';

  @override
  String get workbenchSaveFailed => 'No se pudo guardar la selección.';

  @override
  String get workbenchLibrary => 'Selecciones guardadas';

  @override
  String get workbenchLibraryEmpty => 'Aún no hay selecciones guardadas.';

  @override
  String get workbenchMissing => 'Falta el archivo: vuelve a elegirlo o borra la entrada.';

  @override
  String get workbenchRelink => 'Elegir el archivo de nuevo';

  @override
  String get workbenchDelete => 'Eliminar';

  @override
  String get guestTryLearning => 'Probar a aprender primero';

  @override
  String get guestBanner => 'Modo invitado: el progreso queda en este dispositivo. El chat necesita una identidad.';

  @override
  String get guestGetIdentity => 'Configurar identidad';

  @override
  String get guestIdentityTitle => 'Se necesita una identidad';

  @override
  String get guestIdentityBody => 'Chatear por Tox necesita tu propia identidad. Crea una nueva, restaura una copia o desbloquea la de este dispositivo. Tu progreso como invitado pasa automáticamente a una identidad nueva.';

  @override
  String get guestClearData => 'Borrar datos de invitado';

  @override
  String get guestClearDataBody => 'Borra el progreso, los planes y los materiales que creaste como invitado en este dispositivo. No afecta a ninguna identidad.';

  @override
  String get guestClearConfirm => 'Borrar';

  @override
  String get guestCleared => 'Datos de invitado borrados.';

  @override
  String get guestClearFailed => 'No se pudieron borrar los datos.';

  @override
  String get guestMigrationFailed => 'Tu identidad está lista, pero tu progreso de invitado aún no se ha movido. Sigue seguro en este dispositivo.';

  @override
  String get guestChoiceBody => 'También tienes progreso de invitado. Se usa el progreso de la identidad restaurada; no se combinó nada.';

  @override
  String get guestChoiceKeep => 'Mantener el restaurado';

  @override
  String get guestChoiceUseGuest => 'Usar el progreso de invitado';

  @override
  String get chatJumpToLatest => 'Mensajes más recientes';

  @override
  String get chatMessageGone => 'Ese mensaje ya no está en esta conversación.';

  @override
  String get chatListenOnlyPreview => 'Mensaje nuevo: escúchalo para copiarlo';

  @override
  String get accountBackupMediaTitle => '¿Incluir las grabaciones guardadas?';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '$count grabaciones guardadas ($size MB). Sus títulos, notas y posiciones siempre están en la copia; el audio solo si lo incluyes.';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return 'Las grabaciones guardadas ($size MB) son demasiado grandes para la copia; solo se incluyen títulos, notas y posiciones.';
  }

  @override
  String get accountBackupMediaInclude => 'Incluir grabaciones';

  @override
  String get accountBackupMediaSkip => 'Sin grabaciones';

  @override
  String get diagTitle => 'Diagnóstico de conexión';

  @override
  String get diagScopeIdentity => 'Todas las conversaciones de esta identidad';

  @override
  String get diagScopeConversation => 'Solo esta conversación';

  @override
  String get diagOpenSubtitle => 'Por qué hay mensajes en espera y cómo reconectar';

  @override
  String get diagBannerDetails => 'Detalles';

  @override
  String get diagSummaryNoIdentity => 'No hay ninguna identidad abierta, así que no hay conexión que revisar.';

  @override
  String get diagSummaryOnlinePeerOnline => 'Estás conectado a la red Tox y este contacto está en línea. Los mensajes le llegan directamente.';

  @override
  String get diagSummaryOnlinePeerOffline => 'Estás conectado, pero este contacto está desconectado. Los mensajes esperan en la bandeja de salida de este dispositivo y se envían cuando el contacto se conecte.';

  @override
  String get diagSummaryOnline => 'Estás conectado a la red Tox.';

  @override
  String get diagSummaryConnecting => 'Conectando a la red Tox. Puede tardar un minuto tras iniciar la app o cambiar de red.';

  @override
  String get diagSummaryOffline => 'No estás conectado a la red Tox. No se puede enviar ni recibir nada hasta que vuelva la conexión.';

  @override
  String get diagLocalLabel => 'Tu conexión';

  @override
  String diagSinceChanged(String time) {
    return 'Desde $time';
  }

  @override
  String diagSinceFirst(String time) {
    return 'Observado desde $time';
  }

  @override
  String diagSinceResumed(String time) {
    return 'Observado desde que volviste a la app a las $time';
  }

  @override
  String get diagLastOnlineLabel => 'Última conexión observada';

  @override
  String get diagLastOnlineNow => 'Conectado ahora';

  @override
  String get diagLastOnlineNone => 'Aún no se ha observado ninguna conexión.';

  @override
  String get diagLastOnlineHint => 'Cuándo vio este dispositivo su propia conexión por última vez. No indica cuándo un mensaje llegó a alguien.';

  @override
  String get diagPeerLabel => 'Contacto';

  @override
  String get diagUnknown => 'Desconocido';

  @override
  String get diagPeerUnknownHint => 'La presencia de un contacto solo se ve mientras estás conectado.';

  @override
  String get diagPeerGroupHint => 'La presencia de los miembros se muestra en la lista de miembros.';

  @override
  String get diagPendingLabel => 'Pendiente de envío';

  @override
  String get diagPendingNone => 'Nada pendiente';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes',
      one: '1 mensaje',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return 'La más antigua, en cola desde $time';
  }

  @override
  String get diagPendingUnknown => 'Desconocido hasta que el chat se conecte';

  @override
  String get diagPendingHint => 'Los mensajes en cola permanecen en este dispositivo y se envían solos cuando el contacto está disponible. El diagnóstico nunca los descarta ni los reenvía.';

  @override
  String get diagReconnect => 'Reconectar este dispositivo';

  @override
  String get diagReconnecting => 'Reconectando…';

  @override
  String diagReconnectFailed(String reason) {
    return 'No se pudo reconectar: $reason';
  }

  @override
  String get diagReconnectNote => 'Reconectar reinicia el intento de conexión. Aun así puede tardar en conectarse; esta página se actualiza cuando ocurra.';

  @override
  String get diagAboutTitle => 'Cómo se conecta DitMesh';

  @override
  String get diagAboutBody => 'Los mensajes se intercambian directamente mediante Tox, sin servidor central de mensajería. Los nodos públicos de arranque permiten entrar en la red. Ambos deben estar en línea para la entrega. DitMesh se reconecta al volver del segundo plano.';

  @override
  String get diagDetailsTitle => 'Detalles técnicos';

  @override
  String get diagDetailIdentity => 'Identidad';

  @override
  String get diagDetailStatus => 'Estado';

  @override
  String get diagDetailObserved => 'Observado a las';

  @override
  String get diagDetailQueued => 'Entradas en cola';

  @override
  String get diagDetailError => 'Último código de error';

  @override
  String get backupXTitle => 'Copia cifrada';

  @override
  String get backupXIntro => 'Elige qué llevar a otro dispositivo. Todo el archivo se cifra con una frase de contraseña que defines aquí.';

  @override
  String get backupXCategoryIdentity => 'Identidad y perfil Tox';

  @override
  String get backupXCategoryTraining => 'Progreso y materiales de práctica';

  @override
  String get backupXCategoryChat => 'Historial de chat, incluidas las notas para mí';

  @override
  String get backupXCategoryMeta => 'Borradores, fijados y marcadores';

  @override
  String get backupXCategoryPrefs => 'Preferencias de la app';

  @override
  String get backupXPrefsHint => 'Reproducción, notificaciones, apariencia e idioma. Nunca posiciones de ventana ni asignaciones de teclas.';

  @override
  String get backupXCategoryMedia => 'Grabaciones guardadas';

  @override
  String get backupXMediaHint => 'Desactivado por defecto: las grabaciones pueden ser grandes. Sin ellas solo se llevan títulos y notas.';

  @override
  String get backupXCategoryPending => 'Mensajes sin enviar';

  @override
  String get backupXPendingHint => 'Vuelven solo para revisarlos y nunca se envían automáticamente.';

  @override
  String get backupXRequired => 'Obligatorio';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos',
      one: '1 elemento',
    );
    return '$_temp0 · $size';
  }

  @override
  String backupXSizeKb(String size) {
    return '$size KB';
  }

  @override
  String backupXSizeMb(String size) {
    return '$size MB';
  }

  @override
  String backupXMediaTooLarge(String size) {
    return 'Demasiado grande para incluir ($size)';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return 'El historial del chat excluye los mensajes en cola cuya entrega no se ha confirmado ($count).';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones de grupo pendientes para amigos desconectados no se trasladan.',
      one: '1 invitación de grupo pendiente para un amigo desconectado no se traslada.',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => 'Guarda también la contraseña original de tu identidad. Para restaurarla, necesitarás tanto esa contraseña como la frase de contraseña de la copia.';

  @override
  String backupXTotal(String size) {
    return 'Unos $size en total';
  }

  @override
  String get backupXPassphrase => 'Frase de la copia';

  @override
  String get backupXPassphraseConfirm => 'Repite la frase';

  @override
  String get backupXPassphraseHint => 'Al menos 8 caracteres. Es distinta de la contraseña de tu identidad y no se puede recuperar.';

  @override
  String get backupXPassphraseTooShort => 'Usa al menos 8 caracteres';

  @override
  String get backupXPassphraseMismatch => 'Las frases no coinciden';

  @override
  String get backupXExport => 'Crear copia cifrada';

  @override
  String get backupXExporting => 'Creando copia…';

  @override
  String get backupXMigrationNote => '¿Cambias de dispositivo? Cierra DitMesh con esta identidad en el equipo anterior antes de confirmar la restauración en el nuevo. Al terminar se intentará conectar.';

  @override
  String get backupXBusy => 'Tus datos cambiaron mientras se hacía la copia. Inténtalo de nuevo.';

  @override
  String get backupXTooLarge => 'La copia es demasiado grande. Excluye las grabaciones e inténtalo de nuevo.';

  @override
  String get restoreXWrongPassphrase => 'Frase incorrecta, o el archivo se modificó o está incompleto.';

  @override
  String get restoreXUnsupported => 'Esta copia se hizo con una versión más reciente de DitMesh.';

  @override
  String get restoreXCheck => 'Abrir copia';

  @override
  String get restoreXPreviewTitle => 'Contenido de la copia';

  @override
  String restoreXCreated(String date) {
    return 'Creada el $date';
  }

  @override
  String get restoreXIncluded => 'Incluido';

  @override
  String get restoreXExcluded => 'No está en esta copia';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes sin enviar vuelven para revisarlos. No se enviarán automáticamente.',
      one: '1 mensaje sin enviar vuelve para revisarlo. No se enviará automáticamente.',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Había $count mensajes en cola al crear la copia. No están incluidos.',
      one: 'Había un mensaje en cola al crear la copia. No está incluido.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => 'Contraseña de la identidad';

  @override
  String get restoreXIdentityPasswordNote => 'La identidad de esta copia tiene su propia contraseña. Introdúcela también.';

  @override
  String get restoreXConfirmTitle => '¿Reemplazar la identidad de este dispositivo?';

  @override
  String get restoreXConfirmBody => 'La copia reemplaza la identidad y los datos de este dispositivo. Cierra DitMesh con esta identidad en el equipo anterior antes de elegir Reemplazar y restaurar. Este dispositivo intentará conectarse al terminar.';

  @override
  String get restoreXConfirm => 'Reemplazar y restaurar';

  @override
  String get restoreXReportTitle => 'Restauración completada';

  @override
  String get restoreXReportRestored => 'Restaurado';

  @override
  String get restoreXReportNotIncluded => 'No restaurado';

  @override
  String get restoreXReportPrefsFailed => 'No se pudieron aplicar las preferencias; se mantuvieron las anteriores.';

  @override
  String restoreXReportPendingReview(int count) {
    return 'La copia trajo $count mensajes sin enviar. Abre la revisión inferior para comprobarlos.';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes en cola al crear la copia no se incluyeron. Consulta el equipo anterior antes de reenviarlos.',
      one: 'Un mensaje en cola al crear la copia no se incluyó. Consulta el equipo anterior antes de reenviarlo.',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invitaciones de grupo en cola no se reenviaron.',
      one: '1 invitación de grupo en cola no se reenvió.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => 'Si DitMesh sigue usando esta identidad en el equipo anterior, ciérralo ahora.';

  @override
  String get restoreXReportDone => 'Listo';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensajes sin enviar de tu dispositivo anterior',
      one: '1 mensaje sin enviar de tu dispositivo anterior',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => 'Mensajes sin enviar';

  @override
  String get pendingReviewBody => 'Estos mensajes estaban en cola en el dispositivo anterior al crear la copia. Las copias restauradas son para revisar y no se envían automáticamente. Comprueba si el dispositivo anterior los envió antes de repetirlos.';

  @override
  String pendingReviewQueuedAt(String time) {
    return 'En cola desde $time en el dispositivo anterior';
  }

  @override
  String get pendingReviewDismiss => 'Descartar';

  @override
  String get pendingReviewDismissAll => 'Descartar todo';

  @override
  String get pendingReviewEmpty => 'No queda nada por revisar.';

  @override
  String get backupXWizardInside => 'El archivo completo se cifra con la frase que eliges. La identidad siempre se incluye. El entrenamiento y los demás datos se exportan según tu selección. Guarda el archivo y la frase en un lugar seguro fuera de este dispositivo.';

  @override
  String get backupXMeSubtitle => 'Cifra la copia de tu identidad y elige si incluyes chats y progreso.';

  @override
  String get keysTitle => 'Teclas y manipuladores externos';

  @override
  String get keysMeSubtitle => 'Asignación de teclas, paletas y adaptadores USB';

  @override
  String get keysIntro => 'Asigna los dispositivos que generen eventos de teclado, incluidos los adaptadores USB o Bluetooth que emulan un teclado. El perfil guarda esas teclas.';

  @override
  String get keysStandardProfile => 'Estándar';

  @override
  String get keysUnnamed => 'Perfil sin nombre';

  @override
  String get keysEdit => 'Editar';

  @override
  String get keysNewProfile => 'Nuevo perfil';

  @override
  String get keysLimitations => 'No se admiten conexiones directas mediante protocolos propios de manipuladores Bluetooth, MIDI o puertos serie, ni control de firmware o de transmisor. Consulta los adaptadores probados en la documentación.';

  @override
  String get keysEditTitle => 'Perfil de teclas';

  @override
  String get keysName => 'Nombre del perfil';

  @override
  String get keysActionStraight => 'Manipulador vertical';

  @override
  String get keysActionDit => 'Paleta de punto';

  @override
  String get keysActionDah => 'Paleta de raya';

  @override
  String get keysPressKey => 'Pulsa una tecla…';

  @override
  String get keysNone => 'Sin definir';

  @override
  String get keysSet => 'Definir';

  @override
  String keysReserved(String key) {
    return '$key está reservada por el sistema o la app; elige otra tecla.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key ya se usa para $action.';
  }

  @override
  String keysConflictSave(String keys) {
    return 'Cada tecla solo puede hacer una cosa: $keys está asignada dos veces.';
  }

  @override
  String get keysMissing => 'Define las teclas que necesita este modo (ambas paletas en yámbico).';

  @override
  String get keysSwapPaddles => 'Invertir paletas (zurdos)';

  @override
  String get keysKeyerMode => 'Modo del manipulador';

  @override
  String get keysIambicA => 'Yámbico A';

  @override
  String get keysIambicB => 'Yámbico B';

  @override
  String get keysAdapterKeyer => 'El adaptador genera sus propios elementos';

  @override
  String get keysAdapterKeyerHint => 'Para un adaptador con manipulador propio: sus pulsaciones temporizadas se usan tal cual, sin un segundo manipulador yámbico en la app.';

  @override
  String get keysAppSidetone => 'Tono local de la app al manipular';

  @override
  String get keysAppSidetoneHint => 'Desactívalo si el adaptador genera su propio tono. La decodificación no cambia.';

  @override
  String get keysTestTitle => 'Prueba';

  @override
  String get keysTestNote => 'Solo prueba: no se envía nada ni cuenta para tu práctica.';

  @override
  String get keysTestRelease => 'Soltar teclas';

  @override
  String get keysAdapterActive => 'Se usa el manipulador del adaptador: las teclas de paleta actúan como manipulador vertical.';

  @override
  String keysHintCustom(String keys) {
    return 'Teclas: $keys';
  }

  @override
  String get telegraphCodebook => 'Libro de códigos';

  @override
  String get telegraphCodebookMainland => 'China continental';

  @override
  String get telegraphCodebookTaiwan => 'Taiwán';

  @override
  String get telegraphInterpretAction => 'Interpretar como código telegráfico chino';

  @override
  String get telegraphInterpretTitle => 'Interpretación del código telegráfico';

  @override
  String get telegraphInterpretNote => 'Solo se muestra aquí: el mensaje no cambia y no se envía nada.';

  @override
  String get telegraphUnresolved => 'Sin resolver: ningún carácter tiene este código';

  @override
  String get telegraphMalformed => 'No es un grupo de cuatro cifras';

  @override
  String get telegraphNotCode => 'Texto, tal como está';

  @override
  String get telegraphAmbiguous => 'Varios caracteres comparten este código';

  @override
  String get groupPracticeTitle => 'Práctica en grupo';

  @override
  String get groupPracticeIntro => 'El instructor manipula los ejercicios en el chat del grupo como siempre. Cada miembro elige aquí un mensaje de ejercicio y lo copia a su propia velocidad. Las respuestas y puntuaciones se quedan en tu dispositivo; no se envía nada al grupo.';

  @override
  String get groupPracticeNew => 'Nueva sesión';

  @override
  String get groupPracticeTitleField => 'Título';

  @override
  String get groupPracticeCreate => 'Crear';

  @override
  String get groupPracticeInstructor => 'Instructor';

  @override
  String get groupPracticeParticipant => 'Participante';

  @override
  String get groupPracticeInstructorHint => 'Manipula cada ejercicio en el chat del grupo, añádelo aquí como ronda y márcalo; anuncia los turnos en el chat.';

  @override
  String get groupPracticeParticipantHint => 'Añade los mensajes de ejercicio del instructor como rondas y cópialos aquí.';

  @override
  String get groupPracticeLocalNote => 'Solo local: rondas, roles y resultados no se sincronizan con otros miembros, y los mensajes perdidos quizá no lleguen a todos.';

  @override
  String get groupPracticeAddRound => 'Añadir ejercicio';

  @override
  String get groupPracticeNoMessages => 'No hay mensajes adecuados en el historial reciente.';

  @override
  String get groupPracticeNotConnected => 'El historial del grupo no está disponible hasta que el chat se conecte.';

  @override
  String get groupPracticeRoundOpen => 'Pendiente';

  @override
  String get groupPracticeRoundDone => 'Hecho';

  @override
  String get groupPracticeRoundUnavailable => 'No disponible';

  @override
  String get groupPracticeSourceGone => 'El mensaje de ejercicio ya no está en el historial.';

  @override
  String get groupPracticeSourceLoading => 'Buscando el mensaje…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiado: $accuracy % ($count intentos)',
      one: 'Copiado: $accuracy %',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => 'Copiar';

  @override
  String get groupPracticeRemoveRound => 'Quitar ronda';

  @override
  String get groupPracticeSummary => 'Resumen';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '$done de $total rondas hechas';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rondas no disponibles',
      one: '1 ronda no disponible',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return 'Precisión de copia: $accuracy %';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intentos con ayuda',
      one: '1 intento con ayuda',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return 'Para compartir, manipula tú mismo el resultado en el chat del grupo, p. ej. $done/$total $accuracy%. No se envía nada automáticamente.';
  }

  @override
  String get groupPracticeComplete => 'Terminar sesión';

  @override
  String get groupPracticeDeleteTitle => '¿Eliminar esta sesión?';

  @override
  String get groupPracticeDeleteBody => 'Sus rondas y resultados locales se eliminan de este dispositivo. Tu historial de práctica y los mensajes del grupo se conservan.';

  @override
  String get moderationBlock => 'Bloquear';

  @override
  String moderationBlockTitle(String name) {
    return '¿Bloquear a $name?';
  }

  @override
  String get moderationBlockFriendBody => 'Se eliminará de tus amigos y se borrará la conversación. Sus mensajes, solicitudes de amistad e invitaciones a grupos dejarán de aparecer en este dispositivo. No se le avisará.';

  @override
  String get moderationBlockMemberBody => 'Sus mensajes en este grupo dejarán de aparecer en este dispositivo. No se le avisará. Tox da a cada miembro una clave distinta en cada grupo, así que solo se aplica a este grupo.';

  @override
  String get moderationBlocked => 'Bloqueado';

  @override
  String get moderationUnblock => 'Desbloquear';

  @override
  String get moderationUnblocked => 'Desbloqueado';

  @override
  String get moderationBlockedTitle => 'Personas bloqueadas';

  @override
  String get moderationBlockedSubtitle => 'Sus mensajes, solicitudes e invitaciones están ocultos';

  @override
  String get moderationBlockedEmpty => 'No has bloqueado a nadie.';

  @override
  String get moderationBlockedNote => 'El bloqueo funciona en este dispositivo: Tox no tiene servidor central, así que las personas bloqueadas pueden seguir intentándolo, pero aquí no se muestra nada suyo.';

  @override
  String get termsGateTitle => 'Normas de la comunidad';

  @override
  String get termsGateIntro => 'DitMesh envía mensajes directamente mediante Tox, sin un servidor central de mensajería. Acepta estas reglas para empezar:';

  @override
  String get termsGateRuleZero => 'Tolerancia cero: nada de acoso, odio, amenazas, contenido sexual con menores, spam ni nada ilegal.';

  @override
  String get termsGateRuleContacts => 'Los mensajes directos provienen de contactos aceptados. Al entrar en un grupo recibes los mensajes que cualquiera de sus miembros envíe allí.';

  @override
  String get termsGateRuleBlock => 'Bloquea a cualquiera desde una conversación, la lista de miembros de un grupo, una solicitud de amistad o una invitación.';

  @override
  String get termsGateAgree => 'Aceptar y continuar';

  @override
  String get termsGateReadFull => 'Leer las condiciones de uso completas';

  @override
  String get termsGateSaveFailed => 'No se pudo guardar tu respuesta. Inténtalo de nuevo.';

  @override
  String get aboutPrivacyPolicy => 'Política de privacidad';

  @override
  String get aboutTermsOfUse => 'Condiciones de uso';

  @override
  String get aboutSupport => 'Soporte técnico';

  @override
  String get aboutLinkFailed => 'No se pudo abrir el enlace, así que se copió.';

  @override
  String get errorPeerBlocked => 'Has bloqueado a esta persona. Desbloquéala primero en Yo → Personas bloqueadas.';

  @override
  String get offlineClearData => 'Borrar los datos de aprendizaje';

  @override
  String get offlineClearDataBody => 'Borra tu progreso, tus planes y tus materiales de este dispositivo.';

  @override
  String get offlineCleared => 'Datos de aprendizaje borrados.';

  @override
  String get offlineClearFailed => 'No se pudieron borrar los datos de aprendizaje.';

  @override
  String get learnStorageUnavailable => 'No se pudieron abrir tus datos de entrenamiento en este dispositivo. Inténtalo de nuevo.';

  @override
  String get backendStartupFailedTitle => 'Servicio de chat no disponible';

  @override
  String get backendStartupFailedBody => 'DitMesh no pudo iniciar el servicio de red Tox. Comprueba que las bibliotecas nativas estén instaladas y vuelve a intentarlo.';

  @override
  String get bootstrapTitle => 'Red y nodos de arranque';

  @override
  String get bootstrapDescription => 'Los nodos públicos de arranque ayudan a entrar en Tox. Elige aquí los nodos.';

  @override
  String get bootstrapModeAuto => 'Automático';

  @override
  String get bootstrapModeManual => 'Manual';

  @override
  String get bootstrapModeLan => 'Servidor LAN';

  @override
  String get bootstrapAutoDescription => 'Iniciar con nodos integrados y actualizar la lista oficial en segundo plano.';

  @override
  String get bootstrapManualDescription => 'Usar solo el nodo elegido. También puedes introducir un nodo LAN aquí.';

  @override
  String get bootstrapLanDescription => 'Ejecutar un nodo UDP/DHT local en este ordenador para otros dispositivos LAN.';

  @override
  String get bootstrapCurrentNode => 'Nodo de arranque configurado';

  @override
  String get bootstrapNotTested => 'Aún no se ha probado';

  @override
  String get bootstrapHost => 'Host o dirección IP';

  @override
  String get bootstrapPort => 'Puerto UDP';

  @override
  String get bootstrapPublicKey => 'Clave pública DHT';

  @override
  String get bootstrapTestNode => 'Probar nodo';

  @override
  String get bootstrapSaveNode => 'Usar nodo probado';

  @override
  String get bootstrapChooseNode => 'Elegir nodo público';

  @override
  String get bootstrapReachable => 'Respuesta DHT recibida';

  @override
  String get bootstrapUnreachable => 'Sin respuesta DHT';

  @override
  String get bootstrapInvalid => 'Host, puerto o clave pública no válidos';

  @override
  String get bootstrapUdpUnavailable => 'Este dispositivo no puede realizar la prueba UDP. No se ha probado TCP.';

  @override
  String get bootstrapProbeUnavailable => 'No se pudo iniciar la prueba. Esto no indica si el nodo es accesible.';

  @override
  String get bootstrapFallback => 'No se pudo cargar la lista oficial. Se muestran los nodos de reserva integrados.';

  @override
  String get bootstrapMaintainer => 'Responsable';

  @override
  String get bootstrapLocation => 'Ubicación';

  @override
  String get bootstrapLastPing => 'Última comprobación pública';

  @override
  String get bootstrapSwitchTitle => 'Cambiar nodo de arranque';

  @override
  String get bootstrapSwitchQuestion => '¿Usar este nodo?';

  @override
  String get bootstrapNotTestedWarning => 'Este nodo aún no se ha probado en tu dispositivo.';

  @override
  String get bootstrapFailedWarning => 'Este nodo no respondió a la prueba UDP. Puedes elegirlo de todos modos.';

  @override
  String get bootstrapInconclusiveWarning => 'La prueba no fue concluyente. No se ha probado TCP.';

  @override
  String get bootstrapSwitchConfirm => 'Usar nodo';

  @override
  String get bootstrapRefresh => 'Actualizar lista';

  @override
  String get bootstrapStartLan => 'Iniciar nodo LAN';

  @override
  String get bootstrapStopLan => 'Detener nodo LAN';

  @override
  String get bootstrapLanStopped => 'Nodo LAN detenido';

  @override
  String get bootstrapLanRunning => 'Nodo LAN activo';

  @override
  String get bootstrapLanKeyChanges => 'La clave DHT cambia al reiniciar el nodo. Comparte la clave completa actual.';

  @override
  String get bootstrapLanFirewallHint => 'Otros dispositivos deben poder acceder a este puerto UDP a través del cortafuegos local.';

  @override
  String get bootstrapCopyNode => 'Copiar datos del nodo';

  @override
  String get bootstrapShareNode => 'Compartir datos del nodo';

  @override
  String get bootstrapOperationFailed => 'No se pudo aplicar la configuración de red.';

  @override
  String get bootstrapServiceUnavailable => 'La configuración de red no está disponible para este motor.';

  @override
  String get bootstrapSource => 'Lista oficial de nodos públicos';

  @override
  String get bootstrapOnline => 'En línea';

  @override
  String get bootstrapOffline => 'Sin conexión';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP: $udp · TCP: $tcp';
  }

  @override
  String get errorNotFriend => 'Esta persona ya no está en tu lista de amigos. Vuelve a añadirla para enviarle mensajes.';

  @override
  String get chatAcceptWithPassword => 'Aceptar con contraseña';

  @override
  String chatGroupPasswordTitle(String name) {
    return 'Contraseña de $name';
  }

  @override
  String get chatGroupPasswordField => 'Contraseña del grupo';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name rechazó la unión: la contraseña es incorrecta o falta.';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name rechazó la unión: el grupo está lleno.';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name rechazó la unión.';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name rechazó la reconexión. El historial se conserva; reintenta con la contraseña del grupo.';
  }

  @override
  String get firstChatTitle => 'Tu primer chat Morse';

  @override
  String get firstChatStart => 'Comenzar';

  @override
  String get firstChatDismiss => 'Cerrar guía';

  @override
  String get firstChatKeyTitle => '1. Envíate CQ';

  @override
  String get firstChatKeyBody => 'Transmite CQ con la llave: una pulsación corta hace un punto y una larga una raya. El borrador decodificado es de solo lectura.';

  @override
  String get firstChatSelf => 'Probar en mi chat personal';

  @override
  String get firstChatListenTitle => '2. Escuchar y corregir';

  @override
  String get firstChatListenBody => 'Antes de enviar, usa el triángulo pequeño para escuchar el borrador y Eliminar para corregirlo. Después, reproduce el mensaje. Los mensajes para ti se quedan en el dispositivo.';

  @override
  String get firstChatFriendTitle => '3. Chatear con un amigo';

  @override
  String get firstChatFriendBody => 'Abre Contactos, añade a tu amigo por QR o Tox ID y espera a que acepte la solicitud.';

  @override
  String get firstChatFriend => 'Añadir amigo';

  @override
  String get firstChatOnline => 'Ambas aplicaciones deben estar abiertas y conectadas para entregar los mensajes.';

  @override
  String get pendingMessagesRefresh => 'Actualizar lista';

  @override
  String get pendingMessagesTitle => 'Mensajes pendientes y fallidos';

  @override
  String get pendingMessagesExplanation => 'Los mensajes pendientes permanecen en este dispositivo hasta que ambas aplicaciones estén conectadas. Puedes cancelarlos o reintentar un fallo confirmado.';

  @override
  String get pendingMessagesEmpty => 'No hay mensajes pendientes ni fallidos';

  @override
  String get deliveryDetailsTitle => 'Detalles de entrega';

  @override
  String get deliveryLocalTitle => 'Guardado localmente';

  @override
  String get deliveryLocalDetail => 'Este mensaje personal está guardado en este dispositivo.';

  @override
  String get deliverySentDetail => 'La aplicación pasó el mensaje al transporte y espera la confirmación del destinatario.';

  @override
  String get deliveryPeerTitle => 'Destinatario confirmó recepción';

  @override
  String get deliveryPeerDetail => 'El destinatario confirmó que lo recibió. No confirma que lo haya leído o escuchado.';

  @override
  String get deliveryGroupTitle => 'Recibido por un miembro';

  @override
  String get deliveryGroupDetail => 'Al menos un miembro confirmó la recepción. Otros pueden seguir desconectados.';

  @override
  String get deliveryLocalOffline => 'Este dispositivo aún no está conectado.';

  @override
  String get deliveryPeerOffline => 'Tu amigo está desconectado.';

  @override
  String get deliveryGroupWaiting => 'Esperando conexión al grupo.';

  @override
  String get chatPreviewDraft => 'Escuchar borrador';

  @override
  String get chatStopPreview => 'Detener vista previa';

  @override
  String get chatMessagePlayback => 'Reproducir mensaje';

  @override
  String get chatOriginalRhythm => 'Ritmo de transmisión original';

  @override
  String get chatListenerRhythm => 'Tu velocidad de escucha';

  @override
  String get chatOriginalAvailable => 'Se han guardado las pulsaciones y pausas reales.';

  @override
  String get chatOriginalUnavailable => 'No hay ritmo original; se usa tu velocidad de escucha.';

  @override
  String get chatOriginalPlaying => 'Reproduciendo el ritmo original';

  @override
  String get chatListenerPlaying => 'Reproduciendo a tu velocidad';

  @override
  String get chatPause => 'Pausar';

  @override
  String get chatResume => 'Continuar';

  @override
  String get chatPreviousWord => 'Palabra anterior';

  @override
  String get chatNextWord => 'Palabra siguiente';

  @override
  String chatWordNumber(int number) {
    return 'Palabra $number';
  }

  @override
  String get chatRangeStart => 'Primera palabra';

  @override
  String get chatRangeEnd => 'Última palabra';

  @override
  String get chatRepeatRange => 'Repetir palabras seleccionadas';

  @override
  String get chatLoopRange => 'Repetir en bucle';

  @override
  String get chatPlaybackProgress => 'Progreso de reproducción';

  @override
  String chatWordProgress(int current, int total) {
    return 'Palabra $current de $total';
  }

  @override
  String get chatOriginalPreference => 'Usar el ritmo original si hay una grabación coincidente.';

  @override
  String chatConversationActions(String name) {
    return 'Acciones para $name';
  }

  @override
  String get chatDraftSaveFailed => 'No se pudo guardar el borrador. Mantén esta pantalla abierta o envíalo ahora.';

  @override
  String get chatSearchClearDates => 'Quitar el intervalo de fechas';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name rechazó la reconexión. El historial se conserva; puedes reintentarlo.';
  }

  @override
  String get errorUnsupportedDataVersion => 'Estos datos se guardaron con una versión más reciente de DitMesh. Actualiza la aplicación para abrirlos. Los archivos se han conservado.';

  @override
  String get desktopCloseToTray => 'Seguir en la bandeja al cerrar la ventana';

  @override
  String get desktopCloseToTrayDescription => 'Desactivado: cerrar la ventana sale de la aplicación. Requiere una bandeja disponible.';

  @override
  String get learnFlashNotice => 'Indicador pequeño intermitente. Evítalo si tienes fotosensibilidad; Reducir movimiento lo mantiene fijo.';

  @override
  String get learnHapticUnavailable => 'La vibración no está disponible en este dispositivo.';

  @override
  String get listenMissingCaptureTool => 'Instala pulseaudio-utils para usar el micrófono en Linux.';

  @override
  String get locationServices => 'Ubicación';

  @override
  String get nearbyVisible => 'Visible para personas cercanas';

  @override
  String get nearbyVisibleDesc => 'Los participantes de los mismos grupos públicos de Tox pueden ver tu nombre visible y ubicación aproximada.';

  @override
  String get peopleNearby => 'Personas cercanas';

  @override
  String get locationPermissionDenied => 'Se denegó el permiso de ubicación. Concédelo en los ajustes del sistema para usar las funciones de ubicación.';

  @override
  String get locationServiceDisabled => 'Los servicios de ubicación están desactivados en este dispositivo.';

  @override
  String get locationUnavailable => 'Tu ubicación actual no está disponible en este momento.';

  @override
  String get nearbyLocating => 'Buscando tu ubicación…';

  @override
  String get nearbyJoining => 'Buscando personas cercanas…';

  @override
  String get nearbyNobody => 'Todavía no hay nadie cerca. Las personas aparecerán aquí cuando se conecten.';

  @override
  String get nearbyDhtNotReady => 'Aún no hay conexión con la red Tox.';

  @override
  String get nearbyNoLocation => 'Tu ubicación no está disponible.';

  @override
  String get nearbyOff => 'Activa Ubicación y «Visible para personas cercanas» en Ajustes para ver quién está cerca.';

  @override
  String nearbyPeopleCount(int count) {
    return '$count personas cercanas';
  }

  @override
  String get nearbySayHi => 'Saludar';

  @override
  String get nearbySendRequest => 'Enviar solicitud';

  @override
  String get nearbyRequestMessageHint => 'Añade un mensaje breve (opcional)';

  @override
  String get nearbyRequestSent => 'Solicitud enviada.';

  @override
  String get nearbyRequestLimit => 'Demasiadas solicitudes. Inténtalo más tarde.';

  @override
  String get nearbyRequestTooLong => 'El mensaje es demasiado largo.';

  @override
  String get nearbyPeerGone => 'Esa persona ya no está cerca.';

  @override
  String get nearbyBlock => 'Bloquear';

  @override
  String get nearbyBlocked => 'Bloqueado durante esta sesión.';

  @override
  String get nearbyConsentTitle => '¿Compartir tu ID de Tox?';

  @override
  String nearbyConsentBody(String name) {
    return 'Tu ID de Tox se enviará a $name para que pueda enviarte una solicitud de amistad. Nadie más lo recibirá.';
  }

  @override
  String get nearbyPrivacyTitle => 'Personas cercanas';

  @override
  String get nearbyPrivacyBody => 'DitMesh comparte tu nombre visible y ubicación aproximada (con unos 100 m de precisión) en grupos públicos de Tox de tu zona. Cualquiera que se una a uno de esos grupos puede recibir estos datos, sea cual sea su ubicación real. Tu ID de Tox solo se comparte si envías o respondes a una solicitud de Personas cercanas de forma explícita. La función solo está activa cuando la aplicación está en primer plano. Al salir de Personas cerca, el uso compartido puede continuar hasta 5 minutos mientras la aplicación siga en primer plano. Desactiva la visibilidad para dejar de compartir.';

  @override
  String get nearbyPrivacyAccept => 'Activar visibilidad en las cercanías';

  @override
  String nearbyReplyBody(String name) {
    return '$name respondió a la solicitud que enviaste a través de Personas cercanas. ¿Añadir a tus amistades?';
  }

  @override
  String get nearbyUnnamed => 'Alguien cerca';

  @override
  String nearbyDistanceMeters(int meters) {
    return 'unos $meters m';
  }

  @override
  String nearbyDistanceKm(String km) {
    return 'unos $km km';
  }

  @override
  String get nearbyIncomingTitle => 'Solicitud de amistad de alguien cercano';

  @override
  String nearbyIncomingBody(String name) {
    return '$name quiere añadirte. Al aceptar, le enviarás una solicitud de amistad con tu clave pública.';
  }

  @override
  String get nearbyIncomingAccept => 'Aceptar';

  @override
  String get nearbyIncomingDecline => 'Rechazar';

  @override
  String get nearbyPaused => 'En pausa. Pulsa actualizar para volver a buscar.';

  @override
  String get nearbyCellUnavailable => 'Tu zona no está disponible en este momento; se volverá a intentar automáticamente.';

  @override
  String get locationServicesDesc => 'DitMesh consulta tu ubicación solo con la app abierta para mostrar las coordenadas actuales, usar el localizador de cuadrícula, buscar personas cercanas si lo activas y enviar mensajes de ubicación en el chat cuando tú lo solicitas. La ubicación está desactivada por defecto.';

  @override
  String get locationUseCurrent => 'Usar ubicación actual';

  @override
  String get locationCurrent => 'Ubicación actual';

  @override
  String get locationSaveFailed => 'No se pudieron guardar los ajustes de ubicación. Inténtalo de nuevo.';

  @override
  String get locationSystemSettings => 'Abrir ajustes del sistema';

  @override
  String get locationDisabledHint => 'Activa Ubicación en Ajustes para usar tu posición actual.';

  @override
  String get nearbyUnavailable => 'Personas cercanas estará disponible cuando se abra una sesión de Tox.';

  @override
  String get chatLocationLabel => 'Ubicación';

  @override
  String get chatSendLocation => 'Enviar ubicación actual';

  @override
  String get chatViewLocation => 'Ver ubicación compartida';

  @override
  String get chatLocationShareTitle => '¿Compartir ubicación actual?';

  @override
  String chatLocationShareBody(String name) {
    return '¿Enviar esta ubicación a $name? Las coordenadas se guardarán en el historial de este chat.';
  }

  @override
  String chatLocationSnapshot(String time) {
    return 'Compartida el $time';
  }

  @override
  String get chatLocationInvalid => 'Este mensaje de ubicación no es válido.';

  @override
  String get chatLocationNotShared => 'Esta persona aún no ha compartido una ubicación en este chat.';

  @override
  String get chatOpenMaps => 'Abrir en Mapas';

  @override
  String get chatCopyCoordinates => 'Copiar coordenadas';

  @override
  String get chatOpenMapsFailed => 'No se pudo abrir un mapa de esta ubicación.';

  @override
  String get chatLocationSent => 'Ubicación enviada.';

  @override
  String get chatLocationSendFailed => 'No se pudo enviar esta ubicación. Inténtalo de nuevo.';

  @override
  String get learnSettingsSaveFailed => 'No se pudo guardar la configuración del entrenamiento. Inténtalo de nuevo.';

  @override
  String get accountSectionPrivacy => 'Privacidad y permisos';

  @override
  String get accountPersonalInfoList => 'Datos personales recopilados';

  @override
  String get accountThirdPartyShareList => 'Datos compartidos con terceros';

  @override
  String get accountPermissionList => 'Permisos';

  @override
  String get privacyConsentTitle => 'Te damos la bienvenida a DitMesh';

  @override
  String get privacyConsentSummary => 'DitMesh usa la red entre pares Tox para los chats. Antes de continuar, lee la política de privacidad y las condiciones de uso para saber cómo se gestionan tus datos y permisos.';

  @override
  String get privacyConsentAccept => 'Aceptar y continuar';

  @override
  String get privacyConsentDecline => 'Rechazar y salir';

  @override
  String get privacyConsentSaving => 'Guardando…';

  @override
  String get privacyConsentSaveFailed => 'No se pudo guardar tu elección. Inténtalo de nuevo.';

  @override
  String get listenMicPurposeTitle => 'Acceso al micrófono';

  @override
  String get listenMicPurposeBody => 'DitMesh solo usa el micrófono para descodificar código morse en la pantalla «Escuchar». El audio se procesa en tu dispositivo y no se sube.';

  @override
  String get listenMicPurposeContinue => 'Continuar';

  @override
  String get personalInfoListText => 'DitMesh guarda tu identidad Tox, contactos, grupos, mensajes, borradores, marcadores, datos de aprendizaje y preferencias en el almacenamiento de la aplicación. El desarrollador no recibe estos datos. Si envías una ubicación, los destinatarios elegidos la reciben y la conservan en el historial. La búsqueda opcional de personas cercanas comparte una ubicación aproximada mientras está activa.';

  @override
  String get thirdPartyShareText => 'Los mensajes y perfiles van directamente por Tox a los destinatarios previstos. Los pares pueden ver tu dirección IP y los nodos públicos de arranque pueden ver las conexiones. La lista automática de nodos usa nodes.tox.chat. Si abres una ubicación en un mapa o eliges un proveedor de archivos en la nube, ese servicio gestiona la información que decides compartir.\n\nEn Android, Google ML Kit escanea códigos QR en el dispositivo. Google recibe métricas de diagnóstico y uso, como la versión de la aplicación, información del dispositivo y el rendimiento del escáner. Las imágenes de la cámara y el contenido descodificado de los códigos QR se procesan en el dispositivo y no se envían a Google.';

  @override
  String get permissionListText => 'Micrófono: decodificar audio Morse en este dispositivo.\nCámara: escanear códigos QR de ID Tox.\nUbicación: rellenar el localizador, enviar una ubicación o usar la búsqueda opcional de personas cercanas, solo en primer plano.\nNotificaciones: avisos locales de mensajes.\nRed local en dispositivos Apple: conectar con nodos locales.\nSelección y uso compartido de archivos: importar o exportar los archivos elegidos.';

  @override
  String get technicalSupportText => 'Problemas de conexión\nComprueba tu red y luego revisa los nodos de arranque en los ajustes de red. Ambos pares necesitan una conexión Tox accesible para entregar un mensaje.\n\nMicrófono\nSi no puedes iniciar la escucha, comprueba en los ajustes del sistema que DitMesh tiene acceso al micrófono y que el micrófono está disponible. Acerca la fuente de sonido si la decodificación falla.\n\nInformar de un problema\nAnota el dispositivo, el sistema operativo, la versión de la aplicación y los pasos para reproducirlo. No incluyas mensajes privados, archivos de identidad, frases de contraseña ni copias de seguridad en informes públicos.';

  @override
  String get legalDocumentUnavailable => 'No se pudo cargar este documento.';

  @override
  String get firstChatNextTitle => '¿Listo para un contacto real?';

  @override
  String get firstChatChooseFriend => 'Elegir un amigo';

  @override
  String get firstChatExchangeTitle => '4. Enviar CQ, escuchar y responder';

  @override
  String get firstChatExchangeBody => 'Transmite CQ a un amigo. Pídele que lo escuche y transmita una respuesta. Escucha su respuesta y compara el ritmo original con tu propia velocidad en el reproductor.';

  @override
  String get firstChatReceiptBody => 'En cola significa guardado en este dispositivo; enviado, aceptado por el transporte; entregado requiere un acuse del destinatario. En grupos confirma al menos un miembro, no que todos hayan escuchado.';

  @override
  String pendingReviewDismissAllBody(int count) {
    return '¿Descartar $count mensajes restaurados? Esto elimina definitivamente las copias locales pendientes de revisión.';
  }

  @override
  String get pendingReviewDismissed => 'Mensaje restaurado descartado.';

  @override
  String get pendingReviewUndo => 'Deshacer';

  @override
  String get pendingReviewSaveError => 'No se pudo guardar el cambio. Se conservó la lista.';

  @override
  String get restoreXCurrentIdentity => 'Identidad actual en este dispositivo';

  @override
  String get restoreXLockedIdentity => 'Bloqueada. El nombre y la huella no están disponibles.';

  @override
  String get restoreXNoCurrentIdentity => 'No hay identidad en este dispositivo.';

  @override
  String get restoreXBackupIdentity => 'Identidad de esta copia';

  @override
  String get restoreXPassphraseHelp => 'Introduce la frase de contraseña que configuraste al crear esta copia.';

  @override
  String get restoreXPendingReviewTitle => 'Mensajes restaurados para revisar';

  @override
  String get groupInviteAcceptanceFailed => 'No se pudo aceptar la invitación';

  @override
  String get groupInviteRetryAccept => 'Reintentar la aceptación';

  @override
  String get chatDraftOfflineQueue => 'Al enviarlo, el mensaje se guardará en este dispositivo hasta que el contacto esté en línea.';

  @override
  String get chatDraftQueued => 'En cola en este dispositivo.';

  @override
  String get chatKeyTouchHint => 'Mantén pulsada la tecla en la pantalla';

  @override
  String get chatPaddleTouchHint => 'Mantén pulsada una palanca en la pantalla';

  @override
  String get keysSpace => 'Espacio';

  @override
  String get keysLeftControl => 'Ctrl izquierdo';

  @override
  String get keysRightControl => 'Ctrl derecho';

  @override
  String get keysBindingUnchanged => 'La asignación anterior no ha cambiado.';

  @override
  String get backupXGoToPassphrase => 'Configurar la frase de la copia';

  @override
  String get restoreXFirstConfirmTitle => '¿Restaurar esta copia?';

  @override
  String get restoreXFirstConfirmBody => 'Se restaurarán la identidad y los datos de la copia. Cierra DitMesh con esta identidad en el equipo anterior antes de confirmar la restauración. Este dispositivo intentará conectarse al terminar.';

  @override
  String get restoreXFirstConfirm => 'Confirmar restauración';

  @override
  String get deliveryMessageTime => 'Hora del mensaje';

  @override
  String chatPracticeFromConversation(String name) {
    return 'De la conversación: $name';
  }

  @override
  String get chatRefreshMembers => 'Actualizar miembros';

  @override
  String get pendingSendingUncancellable => 'Este envío ya no se puede cancelar.';

  @override
  String get diagWaitForPeer => 'Espera a que el contacto se conecte o consulta los mensajes pendientes.';

  @override
  String get diagReconnectOwnNote => 'Solo se reconecta este dispositivo. El contacto no se conecta por esta acción.';

  @override
  String get chatScanQrPermissionHelp => 'Permiso de cámara denegado. Permite el acceso a DitMesh en los ajustes del sistema o pega el ID de Tox completo.';

  @override
  String get groupInviteReconnectHint => 'Este dispositivo perdió la conexión con Tox. Espera a que se reconecte y vuelve a aceptar la invitación.';

  @override
  String restoreXReviewAction(int count) {
    return 'Revisar $count mensajes';
  }

  @override
  String get locationEnableHere => 'Activa Ubicación en esta página para usar tu ubicación actual.';

  @override
  String chatSearchConversationScope(String name) {
    return 'Buscar en la conversación con $name';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return 'Copia guardada: $name';
  }

  @override
  String get accountBackupCopyLocation => 'Copiar ubicación';

  @override
  String get accountNotificationsPermitted => 'Notificaciones permitidas por el sistema';

  @override
  String workbenchDeleteClipTitle(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get workbenchDeleteClipAndFile => 'Se eliminarán el intervalo, la nota y la grabación local de DitMesh. El archivo original importado se conserva.';

  @override
  String get workbenchDeleteClipOnly => 'Se eliminarán el intervalo y la nota. Los archivos de grabación se conservan.';

  @override
  String get workbenchRemovedClipAndFile => 'Se eliminaron el fragmento y la grabación local.';

  @override
  String get workbenchRemovedClip => 'Fragmento eliminado. No se eliminó el archivo de audio.';

  @override
  String get workbenchRemovedClipFileError => 'El fragmento se eliminó, pero DitMesh no pudo eliminar la grabación local.';

  @override
  String get chatRejectRequestTitle => '¿Rechazar esta solicitud de amistad?';

  @override
  String get chatRejectRequestBody => 'Esta solicitud y las futuras de esta persona se ocultarán. Puedes volver a permitirlas en Contactos → Solicitudes rechazadas.';

  @override
  String get chatRequestRejected => 'Solicitud rechazada. Gestiona futuras solicitudes en Contactos → Solicitudes rechazadas.';

  @override
  String get chatRejectedRequests => 'Solicitudes rechazadas';

  @override
  String get chatRejectedRequestsHelp => 'Las solicitudes de estas claves se ocultan en este equipo. Permitir nuevas solicitudes no quita un bloqueo.';

  @override
  String get chatRejectedRequestsEmpty => 'Aquí no hay remitentes rechazados.';

  @override
  String get chatAllowFutureRequests => 'Permitir nuevas solicitudes';

  @override
  String get chatFutureRequestsAllowed => 'Filtro de solicitudes retirado. Los bloqueos independientes siguen vigentes.';

  @override
  String get moderationBlockRequestTitle => '¿Bloquear a quien envió esta solicitud?';

  @override
  String get moderationBlockRequestBody => 'Se rechazará la solicitud actual y se bloquearán en este equipo los próximos mensajes directos, solicitudes e invitaciones de esta persona. No se le avisará.';

  @override
  String get accountBackupShareClosed => 'Se cerró el menú del sistema. Puedes volver a compartir la copia.';

  @override
  String get nearbyHideSession => 'Ocultar esta sesión';

  @override
  String get nearbySessionHidden => 'Se ocultó esta sesión. Una nueva sesión de esta persona puede volver a aparecer.';

  @override
  String get pendingReviewOpenConversation => 'Abrir el chat original';

  @override
  String get pendingReviewMissingContact => 'El chat no está disponible. Restaura o agrega al contacto antes de volver a enviar.';

  @override
  String get pendingReviewMissingGroup => 'El grupo no está disponible. Vuelve a unirte antes de transmitir el mensaje.';

  @override
  String get pendingReviewIgnoreCopy => 'Ignorar esta copia';

  @override
  String pendingReviewDismissedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se ignoraron $count copias restauradas.',
      one: 'Se ignoró una copia restaurada.',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCompleteTitle => '¿Finalizar esta práctica?';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return 'El equipo conserva los resultados de $done de $total rondas. Las pendientes siguen incompletas y los resultados quedan en modo de solo lectura.';
  }

  @override
  String get groupPracticeEnded => 'Práctica finalizada. Las rondas y resultados guardados son de solo lectura.';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return 'La grabación dura $actual. Los fragmentos necesitan al menos $minimum. Elige un WAV más largo para recuperar los intervalos originales.';
  }

  @override
  String get deliveryFailedNext => 'Abre la bandeja de salida para reintentar este mensaje.';

  @override
  String get chatMemberLocations => 'Ubicación de los miembros';

  @override
  String chatLocationShareGroup(String name) {
    return '¿Enviar tu ubicación actual a $name? Los miembros pueden guardarla o reenviarla.';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return 'Precisión estimada: $meters m';
  }

  @override
  String get chatLocationMapsConfirm => 'Las coordenadas seleccionadas podrían enviarse a un servicio de mapas externo.';

  @override
  String get chatLiveLocationTitle => 'Ubicación en tiempo real';

  @override
  String get chatLiveLocationShare => 'Compartir ubicación en tiempo real';

  @override
  String get chatLiveLocationDetails => 'Solo las personas que selecciones recibirán actualizaciones. El uso compartido se detiene al salir de la aplicación u ocultar su ventana.';

  @override
  String get chatLiveLocationApproximate => 'Ubicación aproximada (cuadrícula de 1 km aprox.)';

  @override
  String get chatLiveLocationPrecise => 'Permitir la ubicación precisa en esta sesión';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · $count seleccionados · $remaining';
  }

  @override
  String get chatLiveLocationStart => 'Empezar a compartir';

  @override
  String get chatLiveLocationStop => 'Dejar de compartir';

  @override
  String get chatLiveLocationUnsupported => 'La ubicación en tiempo real no está disponible en este chat. Puedes enviar una sola ubicación.';

  @override
  String get chatLiveLocationNoPeers => 'No hay destinatarios elegibles en línea.';

  @override
  String get chatLiveLocationWaiting => 'Esperando que esta persona comparta su ubicación en tiempo real.';

  @override
  String chatLiveLocationReceived(String time) {
    return 'Ubicación en tiempo real · recibida a las $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => 'Selecciona hasta 32 miembros actuales del grupo.';

  @override
  String get chatLiveLocationEnded => 'La ubicación en tiempo real ha finalizado.';

  @override
  String get chatLiveLocationShareOther => 'Deja de compartir la ubicación actual antes de iniciar otra sesión.';

  @override
  String get chatLiveLocationUpdateUnavailable => 'Actualización de ubicación no disponible';

  @override
  String get chatLiveLocationGroupAudience => 'Los miembros del grupo pueden cambiar. Solo las personas que confirmes recibirán tu ubicación en tiempo real.';

  @override
  String get chatLiveLocationView => 'Ver ubicación en tiempo real';

  @override
  String get chatLiveLocationUpdateSent => 'Actualización de ubicación enviada.';

  @override
  String get chatLiveLocationWaitingForViewer => 'Esperando que un destinatario abra la página de ubicación.';

  @override
  String get chatLocationMapsAppleProviders => 'Se abrirá primero Mapas de Apple. OpenStreetMap es la alternativa.';

  @override
  String get chatLocationMapsSystemProviders => 'Se abrirá primero tu aplicación de mapas predeterminada. OpenStreetMap es la alternativa.';

  @override
  String get chatLocationMapsWebProvider => 'OpenStreetMap se abrirá en tu navegador.';

  @override
  String get chatMemberLocationsOnMap => 'Ubicación de los miembros en el mapa';

  @override
  String get chatMemberMapView => 'Mapa';

  @override
  String get chatMemberListView => 'Lista';

  @override
  String get chatMemberMapFit => 'Ajustar todas las ubicaciones';

  @override
  String get chatMemberMapAccessibility => 'Mapa de ubicaciones compartidas por miembros del grupo';

  @override
  String get chatMemberMapEmpty => 'Ningún miembro actual del grupo ha compartido su ubicación.';

  @override
  String get chatMemberMapZoomIn => 'Acercar';

  @override
  String get chatMemberMapZoomOut => 'Alejar';

  @override
  String get nearbyNotSharing => 'No se está compartiendo tu ubicación aproximada';

  @override
  String get nearbySharingNow => 'Se está compartiendo tu ubicación aproximada';

  @override
  String nearbySharingUntil(String time) {
    return 'Se comparte tu ubicación aproximada hasta las $time como máximo';
  }

  @override
  String get chatLocationSnapshotType => 'Ubicación puntual, sin actualización en directo';

  @override
  String get chatMemberMapSnapshotLegend => 'Los marcadores puntuales muestran la última ubicación compartida.';

  @override
  String get chatMemberMapChoosePin => 'Toca un marcador para ver cuándo se compartió la ubicación.';
}
