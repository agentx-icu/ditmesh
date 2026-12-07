// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class SPt extends S {
  SPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => 'Conversas';

  @override
  String get navGroups => 'Grupos';

  @override
  String get navMe => 'Eu';

  @override
  String get navReference => 'Referência';

  @override
  String get navChatDescription => 'Conversas individuais em Morse, sem servidor, pela rede Tox P2P.';

  @override
  String get navGroupsDescription => 'Redes de grupo: vários operadores transmitem em um canal compartilhado.';

  @override
  String get navReferenceDescription => 'Alfabeto, sinais de procedimento, códigos Q, abreviaturas e um tradutor bidirecional.';

  @override
  String get navMeDescription => 'Seu indicativo, identidade Tox, progresso e configurações.';

  @override
  String get shellOfflineBanner => 'Sem conexão com a rede Tox. As mensagens serão enviadas quando você se conectar novamente.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get actionSave => 'Salvar';

  @override
  String get actionDelete => 'Excluir';

  @override
  String get actionCopy => 'Copiar';

  @override
  String get actionShare => 'Compartilhar';

  @override
  String get actionRetry => 'Tentar novamente';

  @override
  String get actionClose => 'Fechar';

  @override
  String get actionSearch => 'Buscar';

  @override
  String get actionSettings => 'Configurações';

  @override
  String get connectionConnecting => 'Conectando…';

  @override
  String get connectionOnline => 'Online';

  @override
  String get connectionOffline => 'Offline';

  @override
  String get messageStatusPending => 'Na fila neste dispositivo';

  @override
  String get messageStatusPendingDetail => 'A mensagem está salva localmente. Será enviada quando ambos os aplicativos estiverem abertos e puderem se conectar.';

  @override
  String get messageStatusSending => 'Enviando';

  @override
  String get messageStatusSent => 'Enviada';

  @override
  String get messageStatusUnconfirmed => 'Envio não confirmado. Confirme com o destinatário antes de enviar novamente.';

  @override
  String get messageStatusFailed => 'Falha ao enviar';

  @override
  String get errorWrongPassword => 'Senha incorreta. Tente novamente.';

  @override
  String get errorPeerOffline => 'O contato está offline. A mensagem aguarda na fila local até ser possível alcançá-lo.';

  @override
  String get errorInvalidToxId => 'Este Tox ID não é válido (deve ter 76 caracteres hexadecimais).';

  @override
  String get errorAlreadyFriend => 'Este Tox ID já está na sua lista de amigos.';

  @override
  String get errorOwnId => 'Este é o seu próprio Tox ID.';

  @override
  String get errorGroupNotFound => 'Grupo não encontrado.';

  @override
  String get errorMessageTooLong => 'O texto ultrapassa o limite de uma mensagem do Tox.';

  @override
  String get errorChatHistoryUnavailable => 'Não foi possível salvar o histórico da conversa. Verifique o armazenamento do dispositivo.';

  @override
  String get errorChatSendHistoryUnconfirmed => 'A mensagem pode ter sido enviada, mas o histórico não foi salvo. Confirme antes de enviar novamente.';

  @override
  String get errorUnknown => 'Ocorreu um erro';

  @override
  String get errorTeardownUnconfirmed => 'A sessão Tox anterior ainda não parou completamente. Tente novamente daqui a pouco ou reinicie a aplicação.';

  @override
  String get errorIdentityDeletionPending => 'A identidade foi removida. A limpeza dos arquivos locais está pendente. Verifique o armazenamento e tente novamente.';

  @override
  String get errorIdentityRecoveryPending => 'Uma identidade anterior ainda aguarda recuperação. Reinicie a aplicação para tentar de novo ou elimine os dados da identidade para recomeçar.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSystemDefault => 'Padrão do sistema';

  @override
  String get languageSaveFailed => 'Não foi possível salvar o idioma. Tente novamente.';

  @override
  String learnLessonOf(int lesson, int total) {
    return 'Lição $lesson de $total';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$correct de $total corretos';
  }

  @override
  String learnRoundOf(int round) {
    return 'Rodada $round';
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
      one: '$count caractere transmitido',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target não recebido';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target ouvido como $answered';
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
      one: '$count caractere',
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
    return 'Ignorados (sem código Morse): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Posição Koch: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return 'Aproximadamente $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID copiado para a área de transferência';

  @override
  String get accountShowQr => 'Mostrar código QR';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => 'Nome de exibição';

  @override
  String get accountDisplayNameHint => 'Seu indicativo ou apelido';

  @override
  String get accountDisplayNameRequired => 'Digite um nome de exibição';

  @override
  String get accountStatusMessage => 'Mensagem de status';

  @override
  String get accountPassword => 'Senha';

  @override
  String get accountPasswordOptional => 'Senha (opcional)';

  @override
  String get accountConfirmPassword => 'Confirmar senha';

  @override
  String get accountPasswordsDoNotMatch => 'As senhas não coincidem';

  @override
  String get accountShowPassword => 'Mostrar senha';

  @override
  String get accountHidePassword => 'Ocultar senha';

  @override
  String get accountStrengthWeak => 'Fraca: use pelo menos 8 caracteres';

  @override
  String get accountStrengthFair => 'Razoável: prefira 12 ou mais caracteres de tipos variados';

  @override
  String get accountStrengthStrong => 'Forte';

  @override
  String get accountStartupInspecting => 'Verificando sua identidade…';

  @override
  String get accountStartupOpening => 'Abrindo sua identidade…';

  @override
  String get accountStartupFailedTitle => 'Não foi possível iniciar';

  @override
  String get accountStartupFailedBody => 'O DitMesh não conseguiu ler sua identidade. Nada foi alterado; você pode tentar novamente.';

  @override
  String get accountConnectionTapToReconnect => 'Toque para reconectar';

  @override
  String get accountWelcomeTitle => 'Sua identidade fica neste dispositivo';

  @override
  String get accountWelcomeIntro => 'O DitMesh usa a rede ponto a ponto Tox. Não precisa de cadastro. A identidade é um par de chaves mantido neste aparelho.';

  @override
  String get accountWelcomePointNoServer => 'Não é preciso servidor central de mensagens, telefone nem e-mail. Os operadores se comunicam diretamente em Morse.';

  @override
  String get accountWelcomePointTraining => 'Converse com uma pessoa ou em grupo usando código Morse, com uma chave reta ou palhetas iâmbicas.';

  @override
  String get accountWelcomePointBackup => 'Ninguém pode recuperar sua identidade por você. Faça um backup logo após criá-la ou ela será perdida junto com o dispositivo.';

  @override
  String get accountCreateIdentity => 'Criar identidade';

  @override
  String get accountRestoreFromBackup => 'Restaurar do backup';

  @override
  String get accountCreateTitle => 'Crie sua identidade';

  @override
  String get accountCreateBody => 'Escolha um nome que os outros verão. Uma senha criptografa o arquivo de identidade neste dispositivo; deixe em branco se preferir abrir o aplicativo sem senha.';

  @override
  String get accountCreateButton => 'Criar';

  @override
  String get accountCreating => 'Criando…';

  @override
  String get accountBackupTitle => 'Faça um backup da sua identidade agora';

  @override
  String get accountBackupBody => 'Se o aparelho perder os dados e você não tiver um backup utilizável, não será possível recuperar esta identidade. Guarde o arquivo e sua frase secreta.';

  @override
  String get accountBackupWhatIsInside => 'O arquivo de backup contém sua chave de identidade, criptografada com sua senha, e seu progresso. Guarde-o em um local seguro fora deste dispositivo.';

  @override
  String get accountBackupWhatIsInsidePlain => 'O arquivo de backup contém sua chave de identidade sem criptografia e seu progresso. Qualquer pessoa que obtiver este arquivo pode usar sua identidade: defina uma senha antes se quiser a chave criptografada e guarde o arquivo em um local seguro.';

  @override
  String get accountPasswordScope => 'Sua senha criptografa sua chave de identidade. O histórico de mensagens fica sem criptografia no disco; a criptografia do dispositivo pode protegê-lo.';

  @override
  String get accountSectionNotifications => 'Notificações';

  @override
  String get accountNotificationsSystemManaged => 'O dispositivo gerencia as permissões de notificações.';

  @override
  String get accountNotificationsEnable => 'Mostrar notificações';

  @override
  String get accountNotificationsEnableSubtitle => 'Novas mensagens, pedidos de amizade e convites de grupo';

  @override
  String get accountNotificationsContent => 'Mostrar o conteúdo das mensagens';

  @override
  String get accountNotificationsContentSubtitle => 'Quando desativado, os alertas ocultam nomes das conversas, remetentes, texto e Morse. O sistema controla as prévias na tela bloqueada.';

  @override
  String get accountNotificationsAllow => 'Permitir notificações';

  @override
  String get accountNotificationsAllowSubtitle => 'Pedir permissão ao sistema';

  @override
  String get accountNotificationsBlocked => 'Bloqueadas nas definições do sistema';

  @override
  String get accountNotificationsBlockedSubtitle => 'No Android, abra Configurações → Apps → DitMesh → Notificações e ative as notificações de mensagens.';

  @override
  String get accountNotificationsDenied => 'As notificações do DitMesh estão desligadas nas configurações do sistema.';

  @override
  String get accountBackupSaveFile => 'Salvar arquivo de backup';

  @override
  String get accountBackupShareFile => 'Compartilhar arquivo de backup';

  @override
  String get accountBackupSaved => 'Backup salvo. Procure o arquivo .mcqbackup no local escolhido.';

  @override
  String get accountBackupNotSaved => 'Este salvamento foi cancelado. Você pode exportar novamente.';

  @override
  String get accountBackupShareReturned => 'O menu de compartilhamento do sistema foi aberto. Procure o arquivo .mcqbackup na pasta ou no aplicativo de destino.';

  @override
  String get accountBackupFailed => 'Não foi possível gravar o backup';

  @override
  String get accountBackupAcknowledge => 'Entendo que, se o dispositivo perder os dados e eu não tiver um backup, não poderei recuperar minha identidade.';

  @override
  String get accountBackupContinue => 'Continuar para o DitMesh';

  @override
  String get accountBackupShowQrHint => 'Seus amigos adicionam você pelo seu Tox ID. Compartilhe-o como texto ou código QR.';

  @override
  String get accountRestoreTitle => 'Restaurar do backup';

  @override
  String get accountRestoreBody => 'Escolha um arquivo de backup exportado pelo DitMesh. Se a identidade estava protegida por senha, você precisará dela aqui.';

  @override
  String get accountRestoreChooseFile => 'Escolher arquivo de backup';

  @override
  String get accountRestoreNoFile => 'Escolha primeiro um arquivo de backup';

  @override
  String get accountRestoreButton => 'Restaurar';

  @override
  String get accountRestoring => 'Restaurando…';

  @override
  String get accountRestoreInvalidFile => 'Este arquivo não é um backup do DitMesh.';

  @override
  String get accountRestoreReplacesWarning => 'A restauração substitui a identidade atual neste dispositivo.';

  @override
  String get accountUnlockTitle => 'Desbloqueie sua identidade';

  @override
  String get accountUnlockBody => 'Seu arquivo de identidade está criptografado. Digite a senha para continuar.';

  @override
  String get accountUnlockButton => 'Desbloquear';

  @override
  String get accountUnlocking => 'Desbloqueando…';

  @override
  String get accountUnlockRestoreInstead => 'Restaurar do backup em vez disso';

  @override
  String get accountMeNoIdentity => 'Nenhuma identidade carregada';

  @override
  String get accountSectionAccount => 'Conta';

  @override
  String get accountSectionTraining => 'Treinamento';

  @override
  String get accountSectionAbout => 'Sobre';

  @override
  String get meNoteBackgroundTitle => 'Recebimento no celular';

  @override
  String get meNoteBackgroundBody => 'O DitMesh é ponto a ponto e não tem servidor de notificações push, então mantenha-o aberto para receber mensagens. Em segundo plano, o celular logo pausa o DitMesh: mensagens enviadas a você nesse período podem já aparecer como enviadas para o seu contato e chegam quando você abre o DitMesh de novo.';

  @override
  String get meNoteScreenReaderTitle => 'Leitores de tela e manipulação';

  @override
  String get meNoteScreenReaderBody => 'Com um leitor de tela não dá para manipular a chave manual pelo tempo em que ela fica pressionada. Em um chat, use as ações PONTO e TRAÇO da chave, ative uma palheta uma vez por elemento ou manipule com um teclado físico.';

  @override
  String get accountSectionDanger => 'Zona de perigo';

  @override
  String get accountEditProfile => 'Editar perfil';

  @override
  String get accountEditProfileBody => 'Visível para seus contatos na rede Tox.';

  @override
  String get accountSetPassword => 'Definir senha';

  @override
  String get accountChangePassword => 'Alterar senha';

  @override
  String get accountRemovePassword => 'Remover senha';

  @override
  String get accountCurrentPassword => 'Senha atual';

  @override
  String get accountNewPassword => 'Nova senha';

  @override
  String get accountPasswordUpdated => 'Senha atualizada';

  @override
  String get accountPasswordRemoved => 'Senha removida';

  @override
  String get accountProfileUpdated => 'Perfil atualizado';

  @override
  String get accountExportBackup => 'Exportar backup';

  @override
  String get accountExportBackupSubtitle => 'Salve sua identidade e seu progresso em um arquivo';

  @override
  String get accountTrainingDefaults => 'Padrões de reprodução e treinamento';

  @override
  String get accountTrainingDefaultsSubtitle => 'Velocidade, tom e espaçamento Farnsworth';

  @override
  String get accountAboutLicence => 'Licença';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => 'Código-fonte';

  @override
  String get accountAboutSourceCopied => 'Link do código-fonte copiado';

  @override
  String get accountAboutBackend => 'Motor interno';

  @override
  String get screenshotDemoBackend => 'Sessão de demonstração com estado de rede simulado';

  @override
  String get accountDeleteIdentity => 'Excluir identidade';

  @override
  String get accountDeleteIdentitySubtitle => 'Apague a identidade, o histórico e o progresso deste dispositivo';

  @override
  String get accountDeleteDialogTitle => 'Excluir esta identidade?';

  @override
  String get accountDeleteDialogBody => 'Isso remove sua identidade, histórico de conversas e progresso deste dispositivo. Sem backup, não será possível recuperar. Digite DELETE para confirmar.';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => 'Digite DELETE';

  @override
  String get accountDeleteButton => 'Excluir';

  @override
  String get accountRecoveryPendingDiscard => 'Descartar a identidade pendente e recomeçar';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return 'Arquivo de backup selecionado ($bytes bytes)';
  }

  @override
  String get chatSearchConversations => 'Buscar conversas';

  @override
  String get chatNoConversations => 'Ainda não há conversas';

  @override
  String get chatNoSearchResults => 'Nenhuma conversa corresponde à busca';

  @override
  String get chatPin => 'Fixar';

  @override
  String get chatUnpin => 'Desafixar';

  @override
  String get chatMarkRead => 'Marcar como lida';

  @override
  String get chatDelete => 'Excluir';

  @override
  String get chatDeleteConversationTitle => 'Excluir conversa?';

  @override
  String get chatDeleteConversationBody => 'O histórico local desta conversa será removido. O Tox não mantém cópias.';

  @override
  String get chatDraftPrefix => 'Rascunho: ';

  @override
  String get chatSelectConversation => 'Selecione uma conversa';

  @override
  String get chatContacts => 'Contatos';

  @override
  String get chatNoMessages => 'Ainda não há mensagens: envie CQ para começar.';

  @override
  String get chatTrainingMode => 'Modo de treinamento';

  @override
  String get chatTrainingModeOn => 'Treinamento ativado: texto oculto';

  @override
  String get chatTrainingModeOff => 'Treinamento desativado';

  @override
  String get chatAutoPlay => 'Reproduzir automaticamente o Morse recebido';

  @override
  String get chatAutoPlayOn => 'Reprodução automática ativada: novas mensagens tocam ao chegar';

  @override
  String get chatAutoPlayOff => 'Reprodução automática desativada';

  @override
  String get chatReveal => 'Mostrar';

  @override
  String get chatHiddenText => 'Ouça primeiro e depois mostre o texto';

  @override
  String get chatPlay => 'Reproduzir Morse';

  @override
  String get chatStop => 'Parar';

  @override
  String get chatPlaybackSettings => 'Configurações de reprodução';

  @override
  String get chatCharacterSpeed => 'Velocidade dos caracteres';

  @override
  String get chatFarnsworthSpeed => 'Velocidade Farnsworth';

  @override
  String get chatTone => 'Tom';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => 'Membros';

  @override
  String get chatLeaveGroup => 'Sair do grupo';

  @override
  String get chatLeaveGroupTitle => 'Sair deste grupo?';

  @override
  String get chatLeaveGroupBody => 'Você deixará de receber mensagens. Entre novamente depois com o ID do chat.';

  @override
  String get chatLeave => 'Sair';

  @override
  String get chatConferenceNote => 'Conferência antiga: os metadados de transmissão Morse (v2) não estão disponíveis aqui. O texto continua funcionando.';

  @override
  String get chatClearHistory => 'Limpar histórico';

  @override
  String get chatModeStraightKey => 'Chave manual';

  @override
  String get chatModePaddles => 'Palhetas';

  @override
  String get chatKeyMessage => 'Transmita sua mensagem em Morse';

  @override
  String get chatSend => 'Enviar';

  @override
  String get chatTooLong => 'Ultrapassa o limite de uma mensagem do Tox';

  @override
  String get chatKeyHint => 'Use a área da chave ou pressione Espaço';

  @override
  String get chatPaddleHint => 'Toque nas palhetas ou segure Ctrl (esquerdo: ponto; direito: traço)';

  @override
  String get chatDeleteLast => 'Excluir último caractere';

  @override
  String get chatNoFriends => 'Ainda não há amigos. Adicione alguém pelo Tox ID.';

  @override
  String get chatNoRequests => 'Não há solicitações pendentes';

  @override
  String get chatAddFriend => 'Adicionar amigo';

  @override
  String get chatMyToxId => 'Meu Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID (76 caracteres hexadecimais)';

  @override
  String get chatRequestPublicKey => 'Chave pública de quem solicitou (64 caracteres hexadecimais)';

  @override
  String get chatToxIdInvalid => 'O Tox ID deve ter exatamente 76 caracteres hexadecimais';

  @override
  String get chatToxIdOwn => 'Este é o seu próprio Tox ID';

  @override
  String get chatToxIdAlreadyFriend => 'Já está na sua lista de amigos';

  @override
  String get chatRequestMessage => 'Mensagem';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => 'Enviar solicitação';

  @override
  String get chatRequestSent => 'Solicitação de amizade enviada';

  @override
  String get chatScanQr => 'Ler QR';

  @override
  String get chatScanQrDesktopHint => 'A leitura pela câmera não está disponível nesta plataforma. Cole um ID Tox.';

  @override
  String get chatScanQrManualHint => 'A câmera está indisponível. Cole o ID Tox completo ou tente escanear novamente.';

  @override
  String get chatScanQrTitle => 'Ler um Tox ID';

  @override
  String get chatScanQrNotToxId => 'Este código QR não é um Tox ID';

  @override
  String get chatAccept => 'Aceitar';

  @override
  String get chatReject => 'Recusar';

  @override
  String get chatCopied => 'Copiado para a área de transferência';

  @override
  String get chatNoIdentity => 'Nenhuma identidade carregada';

  @override
  String get chatRemoveFriend => 'Remover amigo';

  @override
  String get chatRemoveFriendTitle => 'Remover este amigo?';

  @override
  String get chatRemoveFriendBody => 'Ele não poderá mais enviar mensagens para você.';

  @override
  String get chatRemove => 'Remover';

  @override
  String get chatNoGroups => 'Ainda não há grupos. Crie um ou entre pelo ID do chat.';

  @override
  String get chatCreateGroup => 'Criar grupo';

  @override
  String get chatJoinGroup => 'Entrar em um grupo';

  @override
  String get chatGroupName => 'Nome do grupo';

  @override
  String get chatGroupNameRequired => 'Dê um nome ao grupo';

  @override
  String get chatAdvanced => 'Avançado';

  @override
  String get chatLegacyConference => 'Conferência antiga (clientes antigos)';

  @override
  String get chatLegacyConferenceHint => 'Não recomendado: sem ID permanente do chat nem metadados Morse.';

  @override
  String get chatCreate => 'Criar';

  @override
  String get chatChatIdLabel => 'ID do chat (64 caracteres hexadecimais)';

  @override
  String get chatChatIdInvalid => 'O ID do chat deve ter exatamente 64 caracteres hexadecimais';

  @override
  String get chatPassword => 'Senha (opcional)';

  @override
  String get chatJoin => 'Entrar';

  @override
  String get chatJoinRequested => 'Entrando: o grupo aparecerá quando um membro for encontrado.';

  @override
  String get chatConferenceBadge => 'Conferência';

  @override
  String get chatCopyChatId => 'Copiar ID do chat';

  @override
  String get learnContinueLesson => 'Continuar lição';

  @override
  String get learnSettings => 'Configurações de treinamento';

  @override
  String get learnIdentityRequired => 'Crie ou desbloqueie sua identidade para começar a treinar. O progresso é salvo com ela e incluído no backup.';

  @override
  String get learnProgressSaveFailed => 'Não foi possível salvar seu progresso. O resultado vale enquanto o DitMesh estiver aberto.';

  @override
  String get toolsTitle => 'Ferramentas de rádio';

  @override
  String get toolsGridTitle => 'Localizador';

  @override
  String get toolsGridHint => 'Localizador por coordenadas, distância e direção da antena';

  @override
  String get toolsBandsTitle => 'Bandas e antenas';

  @override
  String get toolsBandsHint => 'Banda de uma frequência, comprimento de onda e do dipolo';

  @override
  String get toolsSpeedTitle => 'Velocidade CW';

  @override
  String get toolsSpeedHint => 'De WPM para duração do ponto, intervalos e caracteres por minuto';

  @override
  String get toolsRstTitle => 'Relatório RST';

  @override
  String get toolsRstHint => 'Monte um relatório de sinal e veja o significado de cada dígito';

  @override
  String get toolsClockTitle => 'Relógio UTC';

  @override
  String get toolsClockHint => 'Hora UTC para o registro, ao lado da sua hora local';

  @override
  String get toolsGridFromCoordinates => 'A partir de coordenadas';

  @override
  String get toolsGridLatitude => 'Latitude';

  @override
  String get toolsGridLongitude => 'Longitude';

  @override
  String get toolsGridCoordinatesHelp => 'Graus decimais; sul e oeste são negativos';

  @override
  String get toolsGridInvalidCoordinates => 'Latitude de -90 a 90, longitude de -180 a 180';

  @override
  String get toolsGridLocator => 'Localizador';

  @override
  String get toolsGridDistanceSection => 'Distância e direção';

  @override
  String get toolsGridMine => 'Meu localizador';

  @override
  String get toolsGridTheirs => 'Localizador remoto';

  @override
  String get toolsGridInvalidLocator => 'Use 2, 4, 6 ou 8 caracteres, por exemplo, OM89ex';

  @override
  String get toolsGridCenter => 'Centro da quadrícula';

  @override
  String get toolsGridDistance => 'Distância';

  @override
  String get toolsGridShortPath => 'Direção pelo caminho curto';

  @override
  String get toolsGridLongPath => 'Direção pelo caminho longo';

  @override
  String get toolsBandsFrequency => 'Frequência (MHz)';

  @override
  String get toolsBandsInvalidFrequency => 'Digite uma frequência maior que 0';

  @override
  String toolsBandsRegionLabel(int number) {
    return 'Região $number';
  }

  @override
  String get toolsBandsRegionHelp => '1: Europa, África, Oriente Médio · 2: Américas · 3: Ásia-Pacífico';

  @override
  String toolsBandsInBand(String band) {
    return 'Na banda de radioamador de $band';
  }

  @override
  String get toolsBandsOutOfBand => 'Fora das bandas de radioamador';

  @override
  String get toolsBandsWavelength => 'Comprimento de onda';

  @override
  String get toolsBandsDipole => 'Dipolo de meia onda (total)';

  @override
  String get toolsBandsQuarterWave => 'Vertical de um quarto de onda';

  @override
  String get toolsBandsAntennaNote => 'Os comprimentos incluem um fator de encurtamento de 0,95; ajuste até a ressonância.';

  @override
  String get toolsBandsTable => 'Limites das bandas';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'Atribuições da ITU. Sua licença e o plano nacional de bandas podem ser mais restritos.';

  @override
  String get toolsSpeedCharacter => 'Velocidade dos caracteres';

  @override
  String get toolsSpeedFarnsworth => 'Espaçamento Farnsworth';

  @override
  String get toolsSpeedOverall => 'Velocidade geral';

  @override
  String get toolsSpeedDit => 'Ponto';

  @override
  String get toolsSpeedDah => 'Traço';

  @override
  String get toolsSpeedCharGap => 'Intervalo entre caracteres';

  @override
  String get toolsSpeedWordGap => 'Intervalo entre palavras';

  @override
  String get toolsSpeedCpm => 'Caracteres por minuto';

  @override
  String get toolsSpeedParis => 'Uma palavra PARIS';

  @override
  String get toolsRstReadability => 'Legibilidade (R)';

  @override
  String get toolsRstStrength => 'Intensidade (S)';

  @override
  String get toolsRstTone => 'Tom (T)';

  @override
  String get toolsRstReport => 'Relatório';

  @override
  String get toolsRstCut => 'Forma de concurso';

  @override
  String get toolsRstPhone => 'Em voz (sem tom)';

  @override
  String get toolsRstR1 => 'Ilegível';

  @override
  String get toolsRstR2 => 'Quase ilegível, palavras isoladas';

  @override
  String get toolsRstR3 => 'Legível com muita dificuldade';

  @override
  String get toolsRstR4 => 'Legível quase sem dificuldade';

  @override
  String get toolsRstR5 => 'Perfeitamente legível';

  @override
  String get toolsRstS1 => 'Fraco, quase imperceptível';

  @override
  String get toolsRstS2 => 'Muito fraco';

  @override
  String get toolsRstS3 => 'Fraco';

  @override
  String get toolsRstS4 => 'Razoável';

  @override
  String get toolsRstS5 => 'Razoavelmente bom';

  @override
  String get toolsRstS6 => 'Bom';

  @override
  String get toolsRstS7 => 'Moderadamente forte';

  @override
  String get toolsRstS8 => 'Forte';

  @override
  String get toolsRstS9 => 'Extremamente forte';

  @override
  String get toolsRstT1 => 'Muito áspero e largo, AC sem retificação';

  @override
  String get toolsRstT2 => 'AC muito áspera, estridente e larga';

  @override
  String get toolsRstT3 => 'Áspero, retificado sem filtragem';

  @override
  String get toolsRstT4 => 'Áspero, com alguma filtragem';

  @override
  String get toolsRstT5 => 'Filtrado, com forte modulação por ondulação';

  @override
  String get toolsRstT6 => 'Filtrado, com ondulação evidente';

  @override
  String get toolsRstT7 => 'Quase puro, com leve ondulação';

  @override
  String get toolsRstT8 => 'Quase perfeito, com leve modulação';

  @override
  String get toolsRstT9 => 'Tom perfeito, sem ondulação';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => 'Hora local';

  @override
  String get toolsClockNote => 'Os registros de contatos e os cartões QSL usam UTC.';

  @override
  String get toolsPowerTitle => 'Potência e dB';

  @override
  String get toolsPowerHint => 'Watts em dBm, dB em razão, equivalente no S-meter';

  @override
  String get toolsPowerSection => 'Nível de potência';

  @override
  String get toolsPowerValue => 'Potência';

  @override
  String get toolsPowerInvalid => 'Digite uma potência maior que 0';

  @override
  String get toolsPowerLevel => 'Nível';

  @override
  String get toolsPowerSMeterHf => 'S-meter abaixo de 30 MHz';

  @override
  String get toolsPowerSMeterVhf => 'S-meter acima de 30 MHz';

  @override
  String get toolsPowerSMeterNote => 'Escala da Região 1 da IARU: S9 é -73 dBm em HF e -93 dBm em VHF; um ponto S são 6 dB.';

  @override
  String get toolsPowerRatioSection => 'Decibéis em razão';

  @override
  String get toolsPowerDb => 'Ganho ou perda (dB)';

  @override
  String get toolsPowerRatio => 'Razão de potência';

  @override
  String get toolsPowerVoltageRatio => 'Razão de tensão';

  @override
  String get toolsPowerSUnits => 'Pontos S';

  @override
  String get toolsPowerDbNote => 'Dobrar a potência acrescenta 3 dB; dez vezes acrescenta 10 dB. Um ponto S são 6 dB, então 10 dB a mais não chegam a dois pontos S no outro lado.';

  @override
  String get toolsSwrTitle => 'ROE';

  @override
  String get toolsSwrHint => 'Relação de ondas estacionárias a partir de potências ou impedância, perda de retorno';

  @override
  String get toolsSwrFromPower => 'A partir da potência direta e refletida';

  @override
  String get toolsSwrForward => 'Potência direta (W)';

  @override
  String get toolsSwrReflected => 'Potência refletida (W)';

  @override
  String get toolsSwrInvalidPower => 'A potência direta deve ser maior que 0 e a refletida ficar entre 0 e a direta';

  @override
  String get toolsSwrRatio => 'ROE';

  @override
  String get toolsSwrReturnLoss => 'Perda de retorno';

  @override
  String get toolsSwrReflectedShare => 'Potência refletida';

  @override
  String get toolsSwrMismatchLoss => 'Perda por descasamento';

  @override
  String get toolsSwrCoefficient => 'Coeficiente de reflexão';

  @override
  String get toolsSwrFromImpedance => 'A partir da impedância da carga';

  @override
  String get toolsSwrResistance => 'Resistência R (Ω)';

  @override
  String get toolsSwrReactance => 'Reatância X (Ω)';

  @override
  String get toolsSwrReference => 'Impedância da linha Z₀ (Ω)';

  @override
  String get toolsSwrInvalidImpedance => 'A resistência deve ser 0 ou mais e a impedância da linha maior que 0';

  @override
  String get toolsSwrNote => 'Abaixo de 1,5:1 é excelente e 2:1 serve para quase todos os rádios; muitos transceptores reduzem a potência acima de 3:1.';

  @override
  String get toolsSunTitle => 'Nascer do sol e linha cinza';

  @override
  String get toolsSunHint => 'Nascer do sol, meio-dia solar e pôr do sol em UTC para o seu locator e o do correspondente';

  @override
  String get toolsSunDate => 'Hoje (UTC)';

  @override
  String get toolsSunSunrise => 'Nascer do sol';

  @override
  String get toolsSunNoon => 'Meio-dia solar';

  @override
  String get toolsSunSunset => 'Pôr do sol';

  @override
  String get toolsSunDayLength => 'Duração do dia';

  @override
  String get toolsSunPolarDay => 'Hoje o sol não se põe';

  @override
  String get toolsSunPolarNight => 'Hoje o sol não nasce';

  @override
  String get toolsSunNote => 'Linha cinza: por cerca de meia hora em torno do nascer e do pôr do sol, as bandas baixas abrem ao longo da fronteira entre dia e noite. Compare as duas pontas do percurso.';

  @override
  String get toolsBeaconsTitle => 'Balizas NCDXF';

  @override
  String get toolsBeaconsHint => 'Qual baliza IARU está no ar agora de 20 a 10 m e onde ela fica';

  @override
  String get toolsBeaconsOnAir => 'No ar agora';

  @override
  String get toolsBeaconsSlotRemaining => 'A janela termina em';

  @override
  String get toolsBeaconsLocatorHelp => 'Digite o seu locator para ver o rumo e a distância até cada baliza.';

  @override
  String get toolsBeaconsSchedule => 'Todas as balizas';

  @override
  String get toolsBeaconsOnAirNow => 'No ar';

  @override
  String toolsBeaconsNextIn(String time) {
    return 'De novo em 20 m em $time';
  }

  @override
  String get toolsBeaconsNote => 'Cada baliza envia o indicativo em CW a 22 WPM e depois traços de um segundo a 100 W, 10 W, 1 W e 0,1 W, subindo uma banda a cada 10 segundos num ciclo de 3 minutos. O horário segue o relógio deste aparelho.';

  @override
  String get toolsBeaconsPlace4u1un => 'Nações Unidas, Nova York';

  @override
  String get toolsBeaconsPlaceVe8at => 'Inuvik, Territórios do Noroeste, Canadá';

  @override
  String get toolsBeaconsPlaceW6wx => 'Mt Umunhum, Califórnia';

  @override
  String get toolsBeaconsPlaceKh6rs => 'Maui, Havaí';

  @override
  String get toolsBeaconsPlaceZl6b => 'Masterton, Nova Zelândia';

  @override
  String get toolsBeaconsPlaceVk6rbp => 'Rolystone, Austrália Ocidental';

  @override
  String get toolsBeaconsPlaceJa2igy => 'Monte Asama, Japão';

  @override
  String get toolsBeaconsPlaceRr9o => 'Novosibirsk, Rússia';

  @override
  String get toolsBeaconsPlaceVr2b => 'Hong Kong';

  @override
  String get toolsBeaconsPlace4s7b => 'Colombo, Sri Lanka';

  @override
  String get toolsBeaconsPlaceZs6dn => 'Pretória, África do Sul';

  @override
  String get toolsBeaconsPlace5z4b => 'Kikuyu, Quênia';

  @override
  String get toolsBeaconsPlace4x6tu => 'Tel Aviv, Israel';

  @override
  String get toolsBeaconsPlaceOh2b => 'Lohja, Finlândia';

  @override
  String get toolsBeaconsPlaceCs3b => 'Madeira, Portugal';

  @override
  String get toolsBeaconsPlaceLu4aa => 'Buenos Aires, Argentina';

  @override
  String get toolsBeaconsPlaceOa4b => 'Lima, Peru';

  @override
  String get toolsBeaconsPlaceYv5b => 'Caracas, Venezuela';

  @override
  String get toolsFeedlineTitle => 'Perdas da linha';

  @override
  String get toolsFeedlineHint => 'Perdas de um coaxial, ROE no rádio, comprimentos de secções';

  @override
  String get toolsFeedlineCable => 'Cabo';

  @override
  String get toolsFeedlineLength => 'Comprimento (m)';

  @override
  String get toolsFeedlineFrequency => 'Frequência (MHz)';

  @override
  String get toolsFeedlineSwr => 'ROE na antena';

  @override
  String get toolsFeedlinePower => 'Potência entregue à linha (W)';

  @override
  String get toolsFeedlineInvalid => 'Comprimento ≥ 0, frequência e potência > 0, ROE ≥ 1';

  @override
  String get toolsFeedlineMatchedLoss => 'Perdas com carga adaptada';

  @override
  String get toolsFeedlineTotalLoss => 'Perdas com esta ROE';

  @override
  String get toolsFeedlineSwrAtRadio => 'ROE vista do rádio';

  @override
  String get toolsFeedlinePowerAtAntenna => 'Potência na antena';

  @override
  String get toolsFeedlineElectricalLength => 'Comprimento elétrico';

  @override
  String get toolsFeedlineSections => 'Secções de linha a esta frequência';

  @override
  String get toolsFeedlineImpedance => 'Impedância';

  @override
  String get toolsFeedlineVelocityFactor => 'Fator de velocidade';

  @override
  String get toolsFeedlineQuarterWave => 'Quarto de onda (λ/4)';

  @override
  String get toolsFeedlineHalfWave => 'Meia onda (λ/2)';

  @override
  String get toolsFeedlineNote => 'Atenuações nominais: o cabo real, os conectores e a idade acrescentam mais. As perdas com ROE incluem as viagens adicionais da potência refletida pela linha.';

  @override
  String get toolsLinkTitle => 'Balanço de ligação';

  @override
  String get toolsLinkHint => 'Horizonte rádio, perdas em espaço livre e sinal recebido';

  @override
  String get toolsLinkHorizonSection => 'Horizonte rádio';

  @override
  String get toolsLinkHeightA => 'Altura da tua antena (m)';

  @override
  String get toolsLinkHeightB => 'Altura da antena deles (m)';

  @override
  String get toolsLinkInvalidHeight => 'Alturas ≥ 0';

  @override
  String get toolsLinkHorizonA => 'O teu horizonte';

  @override
  String get toolsLinkHorizonB => 'O horizonte deles';

  @override
  String get toolsLinkLineOfSight => 'Alcance em linha de vista';

  @override
  String get toolsLinkPathSection => 'Percurso';

  @override
  String get toolsLinkPower => 'Potência do transmissor (W)';

  @override
  String get toolsLinkTxLoss => 'Perdas da linha (dB)';

  @override
  String get toolsLinkTxGain => 'Ganho da tua antena (dBi)';

  @override
  String get toolsLinkRxGain => 'Ganho da antena deles (dBi)';

  @override
  String get toolsLinkFrequency => 'Frequência (MHz)';

  @override
  String get toolsLinkDistance => 'Distância (km)';

  @override
  String get toolsLinkInvalid => 'Potência, frequência e distância > 0; perdas da linha ≥ 0; os ganhos devem ser números';

  @override
  String get toolsLinkEirp => 'PIRE';

  @override
  String get toolsLinkErp => 'PAR';

  @override
  String get toolsLinkPathLoss => 'Perdas em espaço livre';

  @override
  String get toolsLinkReceived => 'Sinal no outro extremo';

  @override
  String get toolsLinkReceivedVoltage => 'Tensão no outro extremo (50 Ω)';

  @override
  String get toolsLinkSMeter => 'S-meter';

  @override
  String get toolsLinkBeyondHorizon => 'Além do horizonte rádio para estas alturas de antena';

  @override
  String get toolsLinkNote => 'Valores em espaço livre: terreno, edifícios, árvores e o solo acrescentam perdas, por isso é o melhor caso. A PAR refere-se a um dipolo e a PIRE a um radiador isotrópico, com 2,15 dB de diferença.';

  @override
  String get toolsCircuitTitle => 'Circuitos de RF';

  @override
  String get toolsCircuitHint => 'Ressonância e reactância LC, atenuadores, redes de adaptação';

  @override
  String get toolsCircuitResonanceSection => 'Circuito ressonante';

  @override
  String get toolsCircuitFrequency => 'Frequência (MHz)';

  @override
  String get toolsCircuitInductance => 'Indutância (µH)';

  @override
  String get toolsCircuitCapacitance => 'Capacidade (pF)';

  @override
  String get toolsCircuitInductanceResult => 'Indutância';

  @override
  String get toolsCircuitCapacitanceResult => 'Capacidade';

  @override
  String get toolsCircuitResonanceHelp => 'Introduz dois valores; o terceiro é calculado.';

  @override
  String get toolsCircuitInvalid => 'Os valores devem ser > 0';

  @override
  String get toolsCircuitResonantFrequency => 'Frequência de ressonância';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return 'Reactância indutiva a $frequency';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return 'Reactância capacitiva a $frequency';
  }

  @override
  String get toolsCircuitAttenuatorSection => 'Atenuador';

  @override
  String get toolsCircuitAttenuation => 'Atenuação (dB)';

  @override
  String get toolsCircuitImpedance => 'Impedância (Ω)';

  @override
  String get toolsCircuitPiSeries => 'π: resistência em série';

  @override
  String get toolsCircuitPiShunt => 'π: resistência à massa em cada extremo';

  @override
  String get toolsCircuitTeeSeries => 'T: resistência em série em cada extremo';

  @override
  String get toolsCircuitTeeShunt => 'T: resistência à massa';

  @override
  String get toolsCircuitPadSection => 'Rede de adaptação de perda mínima';

  @override
  String get toolsCircuitPadHigh => 'Impedância maior (Ω)';

  @override
  String get toolsCircuitPadLow => 'Impedância menor (Ω)';

  @override
  String get toolsCircuitPadInvalid => 'Ambas as impedâncias devem ser > 0 e diferentes';

  @override
  String get toolsCircuitPadSeries => 'Resistência em série (lado de maior impedância)';

  @override
  String get toolsCircuitPadShunt => 'Resistência em paralelo (lado de menor impedância)';

  @override
  String get toolsCircuitPadLoss => 'Perdas';

  @override
  String get toolsCircuitNote => 'Os valores de resistência são exatos; escolhe os valores normalizados mais próximos e confirma com um multímetro. A rede é a menor perda que uma rede resistiva consegue entre duas impedâncias, 5,7 dB de 75 Ω para 50 Ω.';

  @override
  String get toolsMatchTitle => 'Adaptação em L';

  @override
  String get toolsMatchHint => 'Valores de bobina e condensador para adaptar uma antena à linha';

  @override
  String get toolsMatchFrequency => 'Frequência (MHz)';

  @override
  String get toolsMatchResistance => 'Resistência da antena R (Ω)';

  @override
  String get toolsMatchReactance => 'Reactância da antena X (Ω)';

  @override
  String get toolsMatchReference => 'Impedância da linha Z₀ (Ω)';

  @override
  String get toolsMatchInvalid => 'Frequência, resistência e impedância da linha > 0; a reactância deve ser um número';

  @override
  String get toolsMatchSwrBefore => 'ROE antes da adaptação';

  @override
  String get toolsMatchAlreadyMatched => 'Já adaptada; não é preciso rede.';

  @override
  String toolsMatchSolution(int index, String kind) {
    return 'Solução $index · $kind';
  }

  @override
  String get toolsMatchLowPass => 'passa-baixo';

  @override
  String get toolsMatchHighPass => 'passa-alto';

  @override
  String get toolsMatchSeriesAtAntenna => 'Em série com a antena';

  @override
  String get toolsMatchSeriesAtRadio => 'Em série com o rádio';

  @override
  String get toolsMatchShuntAcrossAntenna => 'Em paralelo na antena';

  @override
  String get toolsMatchShuntAcrossRadio => 'Em paralelo no rádio';

  @override
  String get toolsMatchQ => 'Q carregado';

  @override
  String get toolsMatchNoElement => 'Não é preciso componente aqui';

  @override
  String get toolsMatchNote => 'Assumem-se componentes sem perdas. «Em série» fica entre os dois lados; «em paralelo» entre a linha e a massa. A forma passa-baixo também atenua harmónicas; a passa-alto costuma precisar de componentes mais pequenos.';

  @override
  String get learnReceiveTitle => 'Recepção';

  @override
  String get learnListen => 'Reproduzindo';

  @override
  String get learnReady => 'Pronto';

  @override
  String get learnReplay => 'Reproduzir novamente';

  @override
  String get learnAnswerHint => 'Digite o que ouviu';

  @override
  String get learnSubmit => 'Conferir';

  @override
  String get learnNext => 'Próximo';

  @override
  String get learnFinish => 'Finalizar';

  @override
  String get learnDone => 'Concluído';

  @override
  String get learnBackspace => 'Excluir';

  @override
  String get learnSpace => 'Espaço';

  @override
  String get learnSent => 'Transmitido';

  @override
  String get learnYourCopy => 'Sua recepção';

  @override
  String get learnRoundPerfect => 'Recepção perfeita!';

  @override
  String get learnSessionSummary => 'Resumo da sessão';

  @override
  String get learnLessonPassed => 'Lição concluída';

  @override
  String get learnLessonNotPassed => 'Continue praticando: 90% desbloqueia o próximo caractere';

  @override
  String get learnWeakChars => 'Precisa melhorar';

  @override
  String get learnConfusions => 'Confusões';

  @override
  String get learnNoFeedbackWarning => 'Som, flashes e vibração estão desligados: a tela piscará no lugar deles.';

  @override
  String get learnStraightKeyLabel => 'CHAVE';

  @override
  String get learnDitLabel => 'PONTO';

  @override
  String get learnDahLabel => 'TRAÇO';

  @override
  String get learnSettingsTitle => 'Configurações de treinamento';

  @override
  String get learnCharacterSpeed => 'Velocidade dos caracteres';

  @override
  String get learnFarnsworth => 'Espaçamento Farnsworth';

  @override
  String get learnFarnsworthHelp => 'Os caracteres continuam rápidos; os intervalos entre eles se alongam até esta velocidade.';

  @override
  String get learnEffectiveSpeed => 'Velocidade efetiva';

  @override
  String get learnTone => 'Tom';

  @override
  String get learnPlaySample => 'Reproduzir exemplo';

  @override
  String get learnSessionLength => 'Caracteres por sessão';

  @override
  String get learnFeedback => 'Retorno sensorial';

  @override
  String get learnSound => 'Som';

  @override
  String get learnFlash => 'Flash da tela';

  @override
  String get learnHaptic => 'Vibração';

  @override
  String get referenceReferenceTitle => 'Referência de Morse';

  @override
  String get referenceTranslatorTitle => 'Tradutor';

  @override
  String get referencePlay => 'Reproduzir';

  @override
  String get referenceStop => 'Parar';

  @override
  String get referenceClear => 'Limpar';

  @override
  String get referenceClose => 'Fechar';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => 'Buscar caracteres, sinais de procedimento, códigos Q…';

  @override
  String get referenceClearSearch => 'Limpar busca';

  @override
  String get referenceNoResults => 'Nenhum resultado para sua busca.';

  @override
  String get referenceCategories => 'Todas as categorias';

  @override
  String get referenceSectionAlphabet => 'Alfabeto';

  @override
  String get referenceSectionPunctuation => 'Pontuação';

  @override
  String get referenceSectionProsigns => 'Sinais de procedimento';

  @override
  String get referenceSectionQCodes => 'Códigos Q';

  @override
  String get referenceSectionAbbreviations => 'Abreviações CW';

  @override
  String get referenceSectionKoch => 'Ordem Koch';

  @override
  String get referenceAlphabetHint => 'Selecione um cartão para ouvir o caractere e ver a dica de memorização, se houver.';

  @override
  String get referenceKochHint => 'Ordem de introdução dos caracteres no método Koch (sequência LCWO). Comece com K e M; adicione um ao atingir 90% de acertos na recepção.';

  @override
  String get referenceMnemonicTitle => 'Dica de memorização';

  @override
  String get referenceMeaningLabel => 'Significado';

  @override
  String get referencePlaybackSettings => 'Configurações de reprodução';

  @override
  String get referenceCharacterSpeed => 'Velocidade dos caracteres';

  @override
  String get referenceFarnsworth => 'Espaçamento Farnsworth';

  @override
  String get referenceFarnsworthHelp => 'Os caracteres mantêm a velocidade máxima; os intervalos se alongam até a velocidade efetiva.';

  @override
  String get referenceEffectiveSpeed => 'Velocidade efetiva';

  @override
  String get referenceTone => 'Tom';

  @override
  String get referenceModeTextToMorse => 'Texto → Morse';

  @override
  String get referenceModeMorseToText => 'Morse → Texto';

  @override
  String get referenceModeKey => 'Transmitir';

  @override
  String get referenceTextInputLabel => 'Texto';

  @override
  String get referenceTextInputHint => 'Digite o texto para codificar…';

  @override
  String get referencePatternOutputLabel => 'Morse';

  @override
  String get referenceCopyPattern => 'Copiar código';

  @override
  String get referencePatternCopied => 'Código copiado';

  @override
  String get referencePatternInputLabel => 'Morse';

  @override
  String get referencePatternInputHint => 'Digite . e -, um espaço entre letras e / entre palavras';

  @override
  String get referenceTextOutputLabel => 'Texto';

  @override
  String get referenceCopyText => 'Copiar texto';

  @override
  String get referenceTextCopied => 'Texto copiado';

  @override
  String get referenceUnknownPatternHelp => 'Os códigos sem caractere correspondente aparecem como <código>.';

  @override
  String get referenceKeypadDit => 'Ponto';

  @override
  String get referenceKeypadDah => 'Traço';

  @override
  String get referenceKeypadCharGap => 'Intervalo entre letras';

  @override
  String get referenceKeypadWordGap => 'Intervalo entre palavras';

  @override
  String get referenceKeypadBackspace => 'Apagar';

  @override
  String get referenceKeyHint => 'Segure a chave para transmitir. No teclado, segure Espaço.';

  @override
  String get referenceKeyLabel => 'CHAVE';

  @override
  String get referenceKeyDecodedLabel => 'Decodificado';

  @override
  String get referenceKeyPendingLabel => 'Transmitindo';

  @override
  String get listenTitle => 'Escutar';

  @override
  String get listenStart => 'Iniciar';

  @override
  String get listenStop => 'Parar';

  @override
  String get listenStarting => 'Iniciando microfone...';

  @override
  String get listenClear => 'Limpar texto';

  @override
  String get listenCopy => 'Copiar texto';

  @override
  String get listenCopied => 'Texto decodificado copiado';

  @override
  String get listenSettings => 'Configurações de escuta';

  @override
  String get listenDecoded => 'Decodificação ao vivo';

  @override
  String get listenEmptyHint => 'Aponte o microfone para um tom Morse. O texto decodificado aparecerá aqui.';

  @override
  String get listenIdleHint => 'Toque em Iniciar para escutar um tom Morse.';

  @override
  String get listenNotListening => 'Escuta inativa';

  @override
  String get listenPending => 'Recebendo';

  @override
  String get listenSpeed => 'Velocidade';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => 'Sinal';

  @override
  String get listenToneOn => 'Tom';

  @override
  String get listenTone => 'Frequência do tom';

  @override
  String get listenToneLocked => 'Tom fixado';

  @override
  String get listenToneSearching => 'Buscando';

  @override
  String get listenToneManual => 'Manual';

  @override
  String get listenAutoTune => 'Sintonia automática';

  @override
  String get listenAutoTuneHelp => 'Acompanha o tom mais forte entre 400 e 1000 Hz. Arraste o controle para sintonizar manualmente.';

  @override
  String get listenRetune => 'Automático';

  @override
  String get listenBlockSize => 'Bloco de análise';

  @override
  String get listenBlockSizeHelp => 'Blocos menores localizam os limites dos elementos com mais precisão, mas captam mais ruído. 256 amostras (5,3 ms) são adequadas para 5–40 WPM.';

  @override
  String get listenMinElement => 'Elemento mais curto';

  @override
  String get listenMinElementHelp => 'Tons e intervalos mais curtos são ignorados como estalos e falhas de sinal.';

  @override
  String get listenPermissionDenied => 'O acesso ao microfone foi negado. Permita-o nas configurações do sistema e tente novamente.';

  @override
  String get listenPermissionRetry => 'Tentar novamente';

  @override
  String get listenStartFailed => 'Não foi possível iniciar o microfone.';

  @override
  String get listenNoInput => 'Nenhum microfone foi encontrado. Conecte um e tente novamente.';

  @override
  String get listenStreamFailed => 'O microfone parou inesperadamente. Tente novamente.';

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
    return '$samples amostras ($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => 'A escuta parou enquanto o aplicativo estava em segundo plano.';

  @override
  String get notificationOpen => 'Abrir';

  @override
  String get notificationChannelMessages => 'Mensagens';

  @override
  String get notificationChannelMessagesDescription => 'Novas mensagens Morse de amigos e grupos';

  @override
  String get notificationChannelFriendRequests => 'Solicitações de amizade';

  @override
  String get notificationChannelFriendRequestsDescription => 'Alguém quer adicionar você como amigo';

  @override
  String get notificationChannelGroupInvites => 'Convites para grupos';

  @override
  String get notificationChannelGroupInvitesDescription => 'Um amigo convidou você para um grupo';

  @override
  String get notificationNewMessage => 'Nova mensagem';

  @override
  String get notificationFriendRequestTitle => 'Nova solicitação de amizade';

  @override
  String get accountNewPasswordRequired => 'Digite uma nova senha';

  @override
  String get accountToxIdQrSemantics => 'Código QR do Tox ID';

  @override
  String get accountBackupSaveDialogTitle => 'Salvar backup do DitMesh';

  @override
  String get accountBackupShareSubject => 'Backup da identidade DitMesh';

  @override
  String get accountBackupChooseDialogTitle => 'Escolher backup do DitMesh';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count novas mensagens',
      one: '$count nova mensagem',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return 'Solicitação de amizade de $name';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name: $message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return 'Convite para $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name convidou você';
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
  String get desktopTraySoundOn => 'Som ligado';

  @override
  String get desktopTraySoundOff => 'Som desligado';

  @override
  String desktopTrayQuit(String app) {
    return 'Sair do $app';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens não lidas',
      one: '$count mensagem não lida',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => 'Ligado';

  @override
  String get listenStateOff => 'Desligado';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Restam $count bytes',
      one: 'Resta $count byte',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count membros',
      one: '$count membro',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return 'Amigos ($count)';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return 'Solicitações de amizade ($count)';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return 'Convites para grupos ($count)';
  }

  @override
  String chatMembersTitleCount(int count) {
    return 'Membros · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return 'Convidado por $name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name (você)';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label: $value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return 'Código telegráfico chinês: $codes';
  }

  @override
  String get referenceTelegraphMainland => 'China continental 1983';

  @override
  String get referenceTelegraphTaiwan => 'Taiwan / Hong Kong';

  @override
  String get referenceTelegraphNone => 'Não consta neste código';

  @override
  String get appearanceTitle => 'Aparência';

  @override
  String get appearanceStyles => 'Estilo da interface';

  @override
  String get appearanceChoose => 'Escolha um estilo, veja a prévia e aplique';

  @override
  String get appearanceMode => 'Luminosidade';

  @override
  String get appearancePreview => 'Prévia';

  @override
  String get appearanceApply => 'Aplicar estilo';

  @override
  String get appearanceRestore => 'Restaurar padrões';

  @override
  String get appearanceApplied => 'Aparência salva';

  @override
  String get appearanceSaveFailed => 'Não foi possível salvar a aparência. Tente novamente.';

  @override
  String get appearanceClassic => 'Manual de latão';

  @override
  String get appearanceWhite => 'Branco minimalista';

  @override
  String get appearanceRadio => 'Rádio noturno';

  @override
  String get appearanceCartoon => 'Desenho leve';

  @override
  String get appearanceLight => 'Claro';

  @override
  String get appearanceDark => 'Escuro';

  @override
  String get appearanceSubtitle => 'Cinco estilos com modos claro e escuro';

  @override
  String get chatHistoryConversationHideFailed => 'O histórico local foi apagado. Não foi possível ocultar a conversa.';

  @override
  String get chatHistorySendPending => 'Aguarde a conclusão da operação atual ou cancele as mensagens em fila e tente novamente.';

  @override
  String get chatClearHistoryBody => 'Excluir o histórico desta conversa neste dispositivo? As cópias em outros dispositivos não serão afetadas. Esta ação não pode ser desfeita.';

  @override
  String get chatLoadEarlier => 'Carregar mensagens anteriores';

  @override
  String get chatHistoryLoadFailed => 'Não foi possível carregar as mensagens anteriores. Toque para tentar novamente.';

  @override
  String get chatRetryHistory => 'Tentar novamente';

  @override
  String chatNewMessages(int count) {
    return '$count novas mensagens';
  }

  @override
  String get chatSelfMe => 'Eu';

  @override
  String get chatSelfLocalOnly => 'Salvo apenas neste dispositivo';

  @override
  String get chatSelfContactSubtitle => 'Rascunhos, prática e notas · nunca enviados';

  @override
  String get learnLeaveDrillTitle => 'Sair desta sessão?';

  @override
  String get learnLeaveDrillBody => 'As rodadas desta sessão não serão salvas.';

  @override
  String get learnLeaveDrillConfirm => 'Sair';

  @override
  String get chatScanQrPermissionDenied => 'O DitMesh precisa de acesso à câmera para ler um código QR. Permita-o nas configurações do sistema.';

  @override
  String get chatScanQrCameraUnavailable => 'A câmera não está disponível neste dispositivo.';

  @override
  String get learnReplayAssistedNote => 'Repetido: esta sessão conta como prática, mas não desbloqueia lições nem atualiza revisões.';

  @override
  String get messageStatusCancelled => 'Cancelado — nunca enviado';

  @override
  String get chatMessageLearnActions => 'Ações da mensagem';

  @override
  String get chatPracticeMessage => 'Praticar esta mensagem';

  @override
  String get chatListenOnly => 'Treino só de escuta';

  @override
  String get chatListenOnlyHidden => 'Só escuta: toque em reproduzir';

  @override
  String get chatPracticeTitle => 'Prática de cópia';

  @override
  String chatPracticeUnsupported(String chars) {
    return 'Esta mensagem tem caracteres sem código Morse: $chars. Eles serão omitidos.';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return '$count símbolos podem ser praticados.';
  }

  @override
  String get chatPracticeNothingTrainable => 'Nada nesta mensagem pode ser praticado em Morse.';

  @override
  String get chatPracticeConfirm => 'Praticar o resto';

  @override
  String get chatPracticeHint => 'Dica';

  @override
  String chatPracticeHintShown(String symbols) {
    return 'Dica: $symbols …';
  }

  @override
  String get chatPracticeAssisted => 'Com ajuda: conta como prática, não para revisões nem sugestão de velocidade.';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '$wrong errados · $missed omitidos · $extra a mais';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return 'Praticar erros: $symbols';
  }

  @override
  String get chatSearchMessages => 'Pesquisar mensagens';

  @override
  String get chatSearchHint => 'Pesquisar nesta conversa';

  @override
  String get chatSearchAnyone => 'Todos os remetentes';

  @override
  String get chatSearchMe => 'Eu';

  @override
  String get chatSearchThem => 'A outra pessoa';

  @override
  String get chatSearchAnyDate => 'Qualquer data';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => 'Favoritos';

  @override
  String get chatSearchNoResults => 'Nenhuma mensagem correspondente.';

  @override
  String get chatSearchMore => 'Carregar mais';

  @override
  String get chatAddBookmark => 'Favoritar';

  @override
  String get chatRemoveBookmark => 'Remover dos favoritos';

  @override
  String get chatBookmarked => 'Favoritado';

  @override
  String get chatBookmarkFailed => 'Não foi possível salvar o favorito.';

  @override
  String get chatRetrySend => 'Tentar enviar de novo';

  @override
  String get chatCancelSend => 'Cancelar envio';

  @override
  String get chatRetryQueued => 'Na fila de novo. Será enviada quando o contato estiver online.';

  @override
  String get chatSendCancelled => 'Cancelado. A mensagem nunca foi enviada.';

  @override
  String get chatRetryNotNeeded => 'Esta mensagem não está mais com falha.';

  @override
  String get chatCancelTooLate => 'Tarde demais: a mensagem já saiu e pode chegar.';

  @override
  String get chatSendControlUnavailable => 'Indisponível para esta mensagem.';

  @override
  String get chatSendControlFailed => 'Não funcionou. A mensagem mantém o estado; tente novamente.';

  @override
  String get workbenchTitle => 'Bancada de gravações';

  @override
  String get workbenchOpen => 'Gravações';

  @override
  String get workbenchImport => 'Importar gravação';

  @override
  String get workbenchEmpty => 'Importe uma gravação WAV para repetir, decodificar e copiar. Não precisa de microfone.';

  @override
  String get workbenchFormats => 'WAV, PCM de 16 bits, mono ou estéreo, 8/16/44,1/48 kHz; até 50 MB e 20 minutos.';

  @override
  String get workbenchBackupNote => 'As gravações ficam neste dispositivo e não entram no backup da identidade, a menos que você opte por incluí-las ao exportar. Títulos, notas e posições das seleções salvas sempre entram no backup.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => 'mono';

  @override
  String get workbenchStereo => 'estéreo';

  @override
  String get workbenchTruncated => 'O arquivo termina antes; só o áudio presente é usado.';

  @override
  String get workbenchErrorNotWav => 'Este não é um arquivo WAV.';

  @override
  String get workbenchErrorFormat => 'Por enquanto só WAV PCM de 16 bits é suportado (sem MP3, AAC ou WAV float).';

  @override
  String get workbenchErrorChannels => 'Só gravações mono ou estéreo são suportadas.';

  @override
  String get workbenchErrorRate => 'Taxa de amostragem não suportada. Use 8, 16, 44,1 ou 48 kHz.';

  @override
  String get workbenchErrorDamaged => 'O arquivo está danificado ou incompleto.';

  @override
  String get workbenchErrorTooLarge => 'O arquivo tem mais de 50 MB.';

  @override
  String get workbenchErrorTooLong => 'A gravação tem mais de 20 minutos.';

  @override
  String get workbenchErrorIo => 'Não foi possível ler o arquivo.';

  @override
  String get workbenchErrorMissing => 'O arquivo da gravação está faltando.';

  @override
  String get workbenchStart => 'Início (s)';

  @override
  String get workbenchEnd => 'Fim (s)';

  @override
  String get workbenchSelectAll => 'Selecionar tudo';

  @override
  String get workbenchPlay => 'Tocar seleção';

  @override
  String get workbenchStop => 'Parar';

  @override
  String get workbenchLoop => 'Repetir';

  @override
  String get workbenchPlayLimit => 'Só os primeiros 5 minutos de uma seleção maior são tocados.';

  @override
  String get workbenchAutoTune => 'Encontrar o tom automaticamente';

  @override
  String workbenchManualTone(int hz) {
    return 'Tom: $hz Hz';
  }

  @override
  String get workbenchDecode => 'Decodificar seleção';

  @override
  String get workbenchCancel => 'Cancelar';

  @override
  String workbenchDecoding(int percent) {
    return 'Decodificando… $percent%';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return 'Tom $hz Hz · cerca de $wpm PPM';
  }

  @override
  String get workbenchToneNotLocked => 'Nenhum tom estável; tente o ajuste manual.';

  @override
  String get workbenchNoText => 'Nada decodificado nesta seleção.';

  @override
  String workbenchUnknown(String patterns) {
    return 'Padrões desconhecidos: $patterns';
  }

  @override
  String get workbenchEdgeCut => 'Um símbolo na borda da seleção está cortado e pode estar errado.';

  @override
  String get workbenchToneNote => 'Travar o tom não é uma medida de confiança; confira o texto de ouvido.';

  @override
  String get workbenchModeDecoder => 'Decodificador';

  @override
  String get workbenchModeCopy => 'Copiar eu mesmo';

  @override
  String get workbenchDecoderHidden => 'O texto do decodificador fica oculto enquanto você copia.';

  @override
  String get workbenchShowDecoder => 'Mostrar texto do decodificador';

  @override
  String get workbenchReference => 'Texto de referência (opcional)';

  @override
  String get workbenchReferenceHelp => 'Cole o texto enviado; caso contrário, sua cópia é comparada com a saída do decodificador.';

  @override
  String get workbenchAgainstDecoder => 'Comparado com a saída do decodificador, que também pode estar errada.';

  @override
  String get workbenchSave => 'Salvar seleção';

  @override
  String get workbenchSaveTitle => 'Título';

  @override
  String get workbenchSaveNote => 'Nota';

  @override
  String get workbenchSaved => 'Seleção salva';

  @override
  String get workbenchSaveFailed => 'Não foi possível salvar a seleção.';

  @override
  String get workbenchLibrary => 'Seleções salvas';

  @override
  String get workbenchLibraryEmpty => 'Nenhuma seleção salva ainda.';

  @override
  String get workbenchMissing => 'Arquivo faltando — escolha-o de novo ou exclua a entrada.';

  @override
  String get workbenchRelink => 'Escolher o arquivo de novo';

  @override
  String get workbenchDelete => 'Excluir';

  @override
  String get guestTryLearning => 'Experimentar aprender primeiro';

  @override
  String get guestBanner => 'Modo convidado: o progresso fica neste dispositivo. O chat precisa de uma identidade.';

  @override
  String get guestGetIdentity => 'Configurar identidade';

  @override
  String get guestIdentityTitle => 'Identidade necessária';

  @override
  String get guestIdentityBody => 'Conversar pelo Tox requer sua própria identidade. Crie uma nova, restaure um backup ou desbloqueie a deste dispositivo. Seu progresso como convidado passa automaticamente para uma identidade nova.';

  @override
  String get guestClearData => 'Apagar dados de convidado';

  @override
  String get guestClearDataBody => 'Apaga o progresso, planos e materiais criados como convidado neste dispositivo. Identidades não são afetadas.';

  @override
  String get guestClearConfirm => 'Apagar';

  @override
  String get guestCleared => 'Dados de convidado apagados.';

  @override
  String get guestClearFailed => 'Não foi possível apagar os dados.';

  @override
  String get guestMigrationFailed => 'Sua identidade está pronta, mas o progresso de convidado ainda não foi movido. Ele está seguro neste dispositivo.';

  @override
  String get guestChoiceBody => 'Você também tem progresso de convidado. O progresso da identidade restaurada está em uso; nada foi mesclado.';

  @override
  String get guestChoiceKeep => 'Manter o restaurado';

  @override
  String get guestChoiceUseGuest => 'Usar o progresso de convidado';

  @override
  String get chatJumpToLatest => 'Mensagens mais recentes';

  @override
  String get chatMessageGone => 'Essa mensagem não está mais nesta conversa.';

  @override
  String get chatListenOnlyPreview => 'Nova mensagem — ouça para copiá-la';

  @override
  String get accountBackupMediaTitle => 'Incluir as gravações salvas?';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '$count gravações salvas ($size MB). Títulos, notas e posições sempre entram no backup; o áudio só se você incluir.';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return 'As gravações salvas ($size MB) são grandes demais para o backup; só títulos, notas e posições entram.';
  }

  @override
  String get accountBackupMediaInclude => 'Incluir gravações';

  @override
  String get accountBackupMediaSkip => 'Sem gravações';

  @override
  String get diagTitle => 'Diagnóstico de conexão';

  @override
  String get diagScopeIdentity => 'Todas as conversas desta identidade';

  @override
  String get diagScopeConversation => 'Apenas esta conversa';

  @override
  String get diagOpenSubtitle => 'Por que há mensagens aguardando e como reconectar';

  @override
  String get diagBannerDetails => 'Detalhes';

  @override
  String get diagSummaryNoIdentity => 'Nenhuma identidade está aberta, então não há conexão para verificar.';

  @override
  String get diagSummaryOnlinePeerOnline => 'Você está conectado à rede Tox e este contato está online. As mensagens chegam diretamente.';

  @override
  String get diagSummaryOnlinePeerOffline => 'Você está conectado, mas este contato está offline. As mensagens aguardam na caixa de saída deste dispositivo e são enviadas quando o contato ficar online.';

  @override
  String get diagSummaryOnline => 'Você está conectado à rede Tox.';

  @override
  String get diagSummaryConnecting => 'Conectando à rede Tox. Pode levar um minuto após iniciar o app ou trocar de rede.';

  @override
  String get diagSummaryOffline => 'Você não está conectado à rede Tox. Nada pode ser enviado ou recebido até a conexão voltar.';

  @override
  String get diagLocalLabel => 'Sua conexão';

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
    return 'Observado desde a volta ao app às $time';
  }

  @override
  String get diagLastOnlineLabel => 'Última conexão observada';

  @override
  String get diagLastOnlineNow => 'Conectado agora';

  @override
  String get diagLastOnlineNone => 'Nenhuma conexão observada ainda.';

  @override
  String get diagLastOnlineHint => 'Quando este dispositivo viu sua própria conexão pela última vez. Não é quando uma mensagem chegou a alguém.';

  @override
  String get diagPeerLabel => 'Contato';

  @override
  String get diagUnknown => 'Desconhecido';

  @override
  String get diagPeerUnknownHint => 'A presença de um contato só pode ser vista enquanto você está conectado.';

  @override
  String get diagPeerGroupHint => 'A presença dos membros aparece na lista de membros.';

  @override
  String get diagPendingLabel => 'Aguardando envio';

  @override
  String get diagPendingNone => 'Nada aguardando';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens',
      one: '1 mensagem',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return 'A mais antiga, na fila desde $time';
  }

  @override
  String get diagPendingUnknown => 'Desconhecido até o chat conectar';

  @override
  String get diagPendingHint => 'As mensagens na fila ficam neste dispositivo e são enviadas automaticamente quando o contato estiver acessível. O diagnóstico nunca as descarta nem reenvia.';

  @override
  String get diagReconnect => 'Reconectar este aparelho';

  @override
  String get diagReconnecting => 'Reconectando…';

  @override
  String diagReconnectFailed(String reason) {
    return 'Falha ao reconectar: $reason';
  }

  @override
  String get diagReconnectNote => 'Reconectar reinicia a tentativa de conexão. Ainda pode demorar para ficar online; esta página é atualizada quando isso acontecer.';

  @override
  String get diagAboutTitle => 'Como o DitMesh se conecta';

  @override
  String get diagAboutBody => 'Os aparelhos trocam mensagens diretamente via Tox, sem servidor central de mensagens. Nós públicos de inicialização ajudam a entrar na rede. As duas partes precisam estar online. O DitMesh reconecta ao voltar do segundo plano.';

  @override
  String get diagDetailsTitle => 'Detalhes técnicos';

  @override
  String get diagDetailIdentity => 'Identidade';

  @override
  String get diagDetailStatus => 'Estado';

  @override
  String get diagDetailObserved => 'Observado em';

  @override
  String get diagDetailQueued => 'Itens na fila';

  @override
  String get diagDetailError => 'Último código de erro';

  @override
  String get backupXTitle => 'Backup criptografado';

  @override
  String get backupXIntro => 'Escolha o que levar para outro dispositivo. O arquivo inteiro é criptografado com uma frase-senha definida aqui.';

  @override
  String get backupXCategoryIdentity => 'Identidade e perfil Tox';

  @override
  String get backupXCategoryTraining => 'Progresso e materiais de treino';

  @override
  String get backupXCategoryChat => 'Histórico de conversas, incluindo notas para mim';

  @override
  String get backupXCategoryMeta => 'Rascunhos, fixados e favoritos';

  @override
  String get backupXCategoryPrefs => 'Preferências do app';

  @override
  String get backupXPrefsHint => 'Reprodução, notificações, aparência e idioma. Nunca posições de janela nem atribuições de teclas.';

  @override
  String get backupXCategoryMedia => 'Gravações salvas';

  @override
  String get backupXMediaHint => 'Desligado por padrão: gravações podem ser grandes. Sem elas, só títulos e notas vão junto.';

  @override
  String get backupXCategoryPending => 'Mensagens não enviadas';

  @override
  String get backupXPendingHint => 'Voltam só para revisão e nunca são enviadas automaticamente.';

  @override
  String get backupXRequired => 'Obrigatório';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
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
    return 'Grande demais para incluir ($size)';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return 'O histórico da conversa exclui as mensagens da fila com entrega não confirmada ($count).';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count convites de grupo aguardando amigos offline não são levados.',
      one: '1 convite de grupo aguardando um amigo offline não é levado.',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => 'Guarde também a senha original da sua identidade. Para restaurá-la, você precisará dessa senha e da frase-senha do backup.';

  @override
  String backupXTotal(String size) {
    return 'Cerca de $size no total';
  }

  @override
  String get backupXPassphrase => 'Frase-senha do backup';

  @override
  String get backupXPassphraseConfirm => 'Repita a frase-senha';

  @override
  String get backupXPassphraseHint => 'Pelo menos 8 caracteres. É separada da senha da sua identidade e não pode ser recuperada.';

  @override
  String get backupXPassphraseTooShort => 'Use pelo menos 8 caracteres';

  @override
  String get backupXPassphraseMismatch => 'As frases-senha não coincidem';

  @override
  String get backupXExport => 'Criar backup criptografado';

  @override
  String get backupXExporting => 'Criando backup…';

  @override
  String get backupXMigrationNote => 'Vai trocar de aparelho? Feche o DitMesh com esta identidade no aparelho antigo antes de confirmar a restauração no novo. Após restaurar, o novo aparelho tentará se conectar.';

  @override
  String get backupXBusy => 'Seus dados mudaram durante o backup. Tente novamente.';

  @override
  String get backupXTooLarge => 'O backup é grande demais. Deixe as gravações de fora e tente novamente.';

  @override
  String get restoreXWrongPassphrase => 'Frase-senha errada, ou o arquivo foi alterado ou está incompleto.';

  @override
  String get restoreXUnsupported => 'Este backup foi feito por uma versão mais nova do DitMesh.';

  @override
  String get restoreXCheck => 'Abrir backup';

  @override
  String get restoreXPreviewTitle => 'Conteúdo do backup';

  @override
  String restoreXCreated(String date) {
    return 'Criado em $date';
  }

  @override
  String get restoreXIncluded => 'Incluído';

  @override
  String get restoreXExcluded => 'Não está neste backup';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens não enviadas voltam para revisão. Elas não serão enviadas automaticamente.',
      one: '1 mensagem não enviada volta para revisão. Ela não será enviada automaticamente.',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens estavam na fila quando o backup foi criado. Elas não foram incluídas.',
      one: 'Uma mensagem estava na fila quando o backup foi criado. Ela não foi incluída.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => 'Senha da identidade';

  @override
  String get restoreXIdentityPasswordNote => 'A identidade deste backup tem senha própria. Digite-a também.';

  @override
  String get restoreXConfirmTitle => 'Substituir a identidade deste dispositivo?';

  @override
  String get restoreXConfirmBody => 'O backup substitui a identidade e os dados deste aparelho. Feche o DitMesh com esta identidade no aparelho antigo antes de escolher Substituir e restaurar. Este aparelho tentará se conectar após restaurar.';

  @override
  String get restoreXConfirm => 'Substituir e restaurar';

  @override
  String get restoreXReportTitle => 'Restauração concluída';

  @override
  String get restoreXReportRestored => 'Restaurado';

  @override
  String get restoreXReportNotIncluded => 'Não restaurado';

  @override
  String get restoreXReportPrefsFailed => 'Não foi possível aplicar as preferências; as anteriores foram mantidas.';

  @override
  String restoreXReportPendingReview(int count) {
    return 'O backup trouxe $count mensagens não enviadas. Abra a revisão abaixo para conferi-las.';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens na fila quando o backup foi criado não foram incluídas. Confira o aparelho antigo antes de reenviar.',
      one: 'Uma mensagem na fila quando o backup foi criado não foi incluída. Confira o aparelho antigo antes de reenviar.',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count convites de grupo na fila não foram reenviados.',
      one: '1 convite de grupo na fila não foi reenviado.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => 'Se o DitMesh ainda estiver usando esta identidade no aparelho antigo, feche-o agora.';

  @override
  String get restoreXReportDone => 'Concluído';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mensagens não enviadas do seu dispositivo anterior',
      one: '1 mensagem não enviada do seu dispositivo anterior',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => 'Mensagens não enviadas';

  @override
  String get pendingReviewBody => 'Estas mensagens estavam na fila do aparelho antigo quando foi feito o backup. As cópias restauradas são para revisão e não são enviadas automaticamente. Verifique se o aparelho antigo as enviou antes de repeti-las.';

  @override
  String pendingReviewQueuedAt(String time) {
    return 'Na fila desde $time no dispositivo anterior';
  }

  @override
  String get pendingReviewDismiss => 'Descartar';

  @override
  String get pendingReviewDismissAll => 'Descartar tudo';

  @override
  String get pendingReviewEmpty => 'Nada mais para revisar.';

  @override
  String get backupXWizardInside => 'O arquivo inteiro é criptografado com a frase escolhida. A identidade sempre é incluída. Treino e outros dados são exportados conforme sua seleção. Guarde o arquivo e a frase em local seguro fora deste dispositivo.';

  @override
  String get backupXMeSubtitle => 'Criptografe o backup da identidade e escolha se deseja incluir conversas e progresso dos treinos.';

  @override
  String get keysTitle => 'Teclas e manipuladores externos';

  @override
  String get keysMeSubtitle => 'Atribuição de teclas, paletas e adaptadores USB';

  @override
  String get keysIntro => 'Configure teclas de dispositivos que enviam eventos de teclado do sistema, como adaptadores USB ou Bluetooth no modo teclado. O perfil guarda as associações.';

  @override
  String get keysStandardProfile => 'Padrão';

  @override
  String get keysUnnamed => 'Perfil sem nome';

  @override
  String get keysEdit => 'Editar';

  @override
  String get keysNewProfile => 'Novo perfil';

  @override
  String get keysLimitations => 'Não há conexão direta a protocolos Bluetooth específicos de manipuladores, MIDI ou portas seriais, nem controle de firmware ou transmissor. Os adaptadores testados constam na documentação.';

  @override
  String get keysEditTitle => 'Perfil de teclas';

  @override
  String get keysName => 'Nome do perfil';

  @override
  String get keysActionStraight => 'Manipulador vertical';

  @override
  String get keysActionDit => 'Paleta de ponto';

  @override
  String get keysActionDah => 'Paleta de traço';

  @override
  String get keysPressKey => 'Pressione uma tecla…';

  @override
  String get keysNone => 'Não definido';

  @override
  String get keysSet => 'Definir';

  @override
  String keysReserved(String key) {
    return '$key é reservada pelo sistema ou pelo app; escolha outra tecla.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key já é usada para $action.';
  }

  @override
  String keysConflictSave(String keys) {
    return 'Cada tecla só pode fazer uma coisa: $keys está atribuída duas vezes.';
  }

  @override
  String get keysMissing => 'Defina as teclas que este modo precisa (as duas paletas no iâmbico).';

  @override
  String get keysSwapPaddles => 'Inverter paletas (canhoto)';

  @override
  String get keysKeyerMode => 'Modo do manipulador';

  @override
  String get keysIambicA => 'Iâmbico A';

  @override
  String get keysIambicB => 'Iâmbico B';

  @override
  String get keysAdapterKeyer => 'O adaptador gera os próprios elementos';

  @override
  String get keysAdapterKeyerHint => 'Para adaptador com manipulador próprio: suas pressões temporizadas são usadas como estão, sem um segundo manipulador iâmbico no app.';

  @override
  String get keysAppSidetone => 'Tom local do app ao manipular';

  @override
  String get keysAppSidetoneHint => 'Desligue quando o adaptador gerar o próprio tom. A decodificação não é afetada.';

  @override
  String get keysTestTitle => 'Teste';

  @override
  String get keysTestNote => 'Só teste: nada é enviado nem somado ao seu treino.';

  @override
  String get keysTestRelease => 'Soltar teclas';

  @override
  String get keysAdapterActive => 'O manipulador do adaptador é usado: as teclas de paleta agem como manipulador vertical.';

  @override
  String keysHintCustom(String keys) {
    return 'Teclas: $keys';
  }

  @override
  String get telegraphCodebook => 'Livro de códigos';

  @override
  String get telegraphCodebookMainland => 'China continental';

  @override
  String get telegraphCodebookTaiwan => 'Taiwan';

  @override
  String get telegraphInterpretAction => 'Interpretar como código telegráfico chinês';

  @override
  String get telegraphInterpretTitle => 'Interpretação do código telegráfico';

  @override
  String get telegraphInterpretNote => 'Só exibido aqui: a mensagem não muda e nada é enviado.';

  @override
  String get telegraphUnresolved => 'Não resolvido: nenhum caractere tem este código';

  @override
  String get telegraphMalformed => 'Não é um grupo de quatro dígitos';

  @override
  String get telegraphNotCode => 'Texto, mantido como está';

  @override
  String get telegraphAmbiguous => 'Vários caracteres compartilham este código';

  @override
  String get groupPracticeTitle => 'Prática em grupo';

  @override
  String get groupPracticeIntro => 'O instrutor manipula os exercícios no chat do grupo como de costume. Cada membro escolhe aqui uma mensagem de exercício e a copia na própria velocidade. Respostas e pontuações ficam no seu dispositivo; nada é enviado ao grupo.';

  @override
  String get groupPracticeNew => 'Nova sessão';

  @override
  String get groupPracticeTitleField => 'Título';

  @override
  String get groupPracticeCreate => 'Criar';

  @override
  String get groupPracticeInstructor => 'Instrutor';

  @override
  String get groupPracticeParticipant => 'Participante';

  @override
  String get groupPracticeInstructorHint => 'Manipule cada exercício no chat do grupo, adicione-o aqui como rodada e marque; anuncie as vezes no chat.';

  @override
  String get groupPracticeParticipantHint => 'Adicione as mensagens de exercício do instrutor como rodadas e copie cada uma aqui.';

  @override
  String get groupPracticeLocalNote => 'Apenas local: rodadas, papéis e resultados não são sincronizados com outros membros, e mensagens perdidas podem nunca chegar a todos.';

  @override
  String get groupPracticeAddRound => 'Adicionar exercício';

  @override
  String get groupPracticeNoMessages => 'Nenhuma mensagem adequada no histórico recente.';

  @override
  String get groupPracticeNotConnected => 'O histórico do grupo só fica disponível quando o chat conectar.';

  @override
  String get groupPracticeRoundOpen => 'A fazer';

  @override
  String get groupPracticeRoundDone => 'Feito';

  @override
  String get groupPracticeRoundUnavailable => 'Indisponível';

  @override
  String get groupPracticeSourceGone => 'A mensagem de exercício não está mais no histórico.';

  @override
  String get groupPracticeSourceLoading => 'Procurando a mensagem…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Copiado: $accuracy% ($count tentativas)',
      one: 'Copiado: $accuracy%',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => 'Copiar';

  @override
  String get groupPracticeRemoveRound => 'Remover rodada';

  @override
  String get groupPracticeSummary => 'Resumo';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '$done de $total rodadas feitas';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rodadas indisponíveis',
      one: '1 rodada indisponível',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return 'Precisão da cópia: $accuracy%';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tentativas com ajuda',
      one: '1 tentativa com ajuda',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return 'Para compartilhar, manipule você mesmo o resultado no chat do grupo, ex.: $done/$total $accuracy%. Nada é enviado automaticamente.';
  }

  @override
  String get groupPracticeComplete => 'Encerrar sessão';

  @override
  String get groupPracticeDeleteTitle => 'Excluir esta sessão?';

  @override
  String get groupPracticeDeleteBody => 'Suas rodadas e resultados locais são removidos deste dispositivo. Seu histórico de treino e as mensagens do grupo permanecem.';

  @override
  String get moderationBlock => 'Bloquear';

  @override
  String moderationBlockTitle(String name) {
    return 'Bloquear $name?';
  }

  @override
  String get moderationBlockFriendBody => 'A pessoa é removida dos seus amigos e a conversa com ela é apagada. Mensagens, solicitações de amizade e convites para grupos dela deixam de aparecer neste dispositivo. Ela não é avisada.';

  @override
  String get moderationBlockMemberBody => 'As mensagens dela neste grupo deixam de aparecer neste dispositivo. Ela não é avisada. O Tox dá a cada membro uma chave diferente em cada grupo, por isso isto vale só para este grupo.';

  @override
  String get moderationBlocked => 'Bloqueado';

  @override
  String get moderationUnblock => 'Desbloquear';

  @override
  String get moderationUnblocked => 'Desbloqueado';

  @override
  String get moderationBlockedTitle => 'Pessoas bloqueadas';

  @override
  String get moderationBlockedSubtitle => 'Mensagens, solicitações e convites ficam ocultos';

  @override
  String get moderationBlockedEmpty => 'Você não bloqueou ninguém.';

  @override
  String get moderationBlockedNote => 'O bloqueio funciona neste dispositivo: o Tox não tem servidor central, então pessoas bloqueadas ainda podem tentar falar com você, mas nada delas aparece aqui.';

  @override
  String get termsGateTitle => 'Diretrizes da comunidade';

  @override
  String get termsGateIntro => 'O DitMesh transmite via Tox sem servidor central de mensagens. Antes de começar, aceite estas regras:';

  @override
  String get termsGateRuleZero => 'Tolerância zero: nada de assédio, ódio, ameaças, conteúdo sexual envolvendo menores, spam ou qualquer coisa ilegal.';

  @override
  String get termsGateRuleContacts => 'As mensagens diretas vêm de contatos aceitos. Ao entrar em um grupo, você recebe as mensagens que os membros enviarem por lá.';

  @override
  String get termsGateRuleBlock => 'Bloqueie qualquer pessoa a partir de uma conversa, da lista de membros de um grupo, de uma solicitação de amizade ou de um convite.';

  @override
  String get termsGateAgree => 'Aceitar e continuar';

  @override
  String get termsGateReadFull => 'Ler os termos de uso completos';

  @override
  String get termsGateSaveFailed => 'Não foi possível salvar sua resposta. Tente de novo.';

  @override
  String get aboutPrivacyPolicy => 'Política de privacidade';

  @override
  String get aboutTermsOfUse => 'Termos de uso';

  @override
  String get aboutSupport => 'Suporte técnico';

  @override
  String get aboutLinkFailed => 'Não foi possível abrir o link, então ele foi copiado.';

  @override
  String get errorPeerBlocked => 'Você bloqueou esta pessoa. Desbloqueie-a primeiro em Eu → Pessoas bloqueadas.';

  @override
  String get offlineClearData => 'Apagar os dados de aprendizagem';

  @override
  String get offlineClearDataBody => 'Apaga o seu progresso, planos e materiais neste dispositivo.';

  @override
  String get offlineCleared => 'Dados de aprendizagem apagados.';

  @override
  String get offlineClearFailed => 'Não foi possível apagar os dados de aprendizagem.';

  @override
  String get learnStorageUnavailable => 'Não foi possível abrir os seus dados de treino neste dispositivo. Tente de novo.';

  @override
  String get backendStartupFailedTitle => 'Serviço de chat indisponível';

  @override
  String get backendStartupFailedBody => 'O DitMesh não conseguiu iniciar o serviço de rede Tox. Verifique se as bibliotecas nativas estão instaladas e tente novamente.';

  @override
  String get bootstrapTitle => 'Rede e nós de inicialização';

  @override
  String get bootstrapDescription => 'Nós públicos de inicialização ajudam este aparelho a entrar no Tox. Selecione os nós aqui.';

  @override
  String get bootstrapModeAuto => 'Automático';

  @override
  String get bootstrapModeManual => 'Manual';

  @override
  String get bootstrapModeLan => 'Servidor LAN';

  @override
  String get bootstrapAutoDescription => 'Iniciar com nós integrados e atualizar a lista oficial em segundo plano.';

  @override
  String get bootstrapManualDescription => 'Usar apenas o nó escolhido. Também pode inserir um nó LAN aqui.';

  @override
  String get bootstrapLanDescription => 'Executar um nó UDP/DHT local neste computador para outros dispositivos LAN.';

  @override
  String get bootstrapCurrentNode => 'Nó de bootstrap configurado';

  @override
  String get bootstrapNotTested => 'Ainda não testado';

  @override
  String get bootstrapHost => 'Host ou endereço IP';

  @override
  String get bootstrapPort => 'Porta UDP';

  @override
  String get bootstrapPublicKey => 'Chave pública DHT';

  @override
  String get bootstrapTestNode => 'Testar nó';

  @override
  String get bootstrapSaveNode => 'Usar nó testado';

  @override
  String get bootstrapChooseNode => 'Escolher nó público';

  @override
  String get bootstrapReachable => 'Resposta DHT recebida';

  @override
  String get bootstrapUnreachable => 'Sem resposta DHT';

  @override
  String get bootstrapInvalid => 'Host, porta ou chave pública inválidos';

  @override
  String get bootstrapUdpUnavailable => 'Este dispositivo não conseguiu executar o teste UDP. A ligação TCP não foi testada.';

  @override
  String get bootstrapProbeUnavailable => 'O teste não pôde iniciar. Isto não indica se o nó está acessível.';

  @override
  String get bootstrapFallback => 'Não foi possível carregar a lista oficial. A mostrar os nós de reserva integrados.';

  @override
  String get bootstrapMaintainer => 'Responsável';

  @override
  String get bootstrapLocation => 'Localização';

  @override
  String get bootstrapLastPing => 'Última verificação pública';

  @override
  String get bootstrapSwitchTitle => 'Mudar nó de inicialização';

  @override
  String get bootstrapSwitchQuestion => 'Usar este nó?';

  @override
  String get bootstrapNotTestedWarning => 'Este nó ainda não foi testado no seu dispositivo.';

  @override
  String get bootstrapFailedWarning => 'Este nó não respondeu ao teste UDP. Pode escolhê-lo na mesma.';

  @override
  String get bootstrapInconclusiveWarning => 'O teste foi inconclusivo. A ligação TCP não foi testada.';

  @override
  String get bootstrapSwitchConfirm => 'Usar nó';

  @override
  String get bootstrapRefresh => 'Atualizar lista';

  @override
  String get bootstrapStartLan => 'Iniciar nó LAN';

  @override
  String get bootstrapStopLan => 'Parar nó LAN';

  @override
  String get bootstrapLanStopped => 'Nó LAN parado';

  @override
  String get bootstrapLanRunning => 'Nó LAN ativo';

  @override
  String get bootstrapLanKeyChanges => 'A chave DHT muda ao reiniciar o nó. Partilhe a chave completa atual.';

  @override
  String get bootstrapLanFirewallHint => 'Outros dispositivos devem conseguir aceder a esta porta UDP através da firewall local.';

  @override
  String get bootstrapCopyNode => 'Copiar detalhes do nó';

  @override
  String get bootstrapShareNode => 'Partilhar detalhes do nó';

  @override
  String get bootstrapOperationFailed => 'Não foi possível aplicar a configuração de rede.';

  @override
  String get bootstrapServiceUnavailable => 'As configurações de rede não estão disponíveis para este motor.';

  @override
  String get bootstrapSource => 'Lista oficial de nós públicos';

  @override
  String get bootstrapOnline => 'Online';

  @override
  String get bootstrapOffline => 'Offline';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP: $udp · TCP: $tcp';
  }

  @override
  String get errorNotFriend => 'Esta pessoa já não está na sua lista de amigos. Adicione-a novamente para enviar mensagens.';

  @override
  String get chatAcceptWithPassword => 'Aceitar com palavra-passe';

  @override
  String chatGroupPasswordTitle(String name) {
    return 'Palavra-passe de $name';
  }

  @override
  String get chatGroupPasswordField => 'Palavra-passe do grupo';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name recusou a entrada: a palavra-passe está errada ou em falta.';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name recusou a entrada: o grupo está cheio.';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name recusou a entrada.';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name recusou a nova ligação. O histórico mantém-se; tente novamente com a palavra-passe do grupo.';
  }

  @override
  String get firstChatTitle => 'Seu primeiro chat Morse';

  @override
  String get firstChatStart => 'Começar';

  @override
  String get firstChatDismiss => 'Fechar guia';

  @override
  String get firstChatKeyTitle => '1. Envie CQ para si';

  @override
  String get firstChatKeyBody => 'Transmita CQ com a chave: um toque curto faz um ponto e um longo faz um traço. O rascunho decodificado é somente leitura.';

  @override
  String get firstChatSelf => 'Testar no meu chat pessoal';

  @override
  String get firstChatListenTitle => '2. Ouça e corrija';

  @override
  String get firstChatListenBody => 'Antes de enviar, ouça o rascunho pelo triângulo pequeno e corrija com Excluir ao lado do rascunho. Depois, reproduza a mensagem. Mensagens para você ficam neste aparelho.';

  @override
  String get firstChatFriendTitle => '3. Converse com um amigo';

  @override
  String get firstChatFriendBody => 'Abra Contatos, adicione seu amigo por QR ou Tox ID e espere que aceite o pedido.';

  @override
  String get firstChatFriend => 'Adicionar amigo';

  @override
  String get firstChatOnline => 'Os dois aplicativos devem estar abertos e conectados para entregar mensagens.';

  @override
  String get pendingMessagesRefresh => 'Atualizar lista';

  @override
  String get pendingMessagesTitle => 'Mensagens pendentes e com falha';

  @override
  String get pendingMessagesExplanation => 'As mensagens ficam neste dispositivo até que os dois aplicativos estejam conectados. Você pode cancelar ou tentar novamente após uma falha confirmada.';

  @override
  String get pendingMessagesEmpty => 'Nenhuma mensagem pendente ou com falha';

  @override
  String get deliveryDetailsTitle => 'Detalhes de entrega';

  @override
  String get deliveryLocalTitle => 'Salvo localmente';

  @override
  String get deliveryLocalDetail => 'Esta mensagem pessoal está salva neste dispositivo.';

  @override
  String get deliverySentDetail => 'O aplicativo passou a mensagem ao transporte e aguarda a confirmação do destinatário.';

  @override
  String get deliveryPeerTitle => 'Recebimento confirmado';

  @override
  String get deliveryPeerDetail => 'O destinatário confirmou o recebimento. Isso não confirma leitura ou reprodução.';

  @override
  String get deliveryGroupTitle => 'Recebido por um membro';

  @override
  String get deliveryGroupDetail => 'Pelo menos um membro confirmou o recebimento. Outros ainda podem estar desconectados.';

  @override
  String get deliveryLocalOffline => 'Este dispositivo ainda não está conectado.';

  @override
  String get deliveryPeerOffline => 'Seu amigo está desconectado.';

  @override
  String get deliveryGroupWaiting => 'Aguardando conexão ao grupo.';

  @override
  String get chatPreviewDraft => 'Ouvir rascunho';

  @override
  String get chatStopPreview => 'Parar prévia';

  @override
  String get chatMessagePlayback => 'Reproduzir mensagem';

  @override
  String get chatOriginalRhythm => 'Ritmo de transmissão original';

  @override
  String get chatListenerRhythm => 'Sua velocidade de escuta';

  @override
  String get chatOriginalAvailable => 'As marcações e pausas reais foram gravadas.';

  @override
  String get chatOriginalUnavailable => 'Ritmo original indisponível; usa sua velocidade de escuta.';

  @override
  String get chatOriginalPlaying => 'Reproduzindo o ritmo original';

  @override
  String get chatListenerPlaying => 'Reproduzindo na sua velocidade';

  @override
  String get chatPause => 'Pausar';

  @override
  String get chatResume => 'Continuar';

  @override
  String get chatPreviousWord => 'Palavra anterior';

  @override
  String get chatNextWord => 'Próxima palavra';

  @override
  String chatWordNumber(int number) {
    return 'Palavra $number';
  }

  @override
  String get chatRangeStart => 'Primeira palavra';

  @override
  String get chatRangeEnd => 'Última palavra';

  @override
  String get chatRepeatRange => 'Repetir palavras selecionadas';

  @override
  String get chatLoopRange => 'Repetir em ciclo';

  @override
  String get chatPlaybackProgress => 'Progresso da reprodução';

  @override
  String chatWordProgress(int current, int total) {
    return 'Palavra $current de $total';
  }

  @override
  String get chatOriginalPreference => 'Usar o ritmo original quando houver uma gravação correspondente.';

  @override
  String chatConversationActions(String name) {
    return 'Ações para $name';
  }

  @override
  String get chatDraftSaveFailed => 'Não foi possível guardar o rascunho. Mantenha este ecrã aberto ou envie-o agora.';

  @override
  String get chatSearchClearDates => 'Limpar intervalo de datas';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name recusou a nova ligação. O histórico mantém-se; pode tentar novamente.';
  }

  @override
  String get errorUnsupportedDataVersion => 'Estes dados foram salvos por uma versão mais recente do DitMesh. Atualize o aplicativo para abri-los. Os arquivos foram preservados.';

  @override
  String get desktopCloseToTray => 'Continuar na bandeja ao fechar a janela';

  @override
  String get desktopCloseToTrayDescription => 'Desativado: fechar a janela encerra o aplicativo. Requer uma bandeja disponível.';

  @override
  String get learnFlashNotice => 'Indicador pequeno intermitente. Evite em caso de fotossensibilidade; Reduzir movimento o mantém fixo.';

  @override
  String get learnHapticUnavailable => 'A vibração não está disponível neste dispositivo.';

  @override
  String get listenMissingCaptureTool => 'Instale pulseaudio-utils para usar o microfone no Linux.';

  @override
  String get locationServices => 'Localização';

  @override
  String get nearbyVisible => 'Visível para pessoas próximas';

  @override
  String get nearbyVisibleDesc => 'Quem participa dos mesmos grupos públicos do Tox pode ver seu nome de exibição e sua localização aproximada.';

  @override
  String get peopleNearby => 'Pessoas próximas';

  @override
  String get locationPermissionDenied => 'A permissão de localização foi negada. Autorize-a nas configurações do sistema para usar os recursos de localização.';

  @override
  String get locationServiceDisabled => 'Os serviços de localização estão desativados neste dispositivo.';

  @override
  String get locationUnavailable => 'Sua localização atual não está disponível no momento.';

  @override
  String get nearbyLocating => 'Buscando sua localização…';

  @override
  String get nearbyJoining => 'Buscando pessoas próximas…';

  @override
  String get nearbyNobody => 'Ainda não há ninguém por perto. As pessoas aparecerão aqui quando ficarem online.';

  @override
  String get nearbyDhtNotReady => 'Ainda não há conexão com a rede Tox.';

  @override
  String get nearbyNoLocation => 'Sua localização não está disponível.';

  @override
  String get nearbyOff => 'Ative Localização e “Visível para pessoas próximas” nas configurações para ver quem está por perto.';

  @override
  String nearbyPeopleCount(int count) {
    return '$count pessoas próximas';
  }

  @override
  String get nearbySayHi => 'Dizer olá';

  @override
  String get nearbySendRequest => 'Enviar solicitação';

  @override
  String get nearbyRequestMessageHint => 'Adicione uma mensagem curta (opcional)';

  @override
  String get nearbyRequestSent => 'Solicitação enviada.';

  @override
  String get nearbyRequestLimit => 'Muitas solicitações. Tente novamente mais tarde.';

  @override
  String get nearbyRequestTooLong => 'A mensagem é muito longa.';

  @override
  String get nearbyPeerGone => 'Essa pessoa não está mais por perto.';

  @override
  String get nearbyBlock => 'Bloquear';

  @override
  String get nearbyBlocked => 'Bloqueado durante esta sessão.';

  @override
  String get nearbyConsentTitle => 'Compartilhar seu ID Tox?';

  @override
  String nearbyConsentBody(String name) {
    return 'Seu ID Tox será enviado a $name para que essa pessoa possa enviar uma solicitação de amizade. Ninguém mais o receberá.';
  }

  @override
  String get nearbyPrivacyTitle => 'Pessoas próximas';

  @override
  String get nearbyPrivacyBody => 'O DitMesh compartilha seu nome de exibição e sua localização aproximada (com cerca de 100 m de precisão) em grupos públicos do Tox da sua região. Qualquer pessoa que entre em um desses grupos pode receber esses dados, independentemente da sua localização real. Seu ID Tox só é compartilhado se você enviar ou responder a uma solicitação de Pessoas próximas de forma explícita. O recurso só funciona com o app em primeiro plano. Ao sair da tela de pessoas próximas, o compartilhamento pode continuar por até 5 minutos enquanto o aplicativo estiver em primeiro plano. Desative a visibilidade para parar de compartilhar.';

  @override
  String get nearbyPrivacyAccept => 'Ativar visibilidade nas proximidades';

  @override
  String nearbyReplyBody(String name) {
    return '$name respondeu à solicitação que você enviou por Pessoas próximas. Adicionar aos amigos?';
  }

  @override
  String get nearbyUnnamed => 'Alguém por perto';

  @override
  String nearbyDistanceMeters(int meters) {
    return 'cerca de $meters m';
  }

  @override
  String nearbyDistanceKm(String km) {
    return 'cerca de $km km';
  }

  @override
  String get nearbyIncomingTitle => 'Solicitação de amizade de alguém por perto';

  @override
  String nearbyIncomingBody(String name) {
    return '$name quer adicionar você. Ao aceitar, você enviará uma solicitação de amizade com sua chave pública.';
  }

  @override
  String get nearbyIncomingAccept => 'Aceitar';

  @override
  String get nearbyIncomingDecline => 'Recusar';

  @override
  String get nearbyPaused => 'Pausado. Toque em atualizar para buscar novamente.';

  @override
  String get nearbyCellUnavailable => 'Sua região não está disponível no momento; uma nova tentativa será feita automaticamente.';

  @override
  String get locationServicesDesc => 'O DitMesh acessa sua localização apenas com o app aberto para as coordenadas atuais, o localizador de quadrícula, a busca opcional por pessoas próximas e mensagens de localização que você decide enviar no chat. A localização fica desativada por padrão.';

  @override
  String get locationUseCurrent => 'Usar localização atual';

  @override
  String get locationCurrent => 'Localização atual';

  @override
  String get locationSaveFailed => 'Não foi possível salvar as configurações de localização. Tente novamente.';

  @override
  String get locationSystemSettings => 'Abrir configurações do sistema';

  @override
  String get locationDisabledHint => 'Ative Localização nas configurações para usar sua posição atual.';

  @override
  String get nearbyUnavailable => 'Pessoas próximas estará disponível quando uma sessão Tox for aberta.';

  @override
  String get chatLocationLabel => 'Localização';

  @override
  String get chatSendLocation => 'Enviar localização atual';

  @override
  String get chatViewLocation => 'Ver localização compartilhada';

  @override
  String get chatLocationShareTitle => 'Compartilhar localização atual?';

  @override
  String chatLocationShareBody(String name) {
    return 'Enviar esta localização para $name? As coordenadas ficarão salvas no histórico desta conversa.';
  }

  @override
  String chatLocationSnapshot(String time) {
    return 'Partilhada em $time';
  }

  @override
  String get chatLocationInvalid => 'Esta mensagem de localização é inválida.';

  @override
  String get chatLocationNotShared => 'Esta pessoa ainda não compartilhou uma localização nesta conversa.';

  @override
  String get chatOpenMaps => 'Abrir no Mapas';

  @override
  String get chatCopyCoordinates => 'Copiar coordenadas';

  @override
  String get chatOpenMapsFailed => 'Não foi possível abrir um mapa desta localização.';

  @override
  String get chatLocationSent => 'Localização enviada.';

  @override
  String get chatLocationSendFailed => 'Não foi possível enviar esta localização. Tente novamente.';

  @override
  String get learnSettingsSaveFailed => 'Não foi possível salvar as configurações de treino. Tente novamente.';

  @override
  String get accountSectionPrivacy => 'Privacidade e permissões';

  @override
  String get accountPersonalInfoList => 'Dados pessoais coletados';

  @override
  String get accountThirdPartyShareList => 'Compartilhamento com terceiros';

  @override
  String get accountPermissionList => 'Permissões';

  @override
  String get privacyConsentTitle => 'Boas-vindas ao DitMesh';

  @override
  String get privacyConsentSummary => 'O DitMesh usa a rede ponto a ponto Tox para conversas. Antes de continuar, leia a política de privacidade e os termos de uso para saber como seus dados e permissões são tratados.';

  @override
  String get privacyConsentAccept => 'Concordar e continuar';

  @override
  String get privacyConsentDecline => 'Recusar e sair';

  @override
  String get privacyConsentSaving => 'Salvando…';

  @override
  String get privacyConsentSaveFailed => 'Não foi possível salvar sua escolha. Tente novamente.';

  @override
  String get listenMicPurposeTitle => 'Acesso ao microfone';

  @override
  String get listenMicPurposeBody => 'O DitMesh só usa o microfone para decodificar código Morse na tela “Escutar”. O áudio é processado no seu dispositivo e não é enviado.';

  @override
  String get listenMicPurposeContinue => 'Continuar';

  @override
  String get personalInfoListText => 'O DitMesh guarda a identidade Tox, contatos, grupos, mensagens, rascunhos, favoritos, dados de aprendizagem e preferências no armazenamento do app. O desenvolvedor não recebe esses dados. Se você enviar uma localização, os destinatários escolhidos a recebem e a mantêm no histórico. A busca opcional de pessoas próximas compartilha uma localização aproximada enquanto está ativa.';

  @override
  String get thirdPartyShareText => 'Mensagens e perfis vão pelo Tox diretamente aos destinatários. Os pares podem ver seu endereço IP, e os nós públicos de inicialização podem ver conexões. A lista automática de nós usa nodes.tox.chat. Se você abrir uma localização em um mapa ou escolher um serviço de arquivos na nuvem, esse serviço trata as informações que você decidir compartilhar.\n\nNo Android, o Google ML Kit lê códigos QR no dispositivo. O Google recebe métricas de diagnóstico e uso, como a versão do app, informações do dispositivo e o desempenho do leitor. As imagens da câmera e o conteúdo decodificado dos códigos QR são processados no dispositivo e não são enviados ao Google.';

  @override
  String get permissionListText => 'Microfone: decodificar áudio Morse no dispositivo.\nCâmera: ler códigos QR de IDs Tox.\nLocalização: preencher o localizador, enviar uma localização ou usar a busca opcional de pessoas próximas, somente em primeiro plano.\nNotificações: alertas locais de mensagens.\nRede local em dispositivos Apple: conectar a nós locais.\nSeleção e compartilhamento de arquivos: importar ou exportar os arquivos escolhidos.';

  @override
  String get technicalSupportText => 'Problemas de conexão\nVerifique a rede e os nós de inicialização nas configurações de rede. Os dois pares precisam de uma conexão Tox acessível para que a mensagem seja entregue.\n\nMicrofone\nSe a escuta não iniciar, verifique nas configurações do sistema se o DitMesh tem acesso ao microfone e se o microfone está disponível. Aproxime a fonte sonora se a decodificação estiver instável.\n\nRelatar um problema\nAnote o dispositivo, o sistema operacional, a versão do app e os passos para reproduzir o problema. Não publique mensagens privadas, arquivos de identidade, frases secretas ou cópias de segurança.';

  @override
  String get legalDocumentUnavailable => 'Não foi possível carregar este documento.';

  @override
  String get firstChatNextTitle => 'Pronto para um contato real?';

  @override
  String get firstChatChooseFriend => 'Escolher um amigo';

  @override
  String get firstChatExchangeTitle => '4. Enviar CQ, ouvir e responder';

  @override
  String get firstChatExchangeBody => 'Transmita CQ a um amigo. Peça que ouça e manipule uma resposta. Ouça a resposta e compare o ritmo original com sua velocidade no reprodutor da mensagem.';

  @override
  String get firstChatReceiptBody => 'Na fila significa salvo neste dispositivo; enviado, aceito pelo transporte; entregue exige confirmação do destinatário. Em grupos confirma ao menos um membro, não que todos tenham ouvido.';

  @override
  String pendingReviewDismissAllBody(int count) {
    return 'Descartar $count mensagens restauradas? Isso exclui definitivamente as cópias locais aguardando revisão.';
  }

  @override
  String get pendingReviewDismissed => 'Mensagem restaurada descartada.';

  @override
  String get pendingReviewUndo => 'Desfazer';

  @override
  String get pendingReviewSaveError => 'Não foi possível salvar a alteração. A lista foi mantida.';

  @override
  String get restoreXCurrentIdentity => 'Identidade atual neste dispositivo';

  @override
  String get restoreXLockedIdentity => 'Bloqueada. Nome e impressão digital indisponíveis.';

  @override
  String get restoreXNoCurrentIdentity => 'Não há identidade neste dispositivo.';

  @override
  String get restoreXBackupIdentity => 'Identidade neste backup';

  @override
  String get restoreXPassphraseHelp => 'Digite a frase secreta definida ao criar este backup.';

  @override
  String get restoreXPendingReviewTitle => 'Mensagens restauradas para revisão';

  @override
  String get groupInviteAcceptanceFailed => 'Não foi possível aceitar o convite';

  @override
  String get groupInviteRetryAccept => 'Tentar aceitar novamente';

  @override
  String get chatDraftOfflineQueue => 'Ao enviar, a mensagem fica neste dispositivo até o contato estar online.';

  @override
  String get chatDraftQueued => 'Adicionado à fila neste dispositivo.';

  @override
  String get chatKeyTouchHint => 'Mantenha a tecla pressionada na tela';

  @override
  String get chatPaddleTouchHint => 'Mantenha um dos manipuladores pressionado na tela';

  @override
  String get keysSpace => 'Espaço';

  @override
  String get keysLeftControl => 'Ctrl esquerdo';

  @override
  String get keysRightControl => 'Ctrl direito';

  @override
  String get keysBindingUnchanged => 'O vínculo anterior foi mantido.';

  @override
  String get backupXGoToPassphrase => 'Definir a frase secreta do backup';

  @override
  String get restoreXFirstConfirmTitle => 'Restaurar esta cópia de segurança?';

  @override
  String get restoreXFirstConfirmBody => 'A identidade e os dados do backup serão restaurados. Feche o DitMesh com esta identidade no aparelho antigo antes de confirmar. Este aparelho tentará se conectar após restaurar.';

  @override
  String get restoreXFirstConfirm => 'Confirmar restauração';

  @override
  String get deliveryMessageTime => 'Horário da mensagem';

  @override
  String chatPracticeFromConversation(String name) {
    return 'Da conversa: $name';
  }

  @override
  String get chatRefreshMembers => 'Atualizar membros';

  @override
  String get pendingSendingUncancellable => 'Este envio já não pode ser cancelado.';

  @override
  String get diagWaitForPeer => 'Aguarde o contato voltar a ficar online ou consulte as mensagens na fila.';

  @override
  String get diagReconnectOwnNote => 'Só este aparelho será reconectado. Isso não coloca o contato online.';

  @override
  String get chatScanQrPermissionHelp => 'A câmera não foi autorizada. Permita o acesso do DitMesh nos ajustes do sistema ou cole o ID Tox completo.';

  @override
  String get groupInviteReconnectHint => 'Este aparelho perdeu a conexão com o Tox. Aguarde a reconexão e tente aceitar o convite novamente.';

  @override
  String restoreXReviewAction(int count) {
    return 'Revisar $count mensagens';
  }

  @override
  String get locationEnableHere => 'Ative Localização nesta página para usar a posição atual.';

  @override
  String chatSearchConversationScope(String name) {
    return 'Buscar na conversa com $name';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return 'Backup salvo: $name';
  }

  @override
  String get accountBackupCopyLocation => 'Copiar local do backup';

  @override
  String get accountNotificationsPermitted => 'Notificações permitidas pelo sistema';

  @override
  String workbenchDeleteClipTitle(String name) {
    return 'Excluir “$name”?';
  }

  @override
  String get workbenchDeleteClipAndFile => 'O intervalo, a nota e a gravação local do DitMesh serão excluídos. O arquivo original importado será mantido.';

  @override
  String get workbenchDeleteClipOnly => 'O intervalo e a nota serão excluídos. Os arquivos de gravação serão mantidos.';

  @override
  String get workbenchRemovedClipAndFile => 'Trecho e gravação local excluídos.';

  @override
  String get workbenchRemovedClip => 'Trecho excluído. Nenhum arquivo de áudio foi excluído.';

  @override
  String get workbenchRemovedClipFileError => 'O trecho foi excluído, mas o DitMesh não pôde excluir a gravação local.';

  @override
  String get chatRejectRequestTitle => 'Recusar esta solicitação de amizade?';

  @override
  String get chatRejectRequestBody => 'Este pedido e os futuros pedidos desta pessoa serão ocultados. Permita novamente em Contatos → Solicitações recusadas.';

  @override
  String get chatRequestRejected => 'Pedido recusado. Gerencie pedidos futuros em Contatos → Solicitações recusadas.';

  @override
  String get chatRejectedRequests => 'Solicitações recusadas';

  @override
  String get chatRejectedRequestsHelp => 'Pedidos destas chaves públicas ficam ocultos neste aparelho. Permitir novos pedidos não remove bloqueios.';

  @override
  String get chatRejectedRequestsEmpty => 'Não há remetentes recusados aqui.';

  @override
  String get chatAllowFutureRequests => 'Permitir novos pedidos';

  @override
  String get chatFutureRequestsAllowed => 'Filtro removido. Um bloqueio separado continua valendo.';

  @override
  String get moderationBlockRequestTitle => 'Bloquear quem enviou esta solicitação?';

  @override
  String get moderationBlockRequestBody => 'O pedido atual será recusado. Mensagens diretas, pedidos e convites de grupo desta pessoa serão bloqueados neste aparelho. Ela não será notificada.';

  @override
  String get accountBackupShareClosed => 'O compartilhamento do sistema foi fechado. Você pode compartilhar o backup novamente.';

  @override
  String get nearbyHideSession => 'Ocultar esta sessão';

  @override
  String get nearbySessionHidden => 'Esta sessão foi ocultada. Uma nova sessão desta pessoa poderá aparecer.';

  @override
  String get pendingReviewOpenConversation => 'Abrir conversa original';

  @override
  String get pendingReviewMissingContact => 'A conversa não está disponível. Restaure ou adicione o contato antes de reenviar.';

  @override
  String get pendingReviewMissingGroup => 'O grupo não está disponível. Entre nele novamente antes de reenviar.';

  @override
  String get pendingReviewIgnoreCopy => 'Ignorar esta cópia';

  @override
  String pendingReviewDismissedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cópias restauradas foram ignoradas.',
      one: 'Uma cópia restaurada foi ignorada.',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCompleteTitle => 'Encerrar esta prática?';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return 'Os resultados de $done de $total rodadas ficam neste aparelho. As rodadas pendentes continuam incompletas. Rodadas e resultados ficam somente para leitura.';
  }

  @override
  String get groupPracticeEnded => 'Prática encerrada. Rodadas e pontuações salvas são somente para leitura.';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return 'A gravação dura $actual. Os trechos precisam de pelo menos $minimum. Escolha um WAV mais longo para restaurar os intervalos originais.';
  }

  @override
  String get deliveryFailedNext => 'Abra a caixa de saída para tentar enviar esta mensagem novamente.';

  @override
  String get chatMemberLocations => 'Localizações dos membros';

  @override
  String chatLocationShareGroup(String name) {
    return 'Enviar a sua localização atual a $name? Os membros do grupo podem guardá-la ou reencaminhá-la.';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return 'Precisão estimada: $meters m';
  }

  @override
  String get chatLocationMapsConfirm => 'As coordenadas selecionadas podem ser enviadas para um serviço de mapas externo.';

  @override
  String get chatLiveLocationTitle => 'Localização em tempo real';

  @override
  String get chatLiveLocationShare => 'Partilhar localização em tempo real';

  @override
  String get chatLiveLocationDetails => 'Só as pessoas selecionadas recebem atualizações. A partilha termina quando sai da aplicação ou oculta a janela.';

  @override
  String get chatLiveLocationApproximate => 'Localização aproximada (grelha de cerca de 1 km)';

  @override
  String get chatLiveLocationPrecise => 'Permitir localização precisa nesta partilha';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · $count selecionados · $remaining';
  }

  @override
  String get chatLiveLocationStart => 'Começar a partilhar';

  @override
  String get chatLiveLocationStop => 'Parar de partilhar';

  @override
  String get chatLiveLocationUnsupported => 'A partilha em tempo real não está disponível nesta conversa. Pode enviar uma localização pontual.';

  @override
  String get chatLiveLocationNoPeers => 'Nenhum destinatário elegível está online.';

  @override
  String get chatLiveLocationWaiting => 'A aguardar que esta pessoa partilhe a localização em tempo real.';

  @override
  String chatLiveLocationReceived(String time) {
    return 'Localização em tempo real · recebida às $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => 'Selecione até 32 membros atuais do grupo.';

  @override
  String get chatLiveLocationEnded => 'A partilha de localização em tempo real terminou.';

  @override
  String get chatLiveLocationShareOther => 'Pare a partilha atual antes de iniciar outra.';

  @override
  String get chatLiveLocationUpdateUnavailable => 'Atualização de localização indisponível';

  @override
  String get chatLiveLocationGroupAudience => 'Os membros do grupo podem mudar. Só as pessoas que confirmar recebem esta localização em tempo real.';

  @override
  String get chatLiveLocationView => 'Ver localização em tempo real';

  @override
  String get chatLiveLocationUpdateSent => 'Atualização de localização enviada.';

  @override
  String get chatLiveLocationWaitingForViewer => 'A aguardar que um destinatário abra a página de localização.';

  @override
  String get chatLocationMapsAppleProviders => 'Primeiro serão abertos os Mapas da Apple. Em alternativa, será usado o OpenStreetMap.';

  @override
  String get chatLocationMapsSystemProviders => 'Primeiro será aberta a aplicação de mapas predefinida. Em alternativa, será usado o OpenStreetMap.';

  @override
  String get chatLocationMapsWebProvider => 'O OpenStreetMap será aberto no navegador.';

  @override
  String get chatMemberLocationsOnMap => 'Localização dos membros no mapa';

  @override
  String get chatMemberMapView => 'Mapa';

  @override
  String get chatMemberListView => 'Lista';

  @override
  String get chatMemberMapFit => 'Mostrar todas as localizações';

  @override
  String get chatMemberMapAccessibility => 'Mapa das localizações partilhadas pelos membros do grupo';

  @override
  String get chatMemberMapEmpty => 'Nenhum membro atual do grupo partilhou uma localização.';

  @override
  String get chatMemberMapZoomIn => 'Ampliar';

  @override
  String get chatMemberMapZoomOut => 'Reduzir';

  @override
  String get nearbyNotSharing => 'A localização aproximada não está a ser partilhada';

  @override
  String get nearbySharingNow => 'A partilhar a localização aproximada';

  @override
  String nearbySharingUntil(String time) {
    return 'A partilhar a localização aproximada até, no máximo, às $time';
  }

  @override
  String get chatLocationSnapshotType => 'Localização pontual, sem atualizações em direto';

  @override
  String get chatMemberMapSnapshotLegend => 'Os marcadores pontuais mostram a última localização partilhada.';

  @override
  String get chatMemberMapChoosePin => 'Toque num marcador para ver quando a localização foi partilhada.';
}
