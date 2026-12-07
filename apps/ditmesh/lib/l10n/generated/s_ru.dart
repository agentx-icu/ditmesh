// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class SRu extends S {
  SRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => 'Чаты';

  @override
  String get navGroups => 'Группы';

  @override
  String get navMe => 'Профиль';

  @override
  String get navReference => 'Справочник';

  @override
  String get navChatDescription => 'Личные беседы азбукой Морзе без сервера через Tox P2P.';

  @override
  String get navGroupsDescription => 'Групповые сети: несколько операторов передают в одном общем канале.';

  @override
  String get navReferenceDescription => 'Алфавит, служебные сигналы, Q-коды, сокращения и двусторонний переводчик.';

  @override
  String get navMeDescription => 'Ваш позывной, идентификатор Tox, прогресс и настройки.';

  @override
  String get shellOfflineBanner => 'Нет подключения к сети Tox. Сообщения будут отправлены после восстановления подключения.';

  @override
  String get actionOk => 'ОК';

  @override
  String get actionCancel => 'Отмена';

  @override
  String get actionSave => 'Сохранить';

  @override
  String get actionDelete => 'Удалить';

  @override
  String get actionCopy => 'Копировать';

  @override
  String get actionShare => 'Поделиться';

  @override
  String get actionRetry => 'Повторить';

  @override
  String get actionClose => 'Закрыть';

  @override
  String get actionSearch => 'Поиск';

  @override
  String get actionSettings => 'Настройки';

  @override
  String get connectionConnecting => 'Подключение…';

  @override
  String get connectionOnline => 'В сети';

  @override
  String get connectionOffline => 'Не в сети';

  @override
  String get messageStatusPending => 'В очереди на этом устройстве';

  @override
  String get messageStatusPendingDetail => 'Сообщение сохранено локально. Оно будет отправлено, когда обе программы работают и могут подключиться.';

  @override
  String get messageStatusSending => 'Отправка';

  @override
  String get messageStatusSent => 'Отправлено';

  @override
  String get messageStatusUnconfirmed => 'Отправка не подтверждена. Уточните у получателя перед повторной отправкой.';

  @override
  String get messageStatusFailed => 'Не удалось отправить';

  @override
  String get errorWrongPassword => 'Неверный пароль. Попробуйте ещё раз.';

  @override
  String get errorPeerOffline => 'Контакт не в сети. Сообщение останется в локальной очереди, пока контакт недоступен.';

  @override
  String get errorInvalidToxId => 'Недопустимый Tox ID (должно быть 76 шестнадцатеричных символов).';

  @override
  String get errorAlreadyFriend => 'Этот Tox ID уже есть в вашем списке друзей.';

  @override
  String get errorOwnId => 'Это ваш собственный Tox ID.';

  @override
  String get errorGroupNotFound => 'Группа не найдена.';

  @override
  String get errorMessageTooLong => 'Текст превышает предел длины одного сообщения Tox.';

  @override
  String get errorChatHistoryUnavailable => 'Не удалось сохранить историю чата. Проверьте хранилище устройства.';

  @override
  String get errorChatSendHistoryUnconfirmed => 'Сообщение могло быть отправлено, но историю сохранить не удалось. Проверьте перед повторной отправкой.';

  @override
  String get errorUnknown => 'Произошла ошибка';

  @override
  String get errorTeardownUnconfirmed => 'Предыдущий сеанс Tox ещё не полностью остановлен. Повторите попытку через минуту или перезапустите приложение.';

  @override
  String get errorIdentityDeletionPending => 'Профиль удалён. Очистка локальных файлов ещё не завершена. Проверьте хранилище и повторите попытку.';

  @override
  String get errorIdentityRecoveryPending => 'Предыдущая личность всё ещё ожидает восстановления. Перезапустите приложение, чтобы повторить попытку, или удалите данные личности, чтобы начать заново.';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSystemDefault => 'Как в системе';

  @override
  String get languageSaveFailed => 'Не удалось сохранить язык. Попробуйте ещё раз.';

  @override
  String learnLessonOf(int lesson, int total) {
    return 'Урок $lesson из $total';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return 'Верно: $correct из $total';
  }

  @override
  String learnRoundOf(int round) {
    return 'Раунд $round';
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
      other: 'Передано $count символа',
      many: 'Передано $count символов',
      few: 'Передано $count символа',
      one: 'Передан $count символ',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target пропущен';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target принят как $answered';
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
      other: '$count символа',
      many: '$count символов',
      few: '$count символа',
      one: '$count символ',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      one: '$count запись',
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
    return 'Пропущены (нет кода Морзе): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Номер по методу Коха: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return 'Примерно $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID скопирован в буфер обмена';

  @override
  String get accountShowQr => 'Показать QR-код';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => 'Отображаемое имя';

  @override
  String get accountDisplayNameHint => 'Ваш позывной или псевдоним';

  @override
  String get accountDisplayNameRequired => 'Введите отображаемое имя';

  @override
  String get accountStatusMessage => 'Статус';

  @override
  String get accountPassword => 'Пароль';

  @override
  String get accountPasswordOptional => 'Пароль (необязательно)';

  @override
  String get accountConfirmPassword => 'Подтвердите пароль';

  @override
  String get accountPasswordsDoNotMatch => 'Пароли не совпадают';

  @override
  String get accountShowPassword => 'Показать пароль';

  @override
  String get accountHidePassword => 'Скрыть пароль';

  @override
  String get accountStrengthWeak => 'Слабый: используйте не менее 8 символов';

  @override
  String get accountStrengthFair => 'Средний: лучше использовать от 12 символов разных типов';

  @override
  String get accountStrengthStrong => 'Надёжный';

  @override
  String get accountStartupInspecting => 'Проверка ваших ключей…';

  @override
  String get accountStartupOpening => 'Загрузка ваших ключей…';

  @override
  String get accountStartupFailedTitle => 'Не удалось запустить';

  @override
  String get accountStartupFailedBody => 'DitMesh не удалось прочитать ваши ключи. Ничего не изменено; можно попробовать ещё раз.';

  @override
  String get accountConnectionTapToReconnect => 'Нажмите для повторного подключения';

  @override
  String get accountWelcomeTitle => 'Ваши ключи хранятся на этом устройстве';

  @override
  String get accountWelcomeIntro => 'DitMesh использует одноранговую сеть Tox. Регистрация не требуется. Личность — пара ключей, хранящихся на этом устройстве.';

  @override
  String get accountWelcomePointNoServer => 'Не нужны центральный сервер сообщений, телефон и электронная почта. Операторы напрямую обмениваются азбукой Морзе.';

  @override
  String get accountWelcomePointTraining => 'Общайтесь лично или в группах азбукой Морзе с помощью обычного ключа или ямбического манипулятора.';

  @override
  String get accountWelcomePointBackup => 'Никто не сможет восстановить ваши ключи за вас. Создайте резервную копию сразу после создания учётной записи, иначе вы потеряете её вместе с устройством.';

  @override
  String get accountCreateIdentity => 'Создать учётную запись';

  @override
  String get accountRestoreFromBackup => 'Восстановить из резервной копии';

  @override
  String get accountCreateTitle => 'Создайте учётную запись';

  @override
  String get accountCreateBody => 'Выберите имя, которое будут видеть другие. Пароль шифрует файл ключей на этом устройстве; оставьте поле пустым, если хотите открывать приложение без пароля.';

  @override
  String get accountCreateButton => 'Создать';

  @override
  String get accountCreating => 'Создание…';

  @override
  String get accountBackupTitle => 'Создайте резервную копию сейчас';

  @override
  String get accountBackupBody => 'Если данные устройства потеряны и нет пригодной резервной копии, профиль не восстановить. Храните файл резервной копии и пароль к нему.';

  @override
  String get accountBackupWhatIsInside => 'Резервная копия содержит ключ личности, зашифрованный вашим паролем, и прогресс обучения. Храните её в безопасном месте вне этого устройства.';

  @override
  String get accountBackupWhatIsInsidePlain => 'Резервная копия содержит ключ личности без шифрования и прогресс обучения. Любой, кто получит этот файл, сможет пользоваться вашей личностью: чтобы ключ был зашифрован, сначала задайте пароль, и храните файл в безопасном месте.';

  @override
  String get accountPasswordScope => 'Пароль шифрует ключ вашей личности. История сообщений остаётся на диске незашифрованной; её может защитить шифрование устройства.';

  @override
  String get accountSectionNotifications => 'Уведомления';

  @override
  String get accountNotificationsSystemManaged => 'Разрешения на уведомления управляются устройством.';

  @override
  String get accountNotificationsEnable => 'Показывать уведомления';

  @override
  String get accountNotificationsEnableSubtitle => 'Новые сообщения, запросы в друзья и приглашения в группы';

  @override
  String get accountNotificationsContent => 'Показывать содержимое сообщений';

  @override
  String get accountNotificationsContentSubtitle => 'При отключении в уведомлениях о сообщениях скрываются имя чата, отправитель, текст и код Морзе. Предпросмотр на экране блокировки настраивается в системе.';

  @override
  String get accountNotificationsAllow => 'Разрешить уведомления';

  @override
  String get accountNotificationsAllowSubtitle => 'Запросить разрешение у системы';

  @override
  String get accountNotificationsBlocked => 'Заблокированы в настройках системы';

  @override
  String get accountNotificationsBlockedSubtitle => 'В Android откройте Настройки → Приложения → DitMesh → Уведомления и включите уведомления о сообщениях.';

  @override
  String get accountNotificationsDenied => 'Уведомления DitMesh выключены в системных настройках.';

  @override
  String get accountBackupSaveFile => 'Сохранить резервную копию';

  @override
  String get accountBackupShareFile => 'Поделиться резервной копией';

  @override
  String get accountBackupSaved => 'Копия сохранена. Найдите файл .mcqbackup в выбранной папке.';

  @override
  String get accountBackupNotSaved => 'Это сохранение отменено. Можно повторить экспорт.';

  @override
  String get accountBackupShareReturned => 'Открыто системное меню отправки. Найдите файл .mcqbackup в выбранной папке или в приложении-получателе.';

  @override
  String get accountBackupFailed => 'Не удалось записать резервную копию';

  @override
  String get accountBackupAcknowledge => 'Я понимаю, что при потере данных устройства без резервной копии восстановить мою учётную запись не удастся.';

  @override
  String get accountBackupContinue => 'Перейти в DitMesh';

  @override
  String get accountBackupShowQrHint => 'Друзья добавляют вас по Tox ID. Поделитесь им в виде текста или QR-кода.';

  @override
  String get accountRestoreTitle => 'Восстановить из резервной копии';

  @override
  String get accountRestoreBody => 'Выберите резервную копию, экспортированную из DitMesh. Если ключи защищены паролем, здесь нужно будет его ввести.';

  @override
  String get accountRestoreChooseFile => 'Выбрать резервную копию';

  @override
  String get accountRestoreNoFile => 'Сначала выберите резервную копию';

  @override
  String get accountRestoreButton => 'Восстановить';

  @override
  String get accountRestoring => 'Восстановление…';

  @override
  String get accountRestoreInvalidFile => 'Этот файл не является резервной копией DitMesh.';

  @override
  String get accountRestoreReplacesWarning => 'Восстановление заменит текущую учётную запись на этом устройстве.';

  @override
  String get accountUnlockTitle => 'Разблокируйте учётную запись';

  @override
  String get accountUnlockBody => 'Файл ваших ключей зашифрован. Введите пароль, чтобы продолжить.';

  @override
  String get accountUnlockButton => 'Разблокировать';

  @override
  String get accountUnlocking => 'Разблокировка…';

  @override
  String get accountUnlockRestoreInstead => 'Восстановить из резервной копии';

  @override
  String get accountMeNoIdentity => 'Учётная запись не загружена';

  @override
  String get accountSectionAccount => 'Учётная запись';

  @override
  String get accountSectionTraining => 'Обучение';

  @override
  String get accountSectionAbout => 'О приложении';

  @override
  String get meNoteBackgroundTitle => 'Приём на телефоне';

  @override
  String get meNoteBackgroundBody => 'DitMesh работает напрямую между устройствами, без push-сервера, поэтому держите приложение открытым, чтобы получать сообщения. В фоне телефон быстро приостанавливает DitMesh: отправленные вам в это время сообщения у собеседника могут уже значиться отправленными и придут, когда вы снова откроете DitMesh.';

  @override
  String get meNoteScreenReaderTitle => 'Чтение с экрана и передача';

  @override
  String get meNoteScreenReaderBody => 'С программой чтения с экрана нельзя передавать вертикальным ключом, удерживая его нужное время. В чате используйте вместо этого действия ТОЧКА и ТИРЕ ключа, активируйте манипулятор по одному разу на элемент или передавайте с физической клавиатуры.';

  @override
  String get accountSectionDanger => 'Опасные действия';

  @override
  String get accountEditProfile => 'Редактировать профиль';

  @override
  String get accountEditProfileBody => 'Виден вашим контактам в сети Tox.';

  @override
  String get accountSetPassword => 'Установить пароль';

  @override
  String get accountChangePassword => 'Изменить пароль';

  @override
  String get accountRemovePassword => 'Удалить пароль';

  @override
  String get accountCurrentPassword => 'Текущий пароль';

  @override
  String get accountNewPassword => 'Новый пароль';

  @override
  String get accountPasswordUpdated => 'Пароль обновлён';

  @override
  String get accountPasswordRemoved => 'Пароль удалён';

  @override
  String get accountProfileUpdated => 'Профиль обновлён';

  @override
  String get accountExportBackup => 'Экспортировать резервную копию';

  @override
  String get accountExportBackupSubtitle => 'Сохраните ключи и прогресс обучения в файл';

  @override
  String get accountTrainingDefaults => 'Параметры воспроизведения и обучения';

  @override
  String get accountTrainingDefaultsSubtitle => 'Скорость, тон и интервалы Фарнсворта';

  @override
  String get accountAboutLicence => 'Лицензия';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => 'Исходный код';

  @override
  String get accountAboutSourceCopied => 'Ссылка на исходный код скопирована';

  @override
  String get accountAboutBackend => 'Внутренний модуль';

  @override
  String get screenshotDemoBackend => 'Демонстрационный сеанс с имитацией состояния сети';

  @override
  String get accountDeleteIdentity => 'Удалить учётную запись';

  @override
  String get accountDeleteIdentitySubtitle => 'Удалить ключи, историю и прогресс с этого устройства';

  @override
  String get accountDeleteDialogTitle => 'Удалить эту учётную запись?';

  @override
  String get accountDeleteDialogBody => 'С этого устройства будут удалены ваши ключи, история чатов и прогресс обучения. Без резервной копии восстановление невозможно. Введите DELETE для подтверждения.';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => 'Введите DELETE';

  @override
  String get accountDeleteButton => 'Удалить';

  @override
  String get accountRecoveryPendingDiscard => 'Отбросить ожидающую личность и начать заново';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return 'Выбрана резервная копия ($bytes байт)';
  }

  @override
  String get chatSearchConversations => 'Поиск бесед';

  @override
  String get chatNoConversations => 'Пока нет бесед';

  @override
  String get chatNoSearchResults => 'Подходящих бесед нет';

  @override
  String get chatPin => 'Закрепить';

  @override
  String get chatUnpin => 'Открепить';

  @override
  String get chatMarkRead => 'Отметить прочитанным';

  @override
  String get chatDelete => 'Удалить';

  @override
  String get chatDeleteConversationTitle => 'Удалить беседу?';

  @override
  String get chatDeleteConversationBody => 'Локальная история этой беседы будет удалена. Tox не хранит копий.';

  @override
  String get chatDraftPrefix => 'Черновик: ';

  @override
  String get chatSelectConversation => 'Выберите беседу';

  @override
  String get chatContacts => 'Контакты';

  @override
  String get chatNoMessages => 'Сообщений пока нет: передайте CQ, чтобы начать.';

  @override
  String get chatTrainingMode => 'Режим обучения';

  @override
  String get chatTrainingModeOn => 'Режим обучения включён: текст скрыт';

  @override
  String get chatTrainingModeOff => 'Режим обучения выключен';

  @override
  String get chatAutoPlay => 'Автоматически воспроизводить принятую морзянку';

  @override
  String get chatAutoPlayOn => 'Автовоспроизведение включено: новые сообщения звучат по мере поступления';

  @override
  String get chatAutoPlayOff => 'Автовоспроизведение выключено';

  @override
  String get chatReveal => 'Показать';

  @override
  String get chatHiddenText => 'Сначала прослушайте, затем откройте текст';

  @override
  String get chatPlay => 'Прослушать Морзе';

  @override
  String get chatStop => 'Остановить';

  @override
  String get chatPlaybackSettings => 'Настройки воспроизведения';

  @override
  String get chatCharacterSpeed => 'Скорость символов';

  @override
  String get chatFarnsworthSpeed => 'Скорость Фарнсворта';

  @override
  String get chatTone => 'Тон';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => 'Участники';

  @override
  String get chatLeaveGroup => 'Покинуть группу';

  @override
  String get chatLeaveGroupTitle => 'Покинуть эту группу?';

  @override
  String get chatLeaveGroupBody => 'Вы перестанете получать сообщения. Позже можно будет вернуться по ID чата.';

  @override
  String get chatLeave => 'Выйти';

  @override
  String get chatConferenceNote => 'Устаревшая конференция: здесь недоступны метаданные передачи Морзе (v2). Текстовые сообщения работают.';

  @override
  String get chatClearHistory => 'Очистить историю';

  @override
  String get chatModeStraightKey => 'Вертикальный ключ';

  @override
  String get chatModePaddles => 'Двухрычажный манипулятор';

  @override
  String get chatKeyMessage => 'Передайте сообщение ключом';

  @override
  String get chatSend => 'Отправить';

  @override
  String get chatTooLong => 'Превышен предел длины сообщения Tox';

  @override
  String get chatKeyHint => 'Нажимайте на область ключа или клавишу пробела';

  @override
  String get chatPaddleHint => 'Нажимайте на рычаги или удерживайте Ctrl (левый — точка, правый — тире)';

  @override
  String get chatDeleteLast => 'Удалить последний символ';

  @override
  String get chatNoFriends => 'Друзей пока нет. Добавьте друга по его Tox ID.';

  @override
  String get chatNoRequests => 'Нет ожидающих запросов';

  @override
  String get chatAddFriend => 'Добавить друга';

  @override
  String get chatMyToxId => 'Мой Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID (76 шестнадцатеричных символов)';

  @override
  String get chatRequestPublicKey => 'Открытый ключ отправителя (64 шестнадцатеричных знака)';

  @override
  String get chatToxIdInvalid => 'Tox ID должен содержать ровно 76 шестнадцатеричных символов';

  @override
  String get chatToxIdOwn => 'Это ваш собственный Tox ID';

  @override
  String get chatToxIdAlreadyFriend => 'Уже в списке друзей';

  @override
  String get chatRequestMessage => 'Сообщение';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => 'Отправить запрос';

  @override
  String get chatRequestSent => 'Запрос дружбы отправлен';

  @override
  String get chatScanQr => 'Сканировать QR';

  @override
  String get chatScanQrDesktopHint => 'На этой платформе сканирование камерой недоступно. Вставьте Tox ID.';

  @override
  String get chatScanQrManualHint => 'Камера недоступна. Вставьте полный Tox ID или повторите сканирование.';

  @override
  String get chatScanQrTitle => 'Сканировать Tox ID';

  @override
  String get chatScanQrNotToxId => 'Этот QR-код не содержит Tox ID';

  @override
  String get chatAccept => 'Принять';

  @override
  String get chatReject => 'Отклонить';

  @override
  String get chatCopied => 'Скопировано в буфер обмена';

  @override
  String get chatNoIdentity => 'Учётная запись не загружена';

  @override
  String get chatRemoveFriend => 'Удалить друга';

  @override
  String get chatRemoveFriendTitle => 'Удалить этого друга?';

  @override
  String get chatRemoveFriendBody => 'Этот контакт больше не сможет отправлять вам сообщения.';

  @override
  String get chatRemove => 'Удалить';

  @override
  String get chatNoGroups => 'Групп пока нет. Создайте группу или присоединитесь по ID чата.';

  @override
  String get chatCreateGroup => 'Создать группу';

  @override
  String get chatJoinGroup => 'Вступить в группу';

  @override
  String get chatGroupName => 'Название группы';

  @override
  String get chatGroupNameRequired => 'Введите название группы';

  @override
  String get chatAdvanced => 'Дополнительно';

  @override
  String get chatLegacyConference => 'Устаревшая конференция (для старых клиентов)';

  @override
  String get chatLegacyConferenceHint => 'Не рекомендуется: нет постоянного ID чата и метаданных Морзе.';

  @override
  String get chatCreate => 'Создать';

  @override
  String get chatChatIdLabel => 'ID чата (64 шестнадцатеричных символа)';

  @override
  String get chatChatIdInvalid => 'ID чата должен содержать ровно 64 шестнадцатеричных символа';

  @override
  String get chatPassword => 'Пароль (необязательно)';

  @override
  String get chatJoin => 'Вступить';

  @override
  String get chatJoinRequested => 'Подключение: группа появится после обнаружения участника.';

  @override
  String get chatConferenceBadge => 'Конференция';

  @override
  String get chatCopyChatId => 'Копировать ID чата';

  @override
  String get learnContinueLesson => 'Продолжить урок';

  @override
  String get learnSettings => 'Настройки обучения';

  @override
  String get learnIdentityRequired => 'Создайте или разблокируйте учётную запись, чтобы начать обучение. Прогресс сохраняется вместе с ключами и входит в резервную копию.';

  @override
  String get learnProgressSaveFailed => 'Не удалось сохранить прогресс. Результат учитывается, пока DitMesh открыт.';

  @override
  String get toolsTitle => 'Радиоинструменты';

  @override
  String get toolsGridTitle => 'Локатор';

  @override
  String get toolsGridHint => 'Локатор по координатам, расстояние и направление антенны';

  @override
  String get toolsBandsTitle => 'Диапазоны и антенны';

  @override
  String get toolsBandsHint => 'Диапазон частоты, длина волны и длина диполя';

  @override
  String get toolsSpeedTitle => 'Скорость CW';

  @override
  String get toolsSpeedHint => 'Из WPM в длительность точки, паузы и символы в минуту';

  @override
  String get toolsRstTitle => 'Рапорт RST';

  @override
  String get toolsRstHint => 'Составьте рапорт о сигнале и узнайте значение каждой цифры';

  @override
  String get toolsClockTitle => 'Часы UTC';

  @override
  String get toolsClockHint => 'Время UTC для журнала рядом с местным временем';

  @override
  String get toolsGridFromCoordinates => 'По координатам';

  @override
  String get toolsGridLatitude => 'Широта';

  @override
  String get toolsGridLongitude => 'Долгота';

  @override
  String get toolsGridCoordinatesHelp => 'Градусы в десятичном виде; юг и запад — отрицательные значения';

  @override
  String get toolsGridInvalidCoordinates => 'Широта от -90 до 90, долгота от -180 до 180';

  @override
  String get toolsGridLocator => 'Локатор';

  @override
  String get toolsGridDistanceSection => 'Расстояние и азимут';

  @override
  String get toolsGridMine => 'Мой локатор';

  @override
  String get toolsGridTheirs => 'Локатор собеседника';

  @override
  String get toolsGridInvalidLocator => 'Используйте 2, 4, 6 или 8 символов, например OM89ex';

  @override
  String get toolsGridCenter => 'Центр квадрата';

  @override
  String get toolsGridDistance => 'Расстояние';

  @override
  String get toolsGridShortPath => 'Азимут короткого пути';

  @override
  String get toolsGridLongPath => 'Азимут длинного пути';

  @override
  String get toolsBandsFrequency => 'Частота (MHz)';

  @override
  String get toolsBandsInvalidFrequency => 'Введите частоту больше 0';

  @override
  String toolsBandsRegionLabel(int number) {
    return 'Регион $number';
  }

  @override
  String get toolsBandsRegionHelp => '1: Европа, Африка, Ближний Восток · 2: Америка · 3: Азиатско-Тихоокеанский регион';

  @override
  String toolsBandsInBand(String band) {
    return 'В радиолюбительском диапазоне $band';
  }

  @override
  String get toolsBandsOutOfBand => 'Вне радиолюбительских диапазонов';

  @override
  String get toolsBandsWavelength => 'Длина волны';

  @override
  String get toolsBandsDipole => 'Полуволновый диполь (целиком)';

  @override
  String get toolsBandsQuarterWave => 'Вертикальная антенна ¼ волны';

  @override
  String get toolsBandsAntennaNote => 'Длины учитывают коэффициент укорочения 0,95; подрежьте до резонанса.';

  @override
  String get toolsBandsTable => 'Границы диапазонов';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'Распределение ITU. Ваша лицензия и национальный частотный план могут задавать более узкие границы.';

  @override
  String get toolsSpeedCharacter => 'Скорость символов';

  @override
  String get toolsSpeedFarnsworth => 'Интервалы Фарнсворта';

  @override
  String get toolsSpeedOverall => 'Общая скорость';

  @override
  String get toolsSpeedDit => 'Точка';

  @override
  String get toolsSpeedDah => 'Тире';

  @override
  String get toolsSpeedCharGap => 'Пауза между символами';

  @override
  String get toolsSpeedWordGap => 'Пауза между словами';

  @override
  String get toolsSpeedCpm => 'Символов в минуту';

  @override
  String get toolsSpeedParis => 'Одно слово PARIS';

  @override
  String get toolsRstReadability => 'Разборчивость (R)';

  @override
  String get toolsRstStrength => 'Сила сигнала (S)';

  @override
  String get toolsRstTone => 'Тон (T)';

  @override
  String get toolsRstReport => 'Рапорт';

  @override
  String get toolsRstCut => 'Для соревнований';

  @override
  String get toolsRstPhone => 'Голосом (без тона)';

  @override
  String get toolsRstR1 => 'Неразборчиво';

  @override
  String get toolsRstR2 => 'Едва разборчиво, отдельные слова';

  @override
  String get toolsRstR3 => 'Разборчиво с большим трудом';

  @override
  String get toolsRstR4 => 'Разборчиво почти без труда';

  @override
  String get toolsRstR5 => 'Полностью разборчиво';

  @override
  String get toolsRstS1 => 'Едва заметный';

  @override
  String get toolsRstS2 => 'Очень слабый';

  @override
  String get toolsRstS3 => 'Слабый';

  @override
  String get toolsRstS4 => 'Умеренный';

  @override
  String get toolsRstS5 => 'Довольно хороший';

  @override
  String get toolsRstS6 => 'Хороший';

  @override
  String get toolsRstS7 => 'Довольно сильный';

  @override
  String get toolsRstS8 => 'Сильный';

  @override
  String get toolsRstS9 => 'Очень сильный';

  @override
  String get toolsRstT1 => 'Очень грубый и широкий, невыпрямленный AC';

  @override
  String get toolsRstT2 => 'Очень грубый тон AC, резкий и широкий';

  @override
  String get toolsRstT3 => 'Грубый, выпрямленный, без фильтрации';

  @override
  String get toolsRstT4 => 'Грубый, с признаками фильтрации';

  @override
  String get toolsRstT5 => 'Отфильтрованный, с сильной модуляцией пульсациями';

  @override
  String get toolsRstT6 => 'Отфильтрованный, с заметной пульсацией';

  @override
  String get toolsRstT7 => 'Почти чистый, со слабой пульсацией';

  @override
  String get toolsRstT8 => 'Почти идеальный, со слабой модуляцией';

  @override
  String get toolsRstT9 => 'Чистый тон, без пульсации';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => 'Местное время';

  @override
  String get toolsClockNote => 'В журналах связей и QSL-карточках используют UTC.';

  @override
  String get toolsPowerTitle => 'Мощность и дБ';

  @override
  String get toolsPowerHint => 'Ватты в dBm, дБ в отношение, показания S-метра';

  @override
  String get toolsPowerSection => 'Уровень мощности';

  @override
  String get toolsPowerValue => 'Мощность';

  @override
  String get toolsPowerInvalid => 'Введите мощность больше 0';

  @override
  String get toolsPowerLevel => 'Уровень';

  @override
  String get toolsPowerSMeterHf => 'S-метр ниже 30 МГц';

  @override
  String get toolsPowerSMeterVhf => 'S-метр выше 30 МГц';

  @override
  String get toolsPowerSMeterNote => 'Шкала 1-го района IARU: S9 — это -73 dBm на КВ и -93 dBm на УКВ, один балл S равен 6 дБ.';

  @override
  String get toolsPowerRatioSection => 'Децибелы в отношение';

  @override
  String get toolsPowerDb => 'Усиление или потери (дБ)';

  @override
  String get toolsPowerRatio => 'Отношение мощностей';

  @override
  String get toolsPowerVoltageRatio => 'Отношение напряжений';

  @override
  String get toolsPowerSUnits => 'Баллы S';

  @override
  String get toolsPowerDbNote => 'Удвоение мощности даёт +3 дБ, десятикратное — +10 дБ. Один балл S равен 6 дБ, поэтому лишние 10 дБ у корреспондента не дотянут до двух баллов.';

  @override
  String get toolsSwrTitle => 'КСВ';

  @override
  String get toolsSwrHint => 'Коэффициент стоячей волны по показаниям мощности или по импедансу, возвратные потери';

  @override
  String get toolsSwrFromPower => 'По падающей и отражённой мощности';

  @override
  String get toolsSwrForward => 'Падающая мощность (Вт)';

  @override
  String get toolsSwrReflected => 'Отражённая мощность (Вт)';

  @override
  String get toolsSwrInvalidPower => 'Падающая мощность должна быть больше 0, а отражённая — от 0 до падающей';

  @override
  String get toolsSwrRatio => 'КСВ';

  @override
  String get toolsSwrReturnLoss => 'Возвратные потери';

  @override
  String get toolsSwrReflectedShare => 'Отражённая мощность';

  @override
  String get toolsSwrMismatchLoss => 'Потери на рассогласование';

  @override
  String get toolsSwrCoefficient => 'Коэффициент отражения';

  @override
  String get toolsSwrFromImpedance => 'По импедансу нагрузки';

  @override
  String get toolsSwrResistance => 'Сопротивление R (Ом)';

  @override
  String get toolsSwrReactance => 'Реактивное сопротивление X (Ом)';

  @override
  String get toolsSwrReference => 'Волновое сопротивление линии Z₀ (Ом)';

  @override
  String get toolsSwrInvalidImpedance => 'Сопротивление должно быть не меньше 0, а волновое сопротивление линии — больше 0';

  @override
  String get toolsSwrNote => 'Ниже 1,5:1 — отлично, 2:1 годится для большинства аппаратов; многие трансиверы снижают мощность при КСВ выше 3:1.';

  @override
  String get toolsSunTitle => 'Восход и серая линия';

  @override
  String get toolsSunHint => 'Восход, солнечный полдень и закат в UTC для вашего локатора и локатора корреспондента';

  @override
  String get toolsSunDate => 'Сегодня (UTC)';

  @override
  String get toolsSunSunrise => 'Восход';

  @override
  String get toolsSunNoon => 'Солнечный полдень';

  @override
  String get toolsSunSunset => 'Закат';

  @override
  String get toolsSunDayLength => 'Долгота дня';

  @override
  String get toolsSunPolarDay => 'Сегодня солнце не заходит';

  @override
  String get toolsSunPolarNight => 'Сегодня солнце не восходит';

  @override
  String get toolsSunNote => 'Серая линия: примерно полчаса около восхода и заката нижние диапазоны открываются вдоль границы дня и ночи. Сравните оба конца трассы.';

  @override
  String get toolsBeaconsTitle => 'Маяки NCDXF';

  @override
  String get toolsBeaconsHint => 'Какой маяк IARU сейчас в эфире на 20–10 м и где он находится';

  @override
  String get toolsBeaconsOnAir => 'Сейчас в эфире';

  @override
  String get toolsBeaconsSlotRemaining => 'До конца слота';

  @override
  String get toolsBeaconsLocatorHelp => 'Введите свой локатор, чтобы увидеть азимут и расстояние до каждого маяка.';

  @override
  String get toolsBeaconsSchedule => 'Все маяки';

  @override
  String get toolsBeaconsOnAirNow => 'В эфире';

  @override
  String toolsBeaconsNextIn(String time) {
    return 'Снова на 20 м через $time';
  }

  @override
  String get toolsBeaconsNote => 'Каждый маяк передаёт свой позывной телеграфом на 22 WPM, затем секундные тире мощностью 100 Вт, 10 Вт, 1 Вт и 0,1 Вт, переходя каждые 10 секунд на следующий диапазон; цикл длится 3 минуты. Расписание берётся по часам этого устройства.';

  @override
  String get toolsBeaconsPlace4u1un => 'ООН, Нью-Йорк';

  @override
  String get toolsBeaconsPlaceVe8at => 'Инувик, Северо-Западные территории, Канада';

  @override
  String get toolsBeaconsPlaceW6wx => 'гора Умунхум, Калифорния';

  @override
  String get toolsBeaconsPlaceKh6rs => 'Мауи, Гавайи';

  @override
  String get toolsBeaconsPlaceZl6b => 'Мастертон, Новая Зеландия';

  @override
  String get toolsBeaconsPlaceVk6rbp => 'Ролистон, Западная Австралия';

  @override
  String get toolsBeaconsPlaceJa2igy => 'гора Асама, Япония';

  @override
  String get toolsBeaconsPlaceRr9o => 'Новосибирск, Россия';

  @override
  String get toolsBeaconsPlaceVr2b => 'Гонконг';

  @override
  String get toolsBeaconsPlace4s7b => 'Коломбо, Шри-Ланка';

  @override
  String get toolsBeaconsPlaceZs6dn => 'Претория, ЮАР';

  @override
  String get toolsBeaconsPlace5z4b => 'Кикуйю, Кения';

  @override
  String get toolsBeaconsPlace4x6tu => 'Тель-Авив, Израиль';

  @override
  String get toolsBeaconsPlaceOh2b => 'Лохья, Финляндия';

  @override
  String get toolsBeaconsPlaceCs3b => 'Мадейра, Португалия';

  @override
  String get toolsBeaconsPlaceLu4aa => 'Буэнос-Айрес, Аргентина';

  @override
  String get toolsBeaconsPlaceOa4b => 'Лима, Перу';

  @override
  String get toolsBeaconsPlaceYv5b => 'Каракас, Венесуэла';

  @override
  String get toolsFeedlineTitle => 'Потери в кабеле';

  @override
  String get toolsFeedlineHint => 'Потери в коаксиале, КСВ у трансивера, длины отрезков';

  @override
  String get toolsFeedlineCable => 'Кабель';

  @override
  String get toolsFeedlineLength => 'Длина (м)';

  @override
  String get toolsFeedlineFrequency => 'Частота (МГц)';

  @override
  String get toolsFeedlineSwr => 'КСВ у антенны';

  @override
  String get toolsFeedlinePower => 'Мощность на входе линии (Вт)';

  @override
  String get toolsFeedlineInvalid => 'Длина ≥ 0, частота и мощность > 0, КСВ ≥ 1';

  @override
  String get toolsFeedlineMatchedLoss => 'Потери при согласовании';

  @override
  String get toolsFeedlineTotalLoss => 'Потери при этом КСВ';

  @override
  String get toolsFeedlineSwrAtRadio => 'КСВ у трансивера';

  @override
  String get toolsFeedlinePowerAtAntenna => 'Мощность на антенне';

  @override
  String get toolsFeedlineElectricalLength => 'Электрическая длина';

  @override
  String get toolsFeedlineSections => 'Отрезки линии на этой частоте';

  @override
  String get toolsFeedlineImpedance => 'Волновое сопротивление';

  @override
  String get toolsFeedlineVelocityFactor => 'Коэффициент укорочения';

  @override
  String get toolsFeedlineQuarterWave => 'Четверть волны (λ/4)';

  @override
  String get toolsFeedlineHalfWave => 'Полволны (λ/2)';

  @override
  String get toolsFeedlineNote => 'Затухание указано номинально: реальный кабель, разъёмы и возраст добавляют потерь. Потери при КСВ учитывают дополнительные пробеги отражённой мощности по линии.';

  @override
  String get toolsLinkTitle => 'Энергетический расчёт';

  @override
  String get toolsLinkHint => 'Радиогоризонт, потери в свободном пространстве и сигнал на другом конце';

  @override
  String get toolsLinkHorizonSection => 'Радиогоризонт';

  @override
  String get toolsLinkHeightA => 'Высота вашей антенны (м)';

  @override
  String get toolsLinkHeightB => 'Высота антенны корреспондента (м)';

  @override
  String get toolsLinkInvalidHeight => 'Высота ≥ 0';

  @override
  String get toolsLinkHorizonA => 'Ваш горизонт';

  @override
  String get toolsLinkHorizonB => 'Горизонт корреспондента';

  @override
  String get toolsLinkLineOfSight => 'Дальность прямой видимости';

  @override
  String get toolsLinkPathSection => 'Трасса';

  @override
  String get toolsLinkPower => 'Мощность передатчика (Вт)';

  @override
  String get toolsLinkTxLoss => 'Потери в кабеле (дБ)';

  @override
  String get toolsLinkTxGain => 'Усиление вашей антенны (дБи)';

  @override
  String get toolsLinkRxGain => 'Усиление антенны корреспондента (дБи)';

  @override
  String get toolsLinkFrequency => 'Частота (МГц)';

  @override
  String get toolsLinkDistance => 'Расстояние (км)';

  @override
  String get toolsLinkInvalid => 'Мощность, частота и расстояние > 0; потери в кабеле ≥ 0; усиление должно быть числом';

  @override
  String get toolsLinkEirp => 'ЭИИМ (EIRP)';

  @override
  String get toolsLinkErp => 'ЭИМ (ERP)';

  @override
  String get toolsLinkPathLoss => 'Потери в свободном пространстве';

  @override
  String get toolsLinkReceived => 'Сигнал на другом конце';

  @override
  String get toolsLinkReceivedVoltage => 'Напряжение на другом конце (50 Ом)';

  @override
  String get toolsLinkSMeter => 'S-метр';

  @override
  String get toolsLinkBeyondHorizon => 'За радиогоризонтом при таких высотах антенн';

  @override
  String get toolsLinkNote => 'Значения для свободного пространства: рельеф, здания, деревья и земля добавляют потерь, так что это лучший случай. ERP отсчитывается от диполя, EIRP от изотропного излучателя, разница 2,15 дБ.';

  @override
  String get toolsCircuitTitle => 'ВЧ-цепи';

  @override
  String get toolsCircuitHint => 'LC-резонанс и реактивное сопротивление, аттенюаторы, согласующие делители';

  @override
  String get toolsCircuitResonanceSection => 'Резонансный контур';

  @override
  String get toolsCircuitFrequency => 'Частота (МГц)';

  @override
  String get toolsCircuitInductance => 'Индуктивность (мкГн)';

  @override
  String get toolsCircuitCapacitance => 'Ёмкость (пФ)';

  @override
  String get toolsCircuitInductanceResult => 'Индуктивность';

  @override
  String get toolsCircuitCapacitanceResult => 'Ёмкость';

  @override
  String get toolsCircuitResonanceHelp => 'Введите любые два значения, третье будет рассчитано.';

  @override
  String get toolsCircuitInvalid => 'Значения должны быть > 0';

  @override
  String get toolsCircuitResonantFrequency => 'Резонансная частота';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return 'Индуктивное сопротивление на $frequency';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return 'Ёмкостное сопротивление на $frequency';
  }

  @override
  String get toolsCircuitAttenuatorSection => 'Аттенюатор';

  @override
  String get toolsCircuitAttenuation => 'Затухание (дБ)';

  @override
  String get toolsCircuitImpedance => 'Сопротивление (Ом)';

  @override
  String get toolsCircuitPiSeries => 'П-образный: последовательный резистор';

  @override
  String get toolsCircuitPiShunt => 'П-образный: резистор на землю с каждой стороны';

  @override
  String get toolsCircuitTeeSeries => 'Т-образный: последовательный резистор с каждой стороны';

  @override
  String get toolsCircuitTeeShunt => 'Т-образный: резистор на землю';

  @override
  String get toolsCircuitPadSection => 'Согласующий делитель с минимальными потерями';

  @override
  String get toolsCircuitPadHigh => 'Большее сопротивление (Ом)';

  @override
  String get toolsCircuitPadLow => 'Меньшее сопротивление (Ом)';

  @override
  String get toolsCircuitPadInvalid => 'Оба сопротивления должны быть > 0 и различаться';

  @override
  String get toolsCircuitPadSeries => 'Последовательный резистор (сторона большего сопротивления)';

  @override
  String get toolsCircuitPadShunt => 'Параллельный резистор (сторона меньшего сопротивления)';

  @override
  String get toolsCircuitPadLoss => 'Потери';

  @override
  String get toolsCircuitNote => 'Значения резисторов точные: выберите ближайшие стандартные и проверьте мультиметром. Делитель даёт наименьшие потери, возможные для резистивной цепи между двумя сопротивлениями, 5,7 дБ для 75 Ом → 50 Ом.';

  @override
  String get toolsMatchTitle => 'Г-образное согласование';

  @override
  String get toolsMatchHint => 'Значения катушки и конденсатора для согласования антенны с линией';

  @override
  String get toolsMatchFrequency => 'Частота (МГц)';

  @override
  String get toolsMatchResistance => 'Сопротивление антенны R (Ом)';

  @override
  String get toolsMatchReactance => 'Реактивное сопротивление антенны X (Ом)';

  @override
  String get toolsMatchReference => 'Сопротивление линии Z₀ (Ом)';

  @override
  String get toolsMatchInvalid => 'Частота, сопротивление и сопротивление линии > 0; реактивное сопротивление должно быть числом';

  @override
  String get toolsMatchSwrBefore => 'КСВ до согласования';

  @override
  String get toolsMatchAlreadyMatched => 'Уже согласовано, цепь не нужна.';

  @override
  String toolsMatchSolution(int index, String kind) {
    return 'Вариант $index · $kind';
  }

  @override
  String get toolsMatchLowPass => 'ФНЧ';

  @override
  String get toolsMatchHighPass => 'ФВЧ';

  @override
  String get toolsMatchSeriesAtAntenna => 'Последовательно с антенной';

  @override
  String get toolsMatchSeriesAtRadio => 'Последовательно с трансивером';

  @override
  String get toolsMatchShuntAcrossAntenna => 'Параллельно антенне';

  @override
  String get toolsMatchShuntAcrossRadio => 'Параллельно трансиверу';

  @override
  String get toolsMatchQ => 'Нагруженная добротность Q';

  @override
  String get toolsMatchNoElement => 'Элемент здесь не нужен';

  @override
  String get toolsMatchNote => 'Элементы считаются без потерь. «Последовательно» ставится между двумя сторонами, «параллельно» между линией и землёй. ФНЧ дополнительно подавляет гармоники; ФВЧ часто обходится меньшими элементами.';

  @override
  String get learnReceiveTitle => 'Приём';

  @override
  String get learnListen => 'Воспроизведение';

  @override
  String get learnReady => 'Готово';

  @override
  String get learnReplay => 'Прослушать снова';

  @override
  String get learnAnswerHint => 'Введите услышанное';

  @override
  String get learnSubmit => 'Проверить';

  @override
  String get learnNext => 'Далее';

  @override
  String get learnFinish => 'Завершить';

  @override
  String get learnDone => 'Готово';

  @override
  String get learnBackspace => 'Удалить';

  @override
  String get learnSpace => 'Пробел';

  @override
  String get learnSent => 'Передано';

  @override
  String get learnYourCopy => 'Ваш приём';

  @override
  String get learnRoundPerfect => 'Всё принято верно!';

  @override
  String get learnSessionSummary => 'Итоги занятия';

  @override
  String get learnLessonPassed => 'Урок пройден';

  @override
  String get learnLessonNotPassed => 'Продолжайте: точность 90% откроет следующий символ';

  @override
  String get learnWeakChars => 'Нужно улучшить';

  @override
  String get learnConfusions => 'Путаете';

  @override
  String get learnNoFeedbackWarning => 'Звук, вспышки и вибрация отключены — вместо них будет мигать экран.';

  @override
  String get learnStraightKeyLabel => 'КЛЮЧ';

  @override
  String get learnDitLabel => 'ТОЧКА';

  @override
  String get learnDahLabel => 'ТИРЕ';

  @override
  String get learnSettingsTitle => 'Настройки обучения';

  @override
  String get learnCharacterSpeed => 'Скорость символов';

  @override
  String get learnFarnsworth => 'Интервалы Фарнсворта';

  @override
  String get learnFarnsworthHelp => 'Символы передаются быстро, а интервалы между ними увеличиваются до этой скорости.';

  @override
  String get learnEffectiveSpeed => 'Эффективная скорость';

  @override
  String get learnTone => 'Тон';

  @override
  String get learnPlaySample => 'Прослушать пример';

  @override
  String get learnSessionLength => 'Символов за занятие';

  @override
  String get learnFeedback => 'Обратная связь';

  @override
  String get learnSound => 'Звук';

  @override
  String get learnFlash => 'Вспышка экрана';

  @override
  String get learnHaptic => 'Вибрация';

  @override
  String get referenceReferenceTitle => 'Справочник азбуки Морзе';

  @override
  String get referenceTranslatorTitle => 'Переводчик';

  @override
  String get referencePlay => 'Воспроизвести';

  @override
  String get referenceStop => 'Остановить';

  @override
  String get referenceClear => 'Очистить';

  @override
  String get referenceClose => 'Закрыть';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => 'Поиск символов, служебных сигналов, Q-кодов…';

  @override
  String get referenceClearSearch => 'Очистить поиск';

  @override
  String get referenceNoResults => 'По вашему запросу ничего не найдено.';

  @override
  String get referenceCategories => 'Все категории';

  @override
  String get referenceSectionAlphabet => 'Алфавит';

  @override
  String get referenceSectionPunctuation => 'Знаки препинания';

  @override
  String get referenceSectionProsigns => 'Служебные сигналы';

  @override
  String get referenceSectionQCodes => 'Q-коды';

  @override
  String get referenceSectionAbbreviations => 'Сокращения CW';

  @override
  String get referenceSectionKoch => 'Порядок Коха';

  @override
  String get referenceAlphabetHint => 'Выберите карточку, чтобы услышать знак и увидеть подсказку для запоминания, если она есть.';

  @override
  String get referenceKochHint => 'Порядок введения символов по методу Коха (последовательность LCWO). Начните с K и M; добавляйте символ, когда точность приёма достигнет 90%.';

  @override
  String get referenceMnemonicTitle => 'Подсказка для запоминания';

  @override
  String get referenceMeaningLabel => 'Значение';

  @override
  String get referencePlaybackSettings => 'Настройки воспроизведения';

  @override
  String get referenceCharacterSpeed => 'Скорость символов';

  @override
  String get referenceFarnsworth => 'Интервалы Фарнсворта';

  @override
  String get referenceFarnsworthHelp => 'Символы передаются на полной скорости, а интервалы увеличиваются до эффективной скорости.';

  @override
  String get referenceEffectiveSpeed => 'Эффективная скорость';

  @override
  String get referenceTone => 'Тон';

  @override
  String get referenceModeTextToMorse => 'Текст → Морзе';

  @override
  String get referenceModeMorseToText => 'Морзе → Текст';

  @override
  String get referenceModeKey => 'Передача';

  @override
  String get referenceTextInputLabel => 'Текст';

  @override
  String get referenceTextInputHint => 'Введите текст для кодирования…';

  @override
  String get referencePatternOutputLabel => 'Морзе';

  @override
  String get referenceCopyPattern => 'Копировать код';

  @override
  String get referencePatternCopied => 'Код скопирован';

  @override
  String get referencePatternInputLabel => 'Морзе';

  @override
  String get referencePatternInputHint => 'Введите . и -, пробел между буквами и / между словами';

  @override
  String get referenceTextOutputLabel => 'Текст';

  @override
  String get referenceCopyText => 'Копировать текст';

  @override
  String get referenceTextCopied => 'Текст скопирован';

  @override
  String get referenceUnknownPatternHelp => 'Коды без соответствующего символа отображаются как <код>.';

  @override
  String get referenceKeypadDit => 'Точка';

  @override
  String get referenceKeypadDah => 'Тире';

  @override
  String get referenceKeypadCharGap => 'Интервал между буквами';

  @override
  String get referenceKeypadWordGap => 'Интервал между словами';

  @override
  String get referenceKeypadBackspace => 'Удалить символ';

  @override
  String get referenceKeyHint => 'Удерживайте ключ для передачи. На клавиатуре удерживайте пробел.';

  @override
  String get referenceKeyLabel => 'КЛЮЧ';

  @override
  String get referenceKeyDecodedLabel => 'Расшифровано';

  @override
  String get referenceKeyPendingLabel => 'Передача';

  @override
  String get listenTitle => 'Прослушивание';

  @override
  String get listenStart => 'Начать';

  @override
  String get listenStop => 'Остановить';

  @override
  String get listenStarting => 'Запуск микрофона...';

  @override
  String get listenClear => 'Очистить текст';

  @override
  String get listenCopy => 'Копировать текст';

  @override
  String get listenCopied => 'Расшифрованный текст скопирован';

  @override
  String get listenSettings => 'Настройки прослушивания';

  @override
  String get listenDecoded => 'Декодирование в реальном времени';

  @override
  String get listenEmptyHint => 'Направьте микрофон на источник сигнала Морзе. Здесь появится расшифрованный текст.';

  @override
  String get listenIdleHint => 'Нажмите «Начать», чтобы принимать сигнал Морзе.';

  @override
  String get listenNotListening => 'Приём выключен';

  @override
  String get listenPending => 'Приём';

  @override
  String get listenSpeed => 'Скорость';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => 'Сигнал';

  @override
  String get listenToneOn => 'Есть тон';

  @override
  String get listenTone => 'Частота тона';

  @override
  String get listenToneLocked => 'Тон захвачен';

  @override
  String get listenToneSearching => 'Поиск';

  @override
  String get listenToneManual => 'Вручную';

  @override
  String get listenAutoTune => 'Автонастройка';

  @override
  String get listenAutoTuneHelp => 'Следить за самым сильным тоном в диапазоне 400–1000 Hz. Для ручной настройки переместите ползунок.';

  @override
  String get listenRetune => 'Авто';

  @override
  String get listenBlockSize => 'Блок анализа';

  @override
  String get listenBlockSizeHelp => 'Меньшие блоки точнее определяют границы точек и тире, но сильнее реагируют на шум. 256 отсчётов (5,3 ms) подходят для 5–40 WPM.';

  @override
  String get listenMinElement => 'Минимальная длительность';

  @override
  String get listenMinElementHelp => 'Более короткие тоны и паузы считаются щелчками и провалами сигнала и игнорируются.';

  @override
  String get listenPermissionDenied => 'Доступ к микрофону запрещён. Разрешите его в настройках системы и попробуйте ещё раз.';

  @override
  String get listenPermissionRetry => 'Повторить';

  @override
  String get listenStartFailed => 'Не удалось запустить микрофон.';

  @override
  String get listenNoInput => 'Микрофон не найден. Подключите его и попробуйте ещё раз.';

  @override
  String get listenStreamFailed => 'Микрофон неожиданно отключился. Попробуйте ещё раз.';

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
    return '$samples отсчётов ($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => 'Прослушивание остановлено после перехода приложения в фоновый режим.';

  @override
  String get notificationOpen => 'Открыть';

  @override
  String get notificationChannelMessages => 'Сообщения';

  @override
  String get notificationChannelMessagesDescription => 'Новые сообщения Морзе от друзей и групп';

  @override
  String get notificationChannelFriendRequests => 'Запросы дружбы';

  @override
  String get notificationChannelFriendRequestsDescription => 'Кто-то хочет добавить вас в друзья';

  @override
  String get notificationChannelGroupInvites => 'Приглашения в группы';

  @override
  String get notificationChannelGroupInvitesDescription => 'Друг пригласил вас в группу';

  @override
  String get notificationNewMessage => 'Новое сообщение';

  @override
  String get notificationFriendRequestTitle => 'Новый запрос дружбы';

  @override
  String get accountNewPasswordRequired => 'Введите новый пароль';

  @override
  String get accountToxIdQrSemantics => 'QR-код Tox ID';

  @override
  String get accountBackupSaveDialogTitle => 'Сохранить резервную копию DitMesh';

  @override
  String get accountBackupShareSubject => 'Резервная копия учётной записи DitMesh';

  @override
  String get accountBackupChooseDialogTitle => 'Выбрать резервную копию DitMesh';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нового сообщения',
      many: '$count новых сообщений',
      few: '$count новых сообщения',
      one: '$count новое сообщение',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return 'Запрос дружбы от $name';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name: $message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return 'Приглашение в $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name приглашает вас';
  }

  @override
  String desktopTrayShow(String app) {
    return 'Показать $app';
  }

  @override
  String desktopTrayHide(String app) {
    return 'Скрыть $app';
  }

  @override
  String get desktopTraySoundOn => 'Звук включён';

  @override
  String get desktopTraySoundOff => 'Звук выключен';

  @override
  String desktopTrayQuit(String app) {
    return 'Закрыть $app';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанного сообщения',
      many: '$count непрочитанных сообщений',
      few: '$count непрочитанных сообщения',
      one: '$count непрочитанное сообщение',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => 'Вкл.';

  @override
  String get listenStateOff => 'Выкл.';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count байта',
      many: 'Осталось $count байт',
      few: 'Осталось $count байта',
      one: 'Остался $count байт',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return 'Друзья ($count)';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return 'Запросы дружбы ($count)';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return 'Приглашения в группы ($count)';
  }

  @override
  String chatMembersTitleCount(int count) {
    return 'Участники · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return 'Приглашение от $name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name (вы)';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label: $value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return 'Китайский телеграфный код: $codes';
  }

  @override
  String get referenceTelegraphMainland => 'Материковый Китай, 1983';

  @override
  String get referenceTelegraphTaiwan => 'Тайвань / Гонконг';

  @override
  String get referenceTelegraphNone => 'Нет в этом справочнике кодов';

  @override
  String get appearanceTitle => 'Внешний вид';

  @override
  String get appearanceStyles => 'Стиль интерфейса';

  @override
  String get appearanceChoose => 'Выберите стиль, просмотрите и примените';

  @override
  String get appearanceMode => 'Светлый или тёмный режим';

  @override
  String get appearancePreview => 'Предпросмотр';

  @override
  String get appearanceApply => 'Применить стиль';

  @override
  String get appearanceRestore => 'Восстановить настройки по умолчанию';

  @override
  String get appearanceApplied => 'Внешний вид сохранён';

  @override
  String get appearanceSaveFailed => 'Не удалось сохранить внешний вид. Попробуйте ещё раз.';

  @override
  String get appearanceClassic => 'Латунный справочник';

  @override
  String get appearanceWhite => 'Белый минимализм';

  @override
  String get appearanceRadio => 'Ночное радио';

  @override
  String get appearanceCartoon => 'Яркий мультфильм';

  @override
  String get appearanceLight => 'Светлый';

  @override
  String get appearanceDark => 'Тёмный';

  @override
  String get appearanceSubtitle => 'Пять стилей со светлым и тёмным режимами';

  @override
  String get chatHistoryConversationHideFailed => 'Локальная история очищена. Не удалось скрыть переписку.';

  @override
  String get chatHistorySendPending => 'Дождитесь завершения текущей операции или отмените сообщения в очереди, затем повторите попытку.';

  @override
  String get chatClearHistoryBody => 'Удалить историю этой беседы на этом устройстве? Копии на других устройствах сохранятся. Это действие нельзя отменить.';

  @override
  String get chatLoadEarlier => 'Загрузить более ранние сообщения';

  @override
  String get chatHistoryLoadFailed => 'Не удалось загрузить более ранние сообщения. Нажмите для повторной попытки.';

  @override
  String get chatRetryHistory => 'Повторить';

  @override
  String chatNewMessages(int count) {
    return 'Новых сообщений: $count';
  }

  @override
  String get chatSelfMe => 'Я';

  @override
  String get chatSelfLocalOnly => 'Сохранено только на этом устройстве';

  @override
  String get chatSelfContactSubtitle => 'Черновики, практика и заметки · без отправки';

  @override
  String get learnLeaveDrillTitle => 'Выйти из занятия?';

  @override
  String get learnLeaveDrillBody => 'Пройденные в этом занятии раунды не сохранятся.';

  @override
  String get learnLeaveDrillConfirm => 'Выйти';

  @override
  String get chatScanQrPermissionDenied => 'DitMesh нужен доступ к камере для сканирования QR-кода. Разрешите его в настройках системы.';

  @override
  String get chatScanQrCameraUnavailable => 'Камера на этом устройстве недоступна.';

  @override
  String get learnReplayAssistedNote => 'Повтор: занятие засчитано как практика, но не открывает урок и не обновляет повторения.';

  @override
  String get messageStatusCancelled => 'Отменено — не отправлено';

  @override
  String get chatMessageLearnActions => 'Действия с сообщением';

  @override
  String get chatPracticeMessage => 'Потренироваться на этом сообщении';

  @override
  String get chatListenOnly => 'Тренировка только на слух';

  @override
  String get chatListenOnlyHidden => 'Только на слух: нажмите воспроизведение';

  @override
  String get chatPracticeTitle => 'Практика приёма';

  @override
  String chatPracticeUnsupported(String chars) {
    return 'В сообщении есть символы без кода Морзе: $chars. Они будут пропущены.';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return 'Можно потренировать знаков: $count.';
  }

  @override
  String get chatPracticeNothingTrainable => 'В этом сообщении нечего тренировать азбукой Морзе.';

  @override
  String get chatPracticeConfirm => 'Тренировать остальное';

  @override
  String get chatPracticeHint => 'Подсказка';

  @override
  String chatPracticeHintShown(String symbols) {
    return 'Подсказка: $symbols …';
  }

  @override
  String get chatPracticeAssisted => 'С подсказками: засчитывается как практика, но не для повторений и совета по скорости.';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return 'Ошибок $wrong · пропусков $missed · лишних $extra';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return 'Отработать ошибки: $symbols';
  }

  @override
  String get chatSearchMessages => 'Поиск сообщений';

  @override
  String get chatSearchHint => 'Искать в этом чате';

  @override
  String get chatSearchAnyone => 'Все отправители';

  @override
  String get chatSearchMe => 'Я';

  @override
  String get chatSearchThem => 'Собеседник';

  @override
  String get chatSearchAnyDate => 'Любая дата';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => 'В закладках';

  @override
  String get chatSearchNoResults => 'Подходящих сообщений нет.';

  @override
  String get chatSearchMore => 'Загрузить ещё';

  @override
  String get chatAddBookmark => 'В закладки';

  @override
  String get chatRemoveBookmark => 'Убрать из закладок';

  @override
  String get chatBookmarked => 'В закладках';

  @override
  String get chatBookmarkFailed => 'Не удалось сохранить закладку.';

  @override
  String get chatRetrySend => 'Отправить снова';

  @override
  String get chatCancelSend => 'Отменить отправку';

  @override
  String get chatRetryQueued => 'Снова в очереди. Отправится, когда собеседник будет в сети.';

  @override
  String get chatSendCancelled => 'Отменено. Сообщение не отправлялось.';

  @override
  String get chatRetryNotNeeded => 'Это сообщение больше не в ошибке.';

  @override
  String get chatCancelTooLate => 'Слишком поздно: сообщение уже передано в сеть и может дойти.';

  @override
  String get chatSendControlUnavailable => 'Недоступно для этого сообщения.';

  @override
  String get chatSendControlFailed => 'Не получилось. Состояние сообщения не изменилось; повторите.';

  @override
  String get workbenchTitle => 'Работа с записями';

  @override
  String get workbenchOpen => 'Записи';

  @override
  String get workbenchImport => 'Импортировать запись';

  @override
  String get workbenchEmpty => 'Импортируйте запись WAV, чтобы прослушивать её по кругу, декодировать и принимать самостоятельно. Микрофон не нужен.';

  @override
  String get workbenchFormats => 'WAV, 16-битный PCM, моно или стерео, 8/16/44,1/48 кГц; до 50 МБ и 20 минут.';

  @override
  String get workbenchBackupNote => 'Записи хранятся на устройстве и попадают в резервную копию личности, только если вы включите их при экспорте. Названия, заметки и позиции сохранённых фрагментов сохраняются всегда.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate кГц · $channels · $duration';
  }

  @override
  String get workbenchMono => 'моно';

  @override
  String get workbenchStereo => 'стерео';

  @override
  String get workbenchTruncated => 'Файл обрывается; используется только имеющийся звук.';

  @override
  String get workbenchErrorNotWav => 'Это не файл WAV.';

  @override
  String get workbenchErrorFormat => 'Пока поддерживается только 16-битный PCM WAV (без MP3, AAC и WAV с плавающей точкой).';

  @override
  String get workbenchErrorChannels => 'Поддерживаются только моно- или стереозаписи.';

  @override
  String get workbenchErrorRate => 'Частота дискретизации не поддерживается. Используйте 8, 16, 44,1 или 48 кГц.';

  @override
  String get workbenchErrorDamaged => 'Файл повреждён или неполон.';

  @override
  String get workbenchErrorTooLarge => 'Файл больше 50 МБ.';

  @override
  String get workbenchErrorTooLong => 'Запись длиннее 20 минут.';

  @override
  String get workbenchErrorIo => 'Не удалось прочитать файл.';

  @override
  String get workbenchErrorMissing => 'Файл записи не найден.';

  @override
  String get workbenchStart => 'Начало (с)';

  @override
  String get workbenchEnd => 'Конец (с)';

  @override
  String get workbenchSelectAll => 'Выбрать всё';

  @override
  String get workbenchPlay => 'Воспроизвести фрагмент';

  @override
  String get workbenchStop => 'Стоп';

  @override
  String get workbenchLoop => 'Повтор';

  @override
  String get workbenchPlayLimit => 'У длинного фрагмента воспроизводятся только первые 5 минут.';

  @override
  String get workbenchAutoTune => 'Искать тон автоматически';

  @override
  String workbenchManualTone(int hz) {
    return 'Тон: $hz Гц';
  }

  @override
  String get workbenchDecode => 'Декодировать фрагмент';

  @override
  String get workbenchCancel => 'Отмена';

  @override
  String workbenchDecoding(int percent) {
    return 'Декодирование… $percent %';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return 'Тон $hz Гц · около $wpm WPM';
  }

  @override
  String get workbenchToneNotLocked => 'Устойчивый тон не найден; попробуйте ручную настройку.';

  @override
  String get workbenchNoText => 'В этом фрагменте ничего не декодировано.';

  @override
  String workbenchUnknown(String patterns) {
    return 'Неизвестные коды: $patterns';
  }

  @override
  String get workbenchEdgeCut => 'Знак на краю фрагмента обрезан и может быть неверен.';

  @override
  String get workbenchToneNote => 'Захват тона — не показатель достоверности; проверьте текст на слух.';

  @override
  String get workbenchModeDecoder => 'Декодер';

  @override
  String get workbenchModeCopy => 'Принять самому';

  @override
  String get workbenchDecoderHidden => 'Текст декодера скрыт, пока вы принимаете.';

  @override
  String get workbenchShowDecoder => 'Показать текст декодера';

  @override
  String get workbenchReference => 'Эталонный текст (необязательно)';

  @override
  String get workbenchReferenceHelp => 'Вставьте переданный текст; иначе ваш приём сравнивается с выводом декодера.';

  @override
  String get workbenchAgainstDecoder => 'Сравнено с выводом декодера, который сам может ошибаться.';

  @override
  String get workbenchSave => 'Сохранить фрагмент';

  @override
  String get workbenchSaveTitle => 'Название';

  @override
  String get workbenchSaveNote => 'Заметка';

  @override
  String get workbenchSaved => 'Фрагмент сохранён';

  @override
  String get workbenchSaveFailed => 'Не удалось сохранить фрагмент.';

  @override
  String get workbenchLibrary => 'Сохранённые фрагменты';

  @override
  String get workbenchLibraryEmpty => 'Сохранённых фрагментов пока нет.';

  @override
  String get workbenchMissing => 'Файл записи отсутствует — выберите его снова или удалите запись.';

  @override
  String get workbenchRelink => 'Выбрать файл снова';

  @override
  String get workbenchDelete => 'Удалить';

  @override
  String get guestTryLearning => 'Сначала попробовать учёбу';

  @override
  String get guestBanner => 'Гостевой режим: прогресс хранится на устройстве. Для чата нужна личность.';

  @override
  String get guestGetIdentity => 'Настроить личность';

  @override
  String get guestIdentityTitle => 'Нужна личность';

  @override
  String get guestIdentityBody => 'Для чата через Tox нужна своя личность. Создайте новую, восстановите резервную копию или разблокируйте имеющуюся. Гостевой прогресс автоматически перейдёт в новую личность.';

  @override
  String get guestClearData => 'Удалить гостевые данные';

  @override
  String get guestClearDataBody => 'Удаляет прогресс, планы и материалы гостевого режима на этом устройстве. Личности не затрагиваются.';

  @override
  String get guestClearConfirm => 'Удалить';

  @override
  String get guestCleared => 'Гостевые данные удалены.';

  @override
  String get guestClearFailed => 'Не удалось удалить гостевые данные.';

  @override
  String get guestMigrationFailed => 'Личность готова, но гостевой прогресс ещё не перенесён. Он сохранён на устройстве.';

  @override
  String get guestChoiceBody => 'Есть и гостевой прогресс. Используется прогресс восстановленной личности; ничего не объединялось.';

  @override
  String get guestChoiceKeep => 'Оставить восстановленный';

  @override
  String get guestChoiceUseGuest => 'Взять гостевой прогресс';

  @override
  String get chatJumpToLatest => 'Последние сообщения';

  @override
  String get chatMessageGone => 'Этого сообщения больше нет в чате.';

  @override
  String get chatListenOnlyPreview => 'Новое сообщение — примите его на слух';

  @override
  String get accountBackupMediaTitle => 'Включить сохранённые записи?';

  @override
  String accountBackupMediaBody(int count, String size) {
    return 'Сохранённых записей: $count ($size МБ). Названия, заметки и позиции всегда в копии; звук — только если вы его включите.';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return 'Сохранённые записи ($size МБ) слишком велики для копии; сохраняются только названия, заметки и позиции.';
  }

  @override
  String get accountBackupMediaInclude => 'Включить записи';

  @override
  String get accountBackupMediaSkip => 'Без записей';

  @override
  String get diagTitle => 'Диагностика подключения';

  @override
  String get diagScopeIdentity => 'Все чаты этой учётной записи';

  @override
  String get diagScopeConversation => 'Только этот чат';

  @override
  String get diagOpenSubtitle => 'Почему сообщения ждут отправки и как переподключиться';

  @override
  String get diagBannerDetails => 'Подробнее';

  @override
  String get diagSummaryNoIdentity => 'Личность не открыта, поэтому проверять нечего.';

  @override
  String get diagSummaryOnlinePeerOnline => 'Вы подключены к сети Tox, и этот контакт в сети. Сообщения доходят напрямую.';

  @override
  String get diagSummaryOnlinePeerOffline => 'Вы подключены, но этот контакт не в сети. Сообщения ждут в исходящих на этом устройстве и отправятся, когда контакт появится в сети.';

  @override
  String get diagSummaryOnline => 'Вы подключены к сети Tox.';

  @override
  String get diagSummaryConnecting => 'Подключение к сети Tox. После запуска или смены сети это может занять минуту.';

  @override
  String get diagSummaryOffline => 'Вы не подключены к сети Tox. Пока соединение не восстановится, ничего нельзя отправить или получить.';

  @override
  String get diagLocalLabel => 'Ваше подключение';

  @override
  String diagSinceChanged(String time) {
    return 'С $time';
  }

  @override
  String diagSinceFirst(String time) {
    return 'Наблюдается с $time';
  }

  @override
  String diagSinceResumed(String time) {
    return 'Наблюдается с возврата в приложение в $time';
  }

  @override
  String get diagLastOnlineLabel => 'Последнее замеченное подключение';

  @override
  String get diagLastOnlineNow => 'Подключено сейчас';

  @override
  String get diagLastOnlineNone => 'Подключение ещё не наблюдалось.';

  @override
  String get diagLastOnlineHint => 'Когда это устройство последний раз видело собственное подключение. Это не время доставки сообщения.';

  @override
  String get diagPeerLabel => 'Контакт';

  @override
  String get diagUnknown => 'Неизвестно';

  @override
  String get diagPeerUnknownHint => 'Присутствие контакта видно, только пока вы подключены.';

  @override
  String get diagPeerGroupHint => 'Присутствие участников группы показано в списке участников.';

  @override
  String get diagPendingLabel => 'Ожидают отправки';

  @override
  String get diagPendingNone => 'Ничего не ожидает';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сообщения',
      many: '$count сообщений',
      few: '$count сообщения',
      one: '$count сообщение',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return 'Самое старое — с $time';
  }

  @override
  String get diagPendingUnknown => 'Неизвестно, пока чат не подключён';

  @override
  String get diagPendingHint => 'Сообщения в очереди хранятся на этом устройстве и отправятся сами, когда контакт станет доступен. Диагностика никогда их не удаляет и не отправляет повторно.';

  @override
  String get diagReconnect => 'Переподключить это устройство';

  @override
  String get diagReconnecting => 'Переподключение…';

  @override
  String diagReconnectFailed(String reason) {
    return 'Не удалось переподключиться: $reason';
  }

  @override
  String get diagReconnectNote => 'Переподключение заново запускает попытку соединения. Выход в сеть всё равно может занять время; страница обновится, когда это произойдёт.';

  @override
  String get diagAboutTitle => 'Как подключается DitMesh';

  @override
  String get diagAboutBody => 'Устройства передают сообщения напрямую через Tox без центрального сервера сообщений. Публичные загрузочные узлы помогают войти в сеть. Для доставки обе стороны должны быть онлайн. При возврате из фона DitMesh подключится заново.';

  @override
  String get diagDetailsTitle => 'Технические подробности';

  @override
  String get diagDetailIdentity => 'Личность';

  @override
  String get diagDetailStatus => 'Статус';

  @override
  String get diagDetailObserved => 'Время наблюдения';

  @override
  String get diagDetailQueued => 'Записей в очереди';

  @override
  String get diagDetailError => 'Последний код ошибки';

  @override
  String get backupXTitle => 'Зашифрованная резервная копия';

  @override
  String get backupXIntro => 'Выберите, что перенести на другое устройство. Весь файл шифруется парольной фразой, которую вы зададите здесь.';

  @override
  String get backupXCategoryIdentity => 'Личность и профиль Tox';

  @override
  String get backupXCategoryTraining => 'Прогресс и материалы тренировок';

  @override
  String get backupXCategoryChat => 'История чатов, включая заметки для себя';

  @override
  String get backupXCategoryMeta => 'Черновики, закрепления и закладки';

  @override
  String get backupXCategoryPrefs => 'Настройки приложения';

  @override
  String get backupXPrefsHint => 'Воспроизведение, уведомления, оформление и язык. Без положения окон и назначений клавиш.';

  @override
  String get backupXCategoryMedia => 'Сохранённые записи';

  @override
  String get backupXMediaHint => 'По умолчанию выключено: записи могут быть большими. Без них переносятся только названия и заметки.';

  @override
  String get backupXCategoryPending => 'Неотправленные сообщения';

  @override
  String get backupXPendingHint => 'Они возвращаются только для просмотра и никогда не отправляются автоматически.';

  @override
  String get backupXRequired => 'Обязательно';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count элемента',
      many: '$count элементов',
      few: '$count элемента',
      one: '$count элемент',
    );
    return '$_temp0 · $size';
  }

  @override
  String backupXSizeKb(String size) {
    return '$size КБ';
  }

  @override
  String backupXSizeMb(String size) {
    return '$size МБ';
  }

  @override
  String backupXMediaTooLarge(String size) {
    return 'Слишком велико для включения ($size)';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return 'В резервную копию истории чата не входят сообщения из очереди с неподтверждённой доставкой ($count).';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приглашения в группу не переносятся.',
      many: '$count приглашений в группу для друзей не в сети не переносятся.',
      few: '$count приглашения в группу для друзей не в сети не переносятся.',
      one: '$count приглашение в группу для друга не в сети не переносится.',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => 'Сохраните также исходный пароль личности. Для её восстановления понадобятся и этот пароль, и парольная фраза резервной копии.';

  @override
  String backupXTotal(String size) {
    return 'Всего около $size';
  }

  @override
  String get backupXPassphrase => 'Парольная фраза копии';

  @override
  String get backupXPassphraseConfirm => 'Повторите парольную фразу';

  @override
  String get backupXPassphraseHint => 'Не менее 8 символов. Она не связана с паролем личности и не восстанавливается.';

  @override
  String get backupXPassphraseTooShort => 'Используйте не менее 8 символов';

  @override
  String get backupXPassphraseMismatch => 'Парольные фразы не совпадают';

  @override
  String get backupXExport => 'Создать зашифрованную копию';

  @override
  String get backupXExporting => 'Создание копии…';

  @override
  String get backupXMigrationNote => 'Меняете устройство? Закройте DitMesh с этим профилем на старом устройстве до подтверждения восстановления на новом. После восстановления новое устройство попытается подключиться.';

  @override
  String get backupXBusy => 'Данные менялись во время создания копии. Попробуйте ещё раз.';

  @override
  String get backupXTooLarge => 'Копия слишком велика. Исключите записи и попробуйте снова.';

  @override
  String get restoreXWrongPassphrase => 'Неверная парольная фраза, либо файл изменён или неполон.';

  @override
  String get restoreXUnsupported => 'Эта копия создана более новой версией DitMesh.';

  @override
  String get restoreXCheck => 'Открыть копию';

  @override
  String get restoreXPreviewTitle => 'Содержимое копии';

  @override
  String restoreXCreated(String date) {
    return 'Создана $date';
  }

  @override
  String get restoreXIncluded => 'Включено';

  @override
  String get restoreXExcluded => 'Нет в этой копии';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count неотправленного сообщения вернутся для просмотра.',
      many: '$count неотправленных сообщений вернутся для просмотра и не будут отправлены автоматически.',
      few: '$count неотправленных сообщения вернутся для просмотра и не будут отправлены автоматически.',
      one: '$count неотправленное сообщение вернётся для просмотра и не будет отправлено автоматически.',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На момент создания копии было $count сообщений в очереди. В копию они не вошли.',
      many: 'На момент создания копии в очереди было $count сообщений. В копию они не вошли.',
      few: 'На момент создания копии в очереди было $count сообщения. В копию они не вошли.',
      one: 'На момент создания копии в очереди было $count сообщение. В копию оно не вошло.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => 'Пароль личности';

  @override
  String get restoreXIdentityPasswordNote => 'У личности в этой копии свой пароль. Введите и его.';

  @override
  String get restoreXConfirmTitle => 'Заменить личность на этом устройстве?';

  @override
  String get restoreXConfirmBody => 'Копия заменит профиль и данные на этом устройстве. Закройте DitMesh с этим профилем на старом устройстве, прежде чем выбирать «Заменить и восстановить». После восстановления это устройство попытается подключиться.';

  @override
  String get restoreXConfirm => 'Заменить и восстановить';

  @override
  String get restoreXReportTitle => 'Восстановление завершено';

  @override
  String get restoreXReportRestored => 'Восстановлено';

  @override
  String get restoreXReportNotIncluded => 'Не восстановлено';

  @override
  String get restoreXReportPrefsFailed => 'Не удалось применить настройки; прежние сохранены.';

  @override
  String restoreXReportPendingReview(int count) {
    return 'Из резервной копии восстановлено сообщений для проверки: $count. Откройте список ниже.';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Из $count сообщений в очереди при создании копии ни одно не вошло в неё. Перед отправкой проверьте старое устройство.',
      many: 'При создании копии в очереди было $count сообщений, не вошедших в копию. Перед отправкой проверьте старое устройство.',
      few: 'При создании копии в очереди было $count сообщения, не вошедших в копию. Перед отправкой проверьте старое устройство.',
      one: 'При создании копии в очереди было $count сообщение, не вошедшее в копию. Перед отправкой проверьте старое устройство.',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count приглашения не отправлены повторно.',
      many: '$count приглашений в группу из очереди не отправлены повторно.',
      few: '$count приглашения в группу из очереди не отправлены повторно.',
      one: '$count приглашение в группу из очереди не отправлено повторно.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => 'Если DitMesh на старом устройстве ещё использует этот профиль, закройте его сейчас.';

  @override
  String get restoreXReportDone => 'Готово';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count неотправленного сообщения с прежнего устройства',
      many: '$count неотправленных сообщений с прежнего устройства',
      few: '$count неотправленных сообщения с прежнего устройства',
      one: '$count неотправленное сообщение с прежнего устройства',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => 'Неотправленные сообщения';

  @override
  String get pendingReviewBody => 'На момент создания резервной копии эти сообщения ожидали отправки на старом устройстве. Восстановленные копии предназначены для проверки и не отправляются автоматически. Перед повторной передачей проверьте, отправило ли их старое устройство.';

  @override
  String pendingReviewQueuedAt(String time) {
    return 'В очереди с $time на прежнем устройстве';
  }

  @override
  String get pendingReviewDismiss => 'Убрать';

  @override
  String get pendingReviewDismissAll => 'Убрать все';

  @override
  String get pendingReviewEmpty => 'Больше нечего просматривать.';

  @override
  String get backupXWizardInside => 'Весь файл шифруется выбранной парольной фразой. Профиль включается всегда. Тренировки и другие данные экспортируются по выбору. Храните файл и парольную фразу в безопасном месте вне устройства.';

  @override
  String get backupXMeSubtitle => 'Зашифруйте резервную копию профиля. Чаты и прогресс тренировок можно добавить по желанию.';

  @override
  String get keysTitle => 'Клавиши и внешние ключи';

  @override
  String get keysMeSubtitle => 'Назначение клавиш, манипуляторы и USB-адаптеры';

  @override
  String get keysIntro => 'Настройте устройства, посылающие системные события клавиатуры, в том числе USB и Bluetooth-адаптеры в режиме клавиатуры. Профиль хранит привязки клавиш.';

  @override
  String get keysStandardProfile => 'Стандарт';

  @override
  String get keysUnnamed => 'Профиль без названия';

  @override
  String get keysEdit => 'Изменить';

  @override
  String get keysNewProfile => 'Новый профиль';

  @override
  String get keysLimitations => 'Прямое подключение по специальным протоколам ключей Bluetooth, MIDI и последовательному порту не поддерживается. Настройка прошивки и управление передатчиком недоступны. Проверенные адаптеры перечислены в документации.';

  @override
  String get keysEditTitle => 'Профиль клавиш';

  @override
  String get keysName => 'Название профиля';

  @override
  String get keysActionStraight => 'Прямой ключ';

  @override
  String get keysActionDit => 'Лопатка точки';

  @override
  String get keysActionDah => 'Лопатка тире';

  @override
  String get keysPressKey => 'Нажмите клавишу…';

  @override
  String get keysNone => 'Не задано';

  @override
  String get keysSet => 'Задать';

  @override
  String keysReserved(String key) {
    return '$key зарезервирована системой или приложением; выберите другую клавишу.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key уже используется для: $action.';
  }

  @override
  String keysConflictSave(String keys) {
    return 'Каждая клавиша может выполнять только одно действие: $keys назначена дважды.';
  }

  @override
  String get keysMissing => 'Задайте клавиши, нужные этому режиму (обе лопатки для ямбического).';

  @override
  String get keysSwapPaddles => 'Поменять лопатки (левша)';

  @override
  String get keysKeyerMode => 'Режим ключа';

  @override
  String get keysIambicA => 'Ямбический A';

  @override
  String get keysIambicB => 'Ямбический B';

  @override
  String get keysAdapterKeyer => 'Адаптер сам формирует элементы';

  @override
  String get keysAdapterKeyerHint => 'Для адаптера со своим ключом: его нажатия и отпускания используются как есть, без второго ямбического ключа в приложении.';

  @override
  String get keysAppSidetone => 'Самоконтроль приложения при передаче';

  @override
  String get keysAppSidetoneHint => 'Выключите, если адаптер сам даёт самоконтроль. На декодирование не влияет.';

  @override
  String get keysTestTitle => 'Проверка';

  @override
  String get keysTestNote => 'Только проверка: ничего не отправляется и не засчитывается в тренировку.';

  @override
  String get keysTestRelease => 'Отпустить клавиши';

  @override
  String get keysAdapterActive => 'Используется ключ адаптера: клавиши лопаток работают как прямой ключ.';

  @override
  String keysHintCustom(String keys) {
    return 'Клавиши: $keys';
  }

  @override
  String get telegraphCodebook => 'Кодовая книга';

  @override
  String get telegraphCodebookMainland => 'Материковый';

  @override
  String get telegraphCodebookTaiwan => 'Тайвань';

  @override
  String get telegraphInterpretAction => 'Расшифровать как китайский телеграфный код';

  @override
  String get telegraphInterpretTitle => 'Расшифровка телеграфного кода';

  @override
  String get telegraphInterpretNote => 'Только для просмотра: само сообщение не меняется, ничего не отправляется.';

  @override
  String get telegraphUnresolved => 'Не найдено: нет иероглифа с этим кодом';

  @override
  String get telegraphMalformed => 'Не четырёхзначная группа';

  @override
  String get telegraphNotCode => 'Текст, без изменений';

  @override
  String get telegraphAmbiguous => 'Этот код у нескольких иероглифов';

  @override
  String get groupPracticeTitle => 'Групповая тренировка';

  @override
  String get groupPracticeIntro => 'Ведущий, как обычно, передаёт упражнения в чат группы. Каждый участник выбирает здесь сообщение-упражнение и принимает его на своей скорости. Ответы и баллы остаются на вашем устройстве; в группу ничего не отправляется.';

  @override
  String get groupPracticeNew => 'Новое занятие';

  @override
  String get groupPracticeTitleField => 'Название';

  @override
  String get groupPracticeCreate => 'Создать';

  @override
  String get groupPracticeInstructor => 'Ведущий';

  @override
  String get groupPracticeParticipant => 'Участник';

  @override
  String get groupPracticeInstructorHint => 'Передайте упражнение в чат группы, добавьте его здесь как раунд и отметьте; очерёдность объявляйте в чате.';

  @override
  String get groupPracticeParticipantHint => 'Добавьте сообщения-упражнения ведущего как раунды и примите каждое здесь.';

  @override
  String get groupPracticeLocalNote => 'Только локально: раунды, роли и результаты не синхронизируются, а пропущенные сообщения могут дойти не до всех.';

  @override
  String get groupPracticeAddRound => 'Добавить упражнение';

  @override
  String get groupPracticeNoMessages => 'В недавней истории нет подходящих сообщений.';

  @override
  String get groupPracticeNotConnected => 'История группы недоступна, пока чат не подключён.';

  @override
  String get groupPracticeRoundOpen => 'Не выполнено';

  @override
  String get groupPracticeRoundDone => 'Выполнено';

  @override
  String get groupPracticeRoundUnavailable => 'Недоступно';

  @override
  String get groupPracticeSourceGone => 'Сообщения-упражнения больше нет в истории.';

  @override
  String get groupPracticeSourceLoading => 'Поиск сообщения…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Принято: $accuracy% ($count попытки)',
      many: 'Принято: $accuracy% ($count попыток)',
      few: 'Принято: $accuracy% ($count попытки)',
      one: 'Принято: $accuracy%',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => 'Принять';

  @override
  String get groupPracticeRemoveRound => 'Удалить раунд';

  @override
  String get groupPracticeSummary => 'Итоги';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return 'Выполнено раундов: $done из $total';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раунда недоступны',
      many: '$count раундов недоступны',
      few: '$count раунда недоступны',
      one: '$count раунд недоступен',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return 'Точность приёма: $accuracy%';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count попытки с подсказкой',
      many: '$count попыток с подсказкой',
      few: '$count попытки с подсказкой',
      one: '$count попытка с подсказкой',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return 'Чтобы поделиться, сами передайте результат в чат группы, например $done/$total $accuracy%. Автоматически ничего не отправляется.';
  }

  @override
  String get groupPracticeComplete => 'Завершить занятие';

  @override
  String get groupPracticeDeleteTitle => 'Удалить это занятие?';

  @override
  String get groupPracticeDeleteBody => 'Раунды и локальные результаты будут удалены с этого устройства. История тренировок и сообщения группы останутся.';

  @override
  String get moderationBlock => 'Заблокировать';

  @override
  String moderationBlockTitle(String name) {
    return 'Заблокировать $name?';
  }

  @override
  String get moderationBlockFriendBody => 'Человек будет удалён из друзей, а переписка с ним — удалена. Его сообщения, запросы дружбы и приглашения в группы больше не появятся на этом устройстве. Он не получит уведомления.';

  @override
  String get moderationBlockMemberBody => 'Его сообщения в этой группе больше не появятся на этом устройстве. Он не получит уведомления. Tox выдаёт участнику отдельный ключ в каждой группе, поэтому блокировка действует только в этой группе.';

  @override
  String get moderationBlocked => 'Заблокировано';

  @override
  String get moderationUnblock => 'Разблокировать';

  @override
  String get moderationUnblocked => 'Разблокировано';

  @override
  String get moderationBlockedTitle => 'Заблокированные';

  @override
  String get moderationBlockedSubtitle => 'Их сообщения, запросы и приглашения скрыты';

  @override
  String get moderationBlockedEmpty => 'Вы никого не заблокировали.';

  @override
  String get moderationBlockedNote => 'Блокировка действует на этом устройстве: у Tox нет центрального сервера, поэтому заблокированные могут пытаться связаться с вами, но здесь ничего от них не показывается.';

  @override
  String get termsGateTitle => 'Правила сообщества';

  @override
  String get termsGateIntro => 'DitMesh передаёт сообщения напрямую через Tox без центрального сервера сообщений. Перед началом примите правила:';

  @override
  String get termsGateRuleZero => 'Нулевая терпимость: никакой травли, ненависти, угроз, сексуального контента с участием несовершеннолетних, спама и ничего незаконного.';

  @override
  String get termsGateRuleContacts => 'Личные сообщения приходят от подтверждённых контактов. В группе вы получаете сообщения, которые отправляют её участники.';

  @override
  String get termsGateRuleBlock => 'Блокируйте кого угодно из переписки, списка участников группы, запроса дружбы или приглашения.';

  @override
  String get termsGateAgree => 'Принять и продолжить';

  @override
  String get termsGateReadFull => 'Прочитать полные условия использования';

  @override
  String get termsGateSaveFailed => 'Не удалось сохранить ответ. Попробуйте ещё раз.';

  @override
  String get aboutPrivacyPolicy => 'Политика конфиденциальности';

  @override
  String get aboutTermsOfUse => 'Условия использования';

  @override
  String get aboutSupport => 'Техническая поддержка';

  @override
  String get aboutLinkFailed => 'Не удалось открыть ссылку, она скопирована.';

  @override
  String get errorPeerBlocked => 'Вы заблокировали этого человека. Сначала разблокируйте его в разделе Профиль → Заблокированные.';

  @override
  String get offlineClearData => 'Удалить данные обучения';

  @override
  String get offlineClearDataBody => 'Удаляет прогресс, планы и материалы на этом устройстве.';

  @override
  String get offlineCleared => 'Данные обучения удалены.';

  @override
  String get offlineClearFailed => 'Не удалось удалить данные обучения.';

  @override
  String get learnStorageUnavailable => 'Не удалось открыть данные тренировок на этом устройстве. Попробуйте ещё раз.';

  @override
  String get backendStartupFailedTitle => 'Служба чата недоступна';

  @override
  String get backendStartupFailedBody => 'DitMesh не удалось запустить сетевую службу Tox. Проверьте, что нативные библиотеки установлены, и повторите попытку.';

  @override
  String get bootstrapTitle => 'Сеть и узлы начальной загрузки';

  @override
  String get bootstrapDescription => 'Публичные загрузочные узлы помогают этому устройству войти в сеть Tox. Выберите узлы здесь.';

  @override
  String get bootstrapModeAuto => 'Автоматически';

  @override
  String get bootstrapModeManual => 'Вручную';

  @override
  String get bootstrapModeLan => 'Узел LAN';

  @override
  String get bootstrapAutoDescription => 'Начать со встроенных узлов и обновлять официальный список в фоне.';

  @override
  String get bootstrapManualDescription => 'Использовать только выбранный узел. Здесь можно ввести узел локальной сети.';

  @override
  String get bootstrapLanDescription => 'Запустить локальный узел UDP/DHT на этом компьютере для других устройств LAN.';

  @override
  String get bootstrapCurrentNode => 'Настроенный загрузочный узел';

  @override
  String get bootstrapNotTested => 'Ещё не проверен';

  @override
  String get bootstrapHost => 'Хост или IP-адрес';

  @override
  String get bootstrapPort => 'Порт UDP';

  @override
  String get bootstrapPublicKey => 'Открытый ключ DHT';

  @override
  String get bootstrapTestNode => 'Проверить узел';

  @override
  String get bootstrapSaveNode => 'Использовать проверенный узел';

  @override
  String get bootstrapChooseNode => 'Выбрать публичный узел';

  @override
  String get bootstrapReachable => 'Получен ответ DHT';

  @override
  String get bootstrapUnreachable => 'Нет ответа DHT';

  @override
  String get bootstrapInvalid => 'Недопустимый хост, порт или открытый ключ';

  @override
  String get bootstrapUdpUnavailable => 'Устройство не смогло выполнить проверку UDP. Соединение TCP не проверялось.';

  @override
  String get bootstrapProbeUnavailable => 'Не удалось запустить проверку. Доступность узла неизвестна.';

  @override
  String get bootstrapFallback => 'Не удалось загрузить официальный список. Показаны встроенные резервные узлы.';

  @override
  String get bootstrapMaintainer => 'Администратор';

  @override
  String get bootstrapLocation => 'Расположение';

  @override
  String get bootstrapLastPing => 'Последняя публичная проверка';

  @override
  String get bootstrapSwitchTitle => 'Сменить узел начальной загрузки';

  @override
  String get bootstrapSwitchQuestion => 'Использовать этот узел?';

  @override
  String get bootstrapNotTestedWarning => 'Этот узел ещё не проверялся на вашем устройстве.';

  @override
  String get bootstrapFailedWarning => 'Узел не ответил на проверку UDP. Вы всё равно можете выбрать его.';

  @override
  String get bootstrapInconclusiveWarning => 'Проверка не дала определённого результата. Соединение TCP не проверялось.';

  @override
  String get bootstrapSwitchConfirm => 'Использовать узел';

  @override
  String get bootstrapRefresh => 'Обновить список';

  @override
  String get bootstrapStartLan => 'Запустить узел LAN';

  @override
  String get bootstrapStopLan => 'Остановить узел LAN';

  @override
  String get bootstrapLanStopped => 'Узел LAN остановлен';

  @override
  String get bootstrapLanRunning => 'Узел LAN работает';

  @override
  String get bootstrapLanKeyChanges => 'Ключ DHT меняется при перезапуске. Поделитесь полным текущим ключом.';

  @override
  String get bootstrapLanFirewallHint => 'Другие устройства должны иметь доступ к этому порту UDP через локальный брандмауэр.';

  @override
  String get bootstrapCopyNode => 'Копировать данные узла';

  @override
  String get bootstrapShareNode => 'Поделиться данными узла';

  @override
  String get bootstrapOperationFailed => 'Не удалось применить настройку сети.';

  @override
  String get bootstrapServiceUnavailable => 'Настройки сети недоступны для этого движка.';

  @override
  String get bootstrapSource => 'Официальный список публичных узлов';

  @override
  String get bootstrapOnline => 'В сети';

  @override
  String get bootstrapOffline => 'Не в сети';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP: $udp · TCP: $tcp';
  }

  @override
  String get errorNotFriend => 'Этого человека больше нет в списке друзей. Добавьте его снова, чтобы отправлять сообщения.';

  @override
  String get chatAcceptWithPassword => 'Принять с паролем';

  @override
  String chatGroupPasswordTitle(String name) {
    return 'Пароль для $name';
  }

  @override
  String get chatGroupPasswordField => 'Пароль группы';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name отклонила вступление: пароль неверный или не указан.';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name отклонила вступление: группа заполнена.';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name отклонила вступление.';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name отклонила повторное подключение. История сохранена; повторите попытку с паролем группы.';
  }

  @override
  String get firstChatTitle => 'Ваш первый чат Морзе';

  @override
  String get firstChatStart => 'Начать';

  @override
  String get firstChatDismiss => 'Закрыть подсказку';

  @override
  String get firstChatKeyTitle => '1. Передайте себе CQ';

  @override
  String get firstChatKeyBody => 'Передайте CQ ключом: короткое нажатие — точка, длинное — тире. Расшифрованный черновик доступен только для чтения.';

  @override
  String get firstChatSelf => 'Попробовать в чате с собой';

  @override
  String get firstChatListenTitle => '2. Прослушайте и исправьте';

  @override
  String get firstChatListenBody => 'Перед отправкой прослушайте черновик с помощью маленького треугольника и исправьте его кнопкой «Удалить» рядом с черновиком. После отправки воспроизведите сообщение. Сообщения себе хранятся на этом устройстве.';

  @override
  String get firstChatFriendTitle => '3. Общайтесь с другом';

  @override
  String get firstChatFriendBody => 'Откройте Контакты, добавьте друга по QR или Tox ID и дождитесь принятия запроса.';

  @override
  String get firstChatFriend => 'Добавить друга';

  @override
  String get firstChatOnline => 'Для доставки обе программы должны работать и быть подключены.';

  @override
  String get pendingMessagesRefresh => 'Обновить список';

  @override
  String get pendingMessagesTitle => 'Ожидающие сообщения и ошибки';

  @override
  String get pendingMessagesExplanation => 'Сообщения остаются на устройстве до подключения обеих программ. Можно отменить отправку или повторить её после подтверждённой ошибки.';

  @override
  String get pendingMessagesEmpty => 'Нет ожидающих сообщений или ошибок';

  @override
  String get deliveryDetailsTitle => 'Сведения о доставке';

  @override
  String get deliveryLocalTitle => 'Сохранено локально';

  @override
  String get deliveryLocalDetail => 'Это сообщение себе сохранено на данном устройстве.';

  @override
  String get deliverySentDetail => 'Программа передала сообщение транспорту и ждёт подтверждения получения.';

  @override
  String get deliveryPeerTitle => 'Получение подтверждено';

  @override
  String get deliveryPeerDetail => 'Получатель подтвердил получение. Это не подтверждает чтение или прослушивание.';

  @override
  String get deliveryGroupTitle => 'Получено участником группы';

  @override
  String get deliveryGroupDetail => 'Как минимум один участник подтвердил получение. Остальные могут быть не в сети.';

  @override
  String get deliveryLocalOffline => 'Это устройство ещё не подключено.';

  @override
  String get deliveryPeerOffline => 'Друг не в сети.';

  @override
  String get deliveryGroupWaiting => 'Ожидание подключения к группе.';

  @override
  String get chatPreviewDraft => 'Прослушать черновик';

  @override
  String get chatStopPreview => 'Остановить прослушивание';

  @override
  String get chatMessagePlayback => 'Воспроизведение сообщения';

  @override
  String get chatOriginalRhythm => 'Исходный ритм передачи';

  @override
  String get chatListenerRhythm => 'Ваша скорость прослушивания';

  @override
  String get chatOriginalAvailable => 'Реальные нажатия и паузы сохранены.';

  @override
  String get chatOriginalUnavailable => 'Исходный ритм недоступен; используется ваша скорость.';

  @override
  String get chatOriginalPlaying => 'Воспроизводится исходный ритм';

  @override
  String get chatListenerPlaying => 'Воспроизведение с вашей скоростью';

  @override
  String get chatPause => 'Пауза';

  @override
  String get chatResume => 'Продолжить';

  @override
  String get chatPreviousWord => 'Предыдущее слово';

  @override
  String get chatNextWord => 'Следующее слово';

  @override
  String chatWordNumber(int number) {
    return 'Слово $number';
  }

  @override
  String get chatRangeStart => 'Первое слово';

  @override
  String get chatRangeEnd => 'Последнее слово';

  @override
  String get chatRepeatRange => 'Повторить выбранные слова';

  @override
  String get chatLoopRange => 'Повторять выбранные слова циклически';

  @override
  String get chatPlaybackProgress => 'Ход воспроизведения';

  @override
  String chatWordProgress(int current, int total) {
    return 'Слово $current из $total';
  }

  @override
  String get chatOriginalPreference => 'Использовать исходный ритм, если доступна соответствующая запись.';

  @override
  String chatConversationActions(String name) {
    return 'Действия для $name';
  }

  @override
  String get chatDraftSaveFailed => 'Не удалось сохранить черновик. Не закрывайте этот экран или отправьте сообщение сейчас.';

  @override
  String get chatSearchClearDates => 'Сбросить период';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name отклонила повторное подключение. История сохранена; можно повторить попытку.';
  }

  @override
  String get errorUnsupportedDataVersion => 'Эти данные сохранены в более новой версии DitMesh. Обновите приложение, чтобы открыть их. Исходные файлы сохранены.';

  @override
  String get desktopCloseToTray => 'Работать в трее после закрытия окна';

  @override
  String get desktopCloseToTrayDescription => 'Если выключено, закрытие окна завершает приложение. Нужен доступный системный трей.';

  @override
  String get learnFlashNotice => 'Небольшой мигающий индикатор. Не используйте при светочувствительности; при уменьшении движения он горит постоянно.';

  @override
  String get learnHapticUnavailable => 'Вибрация недоступна на этом устройстве.';

  @override
  String get listenMissingCaptureTool => 'Установите pulseaudio-utils для использования микрофона в Linux.';

  @override
  String get locationServices => 'Геопозиция';

  @override
  String get nearbyVisible => 'Видимость для людей рядом';

  @override
  String get nearbyVisibleDesc => 'Участники в тех же открытых группах Tox могут видеть ваше отображаемое имя и приблизительное местоположение.';

  @override
  String get peopleNearby => 'Люди рядом';

  @override
  String get locationPermissionDenied => 'Доступ к геопозиции запрещён. Разрешите его в настройках системы, чтобы использовать функции геолокации.';

  @override
  String get locationServiceDisabled => 'Службы геолокации на этом устройстве отключены.';

  @override
  String get locationUnavailable => 'Сейчас не удалось определить ваше местоположение.';

  @override
  String get nearbyLocating => 'Определение местоположения…';

  @override
  String get nearbyJoining => 'Поиск людей рядом…';

  @override
  String get nearbyNobody => 'Пока рядом никого нет. Люди появятся здесь, когда подключатся к сети.';

  @override
  String get nearbyDhtNotReady => 'Подключение к сети Tox ещё не установлено.';

  @override
  String get nearbyNoLocation => 'Ваше местоположение недоступно.';

  @override
  String get nearbyOff => 'Включите «Геопозиция» и «Видимость для людей рядом» в настройках, чтобы увидеть, кто поблизости.';

  @override
  String nearbyPeopleCount(int count) {
    return 'Людей рядом: $count';
  }

  @override
  String get nearbySayHi => 'Поздороваться';

  @override
  String get nearbySendRequest => 'Отправить запрос';

  @override
  String get nearbyRequestMessageHint => 'Добавьте короткое сообщение (необязательно)';

  @override
  String get nearbyRequestSent => 'Запрос отправлен.';

  @override
  String get nearbyRequestLimit => 'Слишком много запросов. Повторите позже.';

  @override
  String get nearbyRequestTooLong => 'Сообщение слишком длинное.';

  @override
  String get nearbyPeerGone => 'Этого человека больше нет поблизости.';

  @override
  String get nearbyBlock => 'Заблокировать';

  @override
  String get nearbyBlocked => 'Заблокировано на время этого сеанса.';

  @override
  String get nearbyConsentTitle => 'Поделиться вашим Tox ID?';

  @override
  String nearbyConsentBody(String name) {
    return 'Ваш Tox ID будет отправлен пользователю $name, чтобы он мог отправить вам запрос в друзья. Больше никто его не получит.';
  }

  @override
  String get nearbyPrivacyTitle => 'Люди рядом';

  @override
  String get nearbyPrivacyBody => 'DitMesh передаёт ваше отображаемое имя и приблизительное местоположение (с точностью около 100 м) в открытых группах Tox вашей зоны. Эти сведения может получить любой участник такой группы, где бы он ни находился. Ваш Tox ID передаётся, только когда вы сами отправляете запрос пользователю поблизости или отвечаете на него. Поиск работает только на переднем плане. После выхода с экрана людей поблизости данные могут передаваться ещё до 5 минут, пока приложение открыто. Отключите видимость, чтобы остановить передачу.';

  @override
  String get nearbyPrivacyAccept => 'Включить видимость для людей поблизости';

  @override
  String nearbyReplyBody(String name) {
    return '$name ответил(а) на ваш запрос через «Люди рядом». Добавить в друзья?';
  }

  @override
  String get nearbyUnnamed => 'Кто-то рядом';

  @override
  String nearbyDistanceMeters(int meters) {
    return 'около $meters м';
  }

  @override
  String nearbyDistanceKm(String km) {
    return 'около $km км';
  }

  @override
  String get nearbyIncomingTitle => 'Запрос в друзья от человека рядом';

  @override
  String nearbyIncomingBody(String name) {
    return '$name хочет добавить вас в друзья. Если вы согласитесь, собеседник получит запрос в друзья с вашим открытым ключом.';
  }

  @override
  String get nearbyIncomingAccept => 'Принять';

  @override
  String get nearbyIncomingDecline => 'Отклонить';

  @override
  String get nearbyPaused => 'Приостановлено. Нажмите «Обновить», чтобы повторить поиск.';

  @override
  String get nearbyCellUnavailable => 'Ваша область сейчас недоступна; повторная попытка будет выполнена автоматически.';

  @override
  String get locationServicesDesc => 'DitMesh получает геопозицию только при открытом приложении: для текущих координат, локатора, необязательного поиска людей рядом и сообщений с геопозицией, которые вы сами отправляете в чат. Определение геопозиции по умолчанию отключено.';

  @override
  String get locationUseCurrent => 'Использовать текущую геопозицию';

  @override
  String get locationCurrent => 'Текущая геопозиция';

  @override
  String get locationSaveFailed => 'Не удалось сохранить настройки геопозиции. Повторите попытку.';

  @override
  String get locationSystemSettings => 'Открыть настройки системы';

  @override
  String get locationDisabledHint => 'Включите «Геопозиция» в настройках, чтобы использовать ваше текущее местоположение.';

  @override
  String get nearbyUnavailable => 'Функция «Люди рядом» станет доступна после открытия сеанса Tox.';

  @override
  String get chatLocationLabel => 'Геопозиция';

  @override
  String get chatSendLocation => 'Отправить текущую геопозицию';

  @override
  String get chatViewLocation => 'Показать переданную геопозицию';

  @override
  String get chatLocationShareTitle => 'Поделиться текущей геопозицией?';

  @override
  String chatLocationShareBody(String name) {
    return 'Отправить эту геопозицию пользователю $name? Координаты сохранятся в истории этого чата.';
  }

  @override
  String chatLocationSnapshot(String time) {
    return 'Отправлено: $time';
  }

  @override
  String get chatLocationInvalid => 'Это сообщение с геопозицией недействительно.';

  @override
  String get chatLocationNotShared => 'Этот человек ещё не передавал геопозицию в этом чате.';

  @override
  String get chatOpenMaps => 'Открыть в картах';

  @override
  String get chatCopyCoordinates => 'Копировать координаты';

  @override
  String get chatOpenMapsFailed => 'Не удалось открыть карту для этой геопозиции.';

  @override
  String get chatLocationSent => 'Геопозиция отправлена.';

  @override
  String get chatLocationSendFailed => 'Не удалось отправить эту геопозицию. Попробуйте ещё раз.';

  @override
  String get learnSettingsSaveFailed => 'Не удалось сохранить настройки тренировки. Повторите попытку.';

  @override
  String get accountSectionPrivacy => 'Конфиденциальность и разрешения';

  @override
  String get accountPersonalInfoList => 'Собираемые персональные данные';

  @override
  String get accountThirdPartyShareList => 'Передача третьим лицам';

  @override
  String get accountPermissionList => 'Разрешения';

  @override
  String get privacyConsentTitle => 'Добро пожаловать в DitMesh';

  @override
  String get privacyConsentSummary => 'Для чатов DitMesh использует одноранговую сеть Tox. Прежде чем продолжить, прочтите политику конфиденциальности и условия использования, чтобы узнать, как обрабатываются данные и разрешения.';

  @override
  String get privacyConsentAccept => 'Принять и продолжить';

  @override
  String get privacyConsentDecline => 'Отклонить и выйти';

  @override
  String get privacyConsentSaving => 'Сохранение…';

  @override
  String get privacyConsentSaveFailed => 'Не удалось сохранить ваш выбор. Попробуйте ещё раз.';

  @override
  String get listenMicPurposeTitle => 'Доступ к микрофону';

  @override
  String get listenMicPurposeBody => 'DitMesh использует микрофон только для декодирования азбуки Морзе на экране «Прослушивание». Звук обрабатывается на вашем устройстве и никуда не отправляется.';

  @override
  String get listenMicPurposeContinue => 'Продолжить';

  @override
  String get personalInfoListText => 'DitMesh хранит идентификатор Tox, контакты, группы, сообщения, черновики, закладки, учебные данные и настройки в хранилище приложения. Разработчик не получает эти данные. Если вы отправляете местоположение, выбранные получатели получают его и сохраняют в истории чата. Необязательный поиск людей поблизости передаёт приблизительное местоположение во время работы.';

  @override
  String get thirdPartyShareText => 'Сообщения и профили передаются через Tox напрямую адресатам. Другие участники могут видеть ваш IP-адрес, а публичные узлы начального подключения — соединения. Автоматический список узлов использует nodes.tox.chat. Если открыть координаты в картографическом приложении или выбрать облачное хранилище, этот сервис обработает данные, которыми вы решили поделиться.\n\nНа Android Google ML Kit сканирует QR-коды на устройстве. Google получает диагностические данные и метрики использования, например версию приложения, сведения об устройстве и показатели работы сканера. Изображения с камеры и распознанное содержимое QR-кодов обрабатываются локально и не отправляются в Google.';

  @override
  String get permissionListText => 'Микрофон: декодирование азбуки Морзе на устройстве.\nКамера: сканирование QR-кодов с идентификаторами Tox.\nМестоположение: заполнение локатора, отправка координат или необязательный поиск поблизости только на переднем плане.\nУведомления: локальные оповещения о сообщениях.\nЛокальная сеть на устройствах Apple: подключение к локальным узлам.\nВыбор и отправка файлов: импорт или экспорт выбранных файлов.';

  @override
  String get technicalSupportText => 'Проблемы с подключением\nПроверьте сеть и узлы начального подключения в настройках сети. Для доставки сообщения обеим сторонам требуется доступное соединение Tox.\n\nМикрофон\nЕсли прослушивание не запускается, проверьте в системных настройках, что DitMesh разрешён доступ к микрофону и микрофон доступен. Если декодирование работает нестабильно, поднесите источник звука ближе.\n\nСообщить о проблеме\nЗапишите модель устройства, ОС, версию приложения и шаги воспроизведения. Не публикуйте личные сообщения, файлы идентификации, парольные фразы или резервные копии.';

  @override
  String get legalDocumentUnavailable => 'Не удалось загрузить этот документ.';

  @override
  String get firstChatNextTitle => 'Готовы к настоящему контакту?';

  @override
  String get firstChatChooseFriend => 'Выбрать друга';

  @override
  String get firstChatExchangeTitle => '4. Передать CQ, прослушать, ответить';

  @override
  String get firstChatExchangeBody => 'Передайте другу CQ. Попросите его прослушать и передать ответ ключом. Прослушайте ответ и сравните исходный ритм со своей скоростью в проигрывателе сообщения.';

  @override
  String get firstChatReceiptBody => 'В очереди означает сохранение на устройстве; отправлено — принятие транспортом; доставлено требует подтверждения получателя. В группе оно подтверждает хотя бы одного участника, а не то, что все прослушали.';

  @override
  String pendingReviewDismissAllBody(int count) {
    return 'Удалить восстановленные сообщения ($count)? Локальные копии, ожидающие проверки, будут удалены навсегда.';
  }

  @override
  String get pendingReviewDismissed => 'Восстановленное сообщение удалено.';

  @override
  String get pendingReviewUndo => 'Отменить';

  @override
  String get pendingReviewSaveError => 'Не удалось сохранить изменение. Список сообщений сохранён.';

  @override
  String get restoreXCurrentIdentity => 'Текущий профиль на этом устройстве';

  @override
  String get restoreXLockedIdentity => 'Заблокирован. Имя и отпечаток недоступны.';

  @override
  String get restoreXNoCurrentIdentity => 'На этом устройстве нет профиля.';

  @override
  String get restoreXBackupIdentity => 'Профиль в резервной копии';

  @override
  String get restoreXPassphraseHelp => 'Введите парольную фразу, заданную при создании этой копии.';

  @override
  String get restoreXPendingReviewTitle => 'Восстановленные сообщения для проверки';

  @override
  String get groupInviteAcceptanceFailed => 'Не удалось принять приглашение';

  @override
  String get groupInviteRetryAccept => 'Повторить попытку';

  @override
  String get chatDraftOfflineQueue => 'Сообщение останется на этом устройстве, пока собеседник не появится в сети.';

  @override
  String get chatDraftQueued => 'Добавлено в очередь на этом устройстве.';

  @override
  String get chatKeyTouchHint => 'Удерживайте ключ на экране';

  @override
  String get chatPaddleTouchHint => 'Удерживайте одну из лапок на экране';

  @override
  String get keysSpace => 'Пробел';

  @override
  String get keysLeftControl => 'Левый Ctrl';

  @override
  String get keysRightControl => 'Правый Ctrl';

  @override
  String get keysBindingUnchanged => 'Прежняя привязка сохранена.';

  @override
  String get backupXGoToPassphrase => 'Задать парольную фразу копии';

  @override
  String get restoreXFirstConfirmTitle => 'Восстановить эту резервную копию?';

  @override
  String get restoreXFirstConfirmBody => 'Профиль и перечисленные данные будут восстановлены из копии. Закройте DitMesh с этим профилем на старом устройстве до подтверждения восстановления. Затем это устройство попытается подключиться.';

  @override
  String get restoreXFirstConfirm => 'Подтвердить восстановление';

  @override
  String get deliveryMessageTime => 'Время сообщения';

  @override
  String chatPracticeFromConversation(String name) {
    return 'Из беседы: $name';
  }

  @override
  String get chatRefreshMembers => 'Обновить список участников';

  @override
  String get pendingSendingUncancellable => 'Начатую отправку уже нельзя отменить.';

  @override
  String get diagWaitForPeer => 'Дождитесь подключения собеседника или откройте очередь отправки.';

  @override
  String get diagReconnectOwnNote => 'Переподключится только это устройство. Это не подключит собеседника.';

  @override
  String get chatScanQrPermissionHelp => 'Доступ к камере запрещён. Разрешите камеру для DitMesh в системных настройках или вставьте полный Tox ID.';

  @override
  String get groupInviteReconnectHint => 'Это устройство потеряло связь с Tox. Дождитесь подключения и повторите принятие приглашения.';

  @override
  String restoreXReviewAction(int count) {
    return 'Проверить сообщения ($count)';
  }

  @override
  String get locationEnableHere => 'Включите переключатель местоположения на этой странице.';

  @override
  String chatSearchConversationScope(String name) {
    return 'Поиск в беседе с $name';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return 'Копия сохранена: $name';
  }

  @override
  String get accountBackupCopyLocation => 'Копировать место сохранения';

  @override
  String get accountNotificationsPermitted => 'Системные уведомления разрешены';

  @override
  String workbenchDeleteClipTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get workbenchDeleteClipAndFile => 'Сохранённый отрезок, заметка и локальная запись в DitMesh будут удалены. Исходный импортированный файл останется.';

  @override
  String get workbenchDeleteClipOnly => 'Сохранённый отрезок и заметка будут удалены. Файлы записи останутся.';

  @override
  String get workbenchRemovedClipAndFile => 'Фрагмент и локальная запись удалены.';

  @override
  String get workbenchRemovedClip => 'Фрагмент удалён. Файл записи не удалялся.';

  @override
  String get workbenchRemovedClipFileError => 'Фрагмент удалён, но DitMesh не смог удалить локальную запись.';

  @override
  String get chatRejectRequestTitle => 'Отклонить этот запрос в друзья?';

  @override
  String get chatRejectRequestBody => 'Этот и последующие запросы будут скрыты. Их можно снова разрешить в «Контакты → Отклонённые запросы».';

  @override
  String get chatRequestRejected => 'Запрос отклонён. Управляйте будущими запросами в «Контакты → Отклонённые запросы».';

  @override
  String get chatRejectedRequests => 'Отклонённые запросы';

  @override
  String get chatRejectedRequestsHelp => 'Запросы с этих открытых ключей скрыты на этом устройстве. Разрешение новых запросов не снимает блокировку.';

  @override
  String get chatRejectedRequestsEmpty => 'Здесь нет отклонённых отправителей.';

  @override
  String get chatAllowFutureRequests => 'Разрешить новые запросы';

  @override
  String get chatFutureRequestsAllowed => 'Фильтр запросов снят. Отдельная блокировка сохраняется.';

  @override
  String get moderationBlockRequestTitle => 'Заблокировать отправителя заявки?';

  @override
  String get moderationBlockRequestBody => 'Текущий запрос будет отклонён. Будущие личные сообщения, запросы и приглашения от этого человека будут заблокированы на этом устройстве. Он не получит уведомление.';

  @override
  String get accountBackupShareClosed => 'Системное меню общего доступа закрыто. Можно снова поделиться копией.';

  @override
  String get nearbyHideSession => 'Скрыть этот сеанс';

  @override
  String get nearbySessionHidden => 'Этот сеанс скрыт. Новый сеанс этого человека может снова появиться.';

  @override
  String get pendingReviewOpenConversation => 'Открыть исходный чат';

  @override
  String get pendingReviewMissingContact => 'Чат недоступен. Перед повторной отправкой восстановите или добавьте контакт.';

  @override
  String get pendingReviewMissingGroup => 'Группа недоступна. Вступите в неё снова перед повторной отправкой.';

  @override
  String get pendingReviewIgnoreCopy => 'Пропустить эту копию';

  @override
  String pendingReviewDismissedCount(int count) {
    return 'Пропущенные восстановленные копии: $count.';
  }

  @override
  String get groupPracticeCompleteTitle => 'Завершить это упражнение?';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return 'Результаты $done из $total раундов сохраняются на этом устройстве. Незавершённые раунды сохраняют статус. Раунды и результаты нельзя будет изменить.';
  }

  @override
  String get groupPracticeEnded => 'Упражнение завершено. Раунды и результаты доступны для просмотра.';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return 'Длина записи: $actual. Для фрагментов нужно не менее $minimum. Выберите более длинный WAV, чтобы восстановить прежние интервалы.';
  }

  @override
  String get deliveryFailedNext => 'Откройте исходящие, чтобы повторить отправку этого сообщения.';

  @override
  String get chatMemberLocations => 'Геопозиции участников';

  @override
  String chatLocationShareGroup(String name) {
    return 'Отправить текущую геопозицию в «$name»? Участники группы могут сохранить или переслать её.';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return 'Оценка точности: $meters м';
  }

  @override
  String get chatLocationMapsConfirm => 'Выбранные координаты могут быть переданы внешнему картографическому сервису.';

  @override
  String get chatLiveLocationTitle => 'Текущая геопозиция';

  @override
  String get chatLiveLocationShare => 'Делиться геопозицией';

  @override
  String get chatLiveLocationDetails => 'Обновления получат только выбранные вами люди. Передача прекращается при выходе из приложения или скрытии окна.';

  @override
  String get chatLiveLocationApproximate => 'Приблизительная геопозиция (сетка около 1 км)';

  @override
  String get chatLiveLocationPrecise => 'Разрешить точную геопозицию для этой передачи';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · выбрано: $count · осталось $remaining';
  }

  @override
  String get chatLiveLocationStart => 'Начать передачу';

  @override
  String get chatLiveLocationStop => 'Остановить передачу';

  @override
  String get chatLiveLocationUnsupported => 'Передача текущей геопозиции в этом чате недоступна. Можно отправить одну точку.';

  @override
  String get chatLiveLocationNoPeers => 'Нет доступных получателей в сети.';

  @override
  String get chatLiveLocationWaiting => 'Ожидание, пока собеседник поделится текущей геопозицией.';

  @override
  String chatLiveLocationReceived(String time) {
    return 'Текущая геопозиция · получена в $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => 'Выберите до 32 текущих участников группы.';

  @override
  String get chatLiveLocationEnded => 'Передача текущей геопозиции завершена.';

  @override
  String get chatLiveLocationShareOther => 'Завершите текущую передачу, прежде чем начать новую.';

  @override
  String get chatLiveLocationUpdateUnavailable => 'Обновление геопозиции недоступно';

  @override
  String get chatLiveLocationGroupAudience => 'Состав группы может измениться. Текущую геопозицию получат только подтверждённые вами люди.';

  @override
  String get chatLiveLocationView => 'Посмотреть текущую геопозицию';

  @override
  String get chatLiveLocationUpdateSent => 'Геопозиция отправлена.';

  @override
  String get chatLiveLocationWaitingForViewer => 'Ожидание, пока получатель откроет страницу геопозиции.';

  @override
  String get chatLocationMapsAppleProviders => 'Сначала откроются Карты Apple. Запасной вариант — OpenStreetMap.';

  @override
  String get chatLocationMapsSystemProviders => 'Сначала откроется приложение карт по умолчанию. Запасной вариант — OpenStreetMap.';

  @override
  String get chatLocationMapsWebProvider => 'OpenStreetMap откроется в вашем браузере.';

  @override
  String get chatMemberLocationsOnMap => 'Геопозиции участников на карте';

  @override
  String get chatMemberMapView => 'Карта';

  @override
  String get chatMemberListView => 'Список';

  @override
  String get chatMemberMapFit => 'Показать все геопозиции';

  @override
  String get chatMemberMapAccessibility => 'Карта геопозиций, которыми поделились участники группы';

  @override
  String get chatMemberMapEmpty => 'Никто из текущих участников группы не поделился геопозицией.';

  @override
  String get chatMemberMapZoomIn => 'Приблизить';

  @override
  String get chatMemberMapZoomOut => 'Отдалить';

  @override
  String get nearbyNotSharing => 'Приблизительное местоположение не передаётся';

  @override
  String get nearbySharingNow => 'Идёт передача приблизительного местоположения';

  @override
  String nearbySharingUntil(String time) {
    return 'Приблизительное местоположение передаётся не позднее чем до $time';
  }

  @override
  String get chatLocationSnapshotType => 'Разовое местоположение без обновлений в реальном времени';

  @override
  String get chatMemberMapSnapshotLegend => 'Разовая метка показывает последнюю переданную позицию.';

  @override
  String get chatMemberMapChoosePin => 'Нажмите на метку, чтобы узнать время отправки позиции.';
}
