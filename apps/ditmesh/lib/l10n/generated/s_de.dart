// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SDe extends S {
  SDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => 'Chat';

  @override
  String get navGroups => 'Gruppen';

  @override
  String get navMe => 'Ich';

  @override
  String get navReference => 'Nachschlagen';

  @override
  String get navChatDescription => 'Direkte Morsegespräche über Tox P2P ohne Server.';

  @override
  String get navGroupsDescription => 'Gruppenrunden – mehrere Funker morsen auf einem gemeinsamen Kanal.';

  @override
  String get navReferenceDescription => 'Alphabet, Verkehrszeichen, Q-Gruppen, Abkürzungen und Übersetzung in beide Richtungen.';

  @override
  String get navMeDescription => 'Dein Rufzeichen, deine Tox-Identität, Fortschritte und Einstellungen.';

  @override
  String get shellOfflineBanner => 'Offline: Keine Verbindung zum Tox-Netzwerk. Nachrichten werden gesendet, sobald du wieder online bist.';

  @override
  String get actionOk => 'OK';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get actionSave => 'Speichern';

  @override
  String get actionDelete => 'Löschen';

  @override
  String get actionCopy => 'Kopieren';

  @override
  String get actionShare => 'Teilen';

  @override
  String get actionRetry => 'Erneut versuchen';

  @override
  String get actionClose => 'Schließen';

  @override
  String get actionSearch => 'Suchen';

  @override
  String get actionSettings => 'Einstellungen';

  @override
  String get connectionConnecting => 'Verbindung wird hergestellt…';

  @override
  String get connectionOnline => 'Online';

  @override
  String get connectionOffline => 'Offline';

  @override
  String get messageStatusPending => 'Auf diesem Gerät vorgemerkt';

  @override
  String get messageStatusPendingDetail => 'Die Nachricht ist lokal gespeichert und wird gesendet, wenn beide Apps laufen und sich verbinden können.';

  @override
  String get messageStatusSending => 'Wird gesendet';

  @override
  String get messageStatusSent => 'Gesendet';

  @override
  String get messageStatusUnconfirmed => 'Senden unbestätigt. Frage vor dem erneuten Senden beim Empfänger nach.';

  @override
  String get messageStatusFailed => 'Senden fehlgeschlagen';

  @override
  String get errorWrongPassword => 'Falsches Passwort. Versuche es erneut.';

  @override
  String get errorPeerOffline => 'Der Kontakt ist offline. Die Nachricht bleibt lokal in der Warteschlange.';

  @override
  String get errorInvalidToxId => 'Dies ist keine gültige Tox-ID (76 Hexadezimalzeichen).';

  @override
  String get errorAlreadyFriend => 'Diese Tox-ID ist bereits in deiner Freundesliste.';

  @override
  String get errorOwnId => 'Das ist deine eigene Tox-ID.';

  @override
  String get errorGroupNotFound => 'Gruppe nicht gefunden.';

  @override
  String get errorMessageTooLong => 'Der Text ist zu lang für eine einzelne Tox-Nachricht.';

  @override
  String get errorChatHistoryUnavailable => 'Der Chatverlauf konnte nicht gespeichert werden. Prüfe den Gerätespeicher.';

  @override
  String get errorChatSendHistoryUnconfirmed => 'Die Nachricht wurde möglicherweise gesendet, aber der Verlauf konnte nicht gespeichert werden. Prüfe dies vor dem erneuten Senden.';

  @override
  String get errorUnknown => 'Ein Fehler ist aufgetreten';

  @override
  String get errorTeardownUnconfirmed => 'Die vorherige Tox-Sitzung wurde noch nicht vollständig beendet. Versuche es gleich noch einmal oder starte die App neu.';

  @override
  String get errorIdentityDeletionPending => 'Die Identität wurde entfernt. Lokale Dateien müssen noch bereinigt werden. Prüfe den Gerätespeicher und versuche es erneut.';

  @override
  String get errorIdentityRecoveryPending => 'Eine frühere Identität wartet noch auf die Wiederherstellung. Starte die App neu, um es erneut zu versuchen, oder lösche die Identitätsdaten, um neu zu beginnen.';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageSystemDefault => 'Systemsprache';

  @override
  String get languageSaveFailed => 'Die Spracheinstellung konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String learnLessonOf(int lesson, int total) {
    return 'Lektion $lesson von $total';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$correct von $total richtig';
  }

  @override
  String learnRoundOf(int round) {
    return 'Runde $round';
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
      other: '$count Zeichen gesendet',
      one: '$count Zeichen gesendet',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target überhört';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target als $answered gehört';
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
      other: '$count Zeichen',
      one: '$count Zeichen',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Einträge',
      one: '$count Eintrag',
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
    return 'Übersprungen (kein Morsecode): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Koch-Reihenfolge: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return 'Geschätzt $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox-ID in die Zwischenablage kopiert';

  @override
  String get accountShowQr => 'QR-Code anzeigen';

  @override
  String get accountToxId => 'Tox-ID';

  @override
  String get accountDisplayName => 'Anzeigename';

  @override
  String get accountDisplayNameHint => 'Dein Rufzeichen oder Spitzname';

  @override
  String get accountDisplayNameRequired => 'Gib einen Anzeigenamen ein';

  @override
  String get accountStatusMessage => 'Statusnachricht';

  @override
  String get accountPassword => 'Passwort';

  @override
  String get accountPasswordOptional => 'Passwort (optional)';

  @override
  String get accountConfirmPassword => 'Passwort bestätigen';

  @override
  String get accountPasswordsDoNotMatch => 'Passwörter stimmen nicht überein';

  @override
  String get accountShowPassword => 'Passwort anzeigen';

  @override
  String get accountHidePassword => 'Passwort verbergen';

  @override
  String get accountStrengthWeak => 'Schwach: Verwende mindestens 8 Zeichen';

  @override
  String get accountStrengthFair => 'Mittel: Besser sind mindestens 12 Zeichen verschiedener Arten';

  @override
  String get accountStrengthStrong => 'Stark';

  @override
  String get accountStartupInspecting => 'Deine Identität wird geprüft…';

  @override
  String get accountStartupOpening => 'Deine Identität wird geöffnet…';

  @override
  String get accountStartupFailedTitle => 'Start fehlgeschlagen';

  @override
  String get accountStartupFailedBody => 'DitMesh konnte deine Identität nicht lesen. Es wurde nichts geändert; versuche es erneut.';

  @override
  String get accountConnectionTapToReconnect => 'Tippen, um die Verbindung wiederherzustellen';

  @override
  String get accountWelcomeTitle => 'Deine Identität ist auf diesem Gerät gespeichert';

  @override
  String get accountWelcomeIntro => 'DitMesh nutzt das Peer-to-Peer-Netz Tox. Keine Registrierung erforderlich. Deine Identität ist ein lokal gespeichertes Schlüsselpaar.';

  @override
  String get accountWelcomePointNoServer => 'Kein zentraler Nachrichtenserver, keine Telefonnummer und keine E-Mail nötig. Gefunkt wird direkt in Morsecode.';

  @override
  String get accountWelcomePointTraining => 'Chatte einzeln oder in Gruppen mit Morsecode, einer Handtaste oder iambischen Paddles.';

  @override
  String get accountWelcomePointBackup => 'Niemand kann deine Identität für dich wiederherstellen. Sichere sie direkt nach dem Erstellen, sonst geht sie mit dem Gerät verloren.';

  @override
  String get accountCreateIdentity => 'Identität erstellen';

  @override
  String get accountRestoreFromBackup => 'Aus Sicherung wiederherstellen';

  @override
  String get accountCreateTitle => 'Deine Identität erstellen';

  @override
  String get accountCreateBody => 'Wähle einen Namen, den andere sehen. Ein Passwort verschlüsselt die Identitätsdatei auf diesem Gerät; lass das Feld leer, wenn du die App ohne Passwort öffnen möchtest.';

  @override
  String get accountCreateButton => 'Erstellen';

  @override
  String get accountCreating => 'Wird erstellt…';

  @override
  String get accountBackupTitle => 'Sichere jetzt deine Identität';

  @override
  String get accountBackupBody => 'Gehen die Daten dieses Geräts verloren und fehlt eine verwendbare Sicherung, lässt sich diese Identität nicht wiederherstellen. Bewahre Sicherungsdatei und Passphrase auf.';

  @override
  String get accountBackupWhatIsInside => 'Die Sicherungsdatei enthält deinen mit dem Passwort verschlüsselten Identitätsschlüssel und deinen Lernfortschritt. Bewahre sie an einem sicheren Ort außerhalb dieses Geräts auf.';

  @override
  String get accountBackupWhatIsInsidePlain => 'Die Sicherungsdatei enthält deinen Identitätsschlüssel unverschlüsselt sowie deinen Lernfortschritt. Wer die Datei bekommt, kann deine Identität benutzen: Lege zuerst ein Passwort fest, wenn der Schlüssel verschlüsselt sein soll, und bewahre die Datei sicher auf.';

  @override
  String get accountPasswordScope => 'Dein Passwort verschlüsselt deinen Identitätsschlüssel. Der Nachrichtenverlauf bleibt auf dem Datenträger unverschlüsselt; eine Geräteverschlüsselung kann ihn schützen.';

  @override
  String get accountSectionNotifications => 'Benachrichtigungen';

  @override
  String get accountNotificationsSystemManaged => 'Dein Gerät verwaltet die Benachrichtigungsberechtigungen.';

  @override
  String get accountNotificationsEnable => 'Benachrichtigungen anzeigen';

  @override
  String get accountNotificationsEnableSubtitle => 'Neue Nachrichten, Freundschaftsanfragen und Gruppeneinladungen';

  @override
  String get accountNotificationsContent => 'Nachrichteninhalt anzeigen';

  @override
  String get accountNotificationsContentSubtitle => 'Aus: Nachrichtenhinweise verbergen Gesprächsnamen, Absender, Text und Morsecode. Die Sperrbildschirmvorschau wird vom System gesteuert.';

  @override
  String get accountNotificationsAllow => 'Benachrichtigungen erlauben';

  @override
  String get accountNotificationsAllowSubtitle => 'Das System um Erlaubnis bitten';

  @override
  String get accountNotificationsBlocked => 'In den Systemeinstellungen blockiert';

  @override
  String get accountNotificationsBlockedSubtitle => 'Öffne unter Android Einstellungen → Apps → DitMesh → Benachrichtigungen und aktiviere Nachrichtenbenachrichtigungen.';

  @override
  String get accountNotificationsDenied => 'Benachrichtigungen für DitMesh sind in den Systemeinstellungen ausgeschaltet.';

  @override
  String get accountBackupSaveFile => 'Sicherungsdatei speichern';

  @override
  String get accountBackupShareFile => 'Sicherungsdatei teilen';

  @override
  String get accountBackupSaved => 'Sicherung gespeichert. Suche die .mcqbackup-Datei am gewählten Speicherort.';

  @override
  String get accountBackupNotSaved => 'Dieser Speichervorgang wurde abgebrochen. Du kannst erneut exportieren.';

  @override
  String get accountBackupShareReturned => 'Das Freigabemenü wurde geöffnet. Suchen Sie die .mcqbackup-Datei im gewählten Ordner oder in der Empfänger-App.';

  @override
  String get accountBackupFailed => 'Sicherung konnte nicht geschrieben werden';

  @override
  String get accountBackupAcknowledge => 'Mir ist bewusst, dass ich meine Identität bei einem Datenverlust ohne Sicherung nicht wiederherstellen kann.';

  @override
  String get accountBackupContinue => 'Weiter zu DitMesh';

  @override
  String get accountBackupShowQrHint => 'Über deine Tox-ID können dich Freunde hinzufügen. Teile sie als Text oder QR-Code.';

  @override
  String get accountRestoreTitle => 'Aus Sicherung wiederherstellen';

  @override
  String get accountRestoreBody => 'Wähle eine aus DitMesh exportierte Sicherungsdatei. War die Identität mit einem Passwort geschützt, benötigst du es hier.';

  @override
  String get accountRestoreChooseFile => 'Sicherungsdatei wählen';

  @override
  String get accountRestoreNoFile => 'Wähle zuerst eine Sicherungsdatei';

  @override
  String get accountRestoreButton => 'Wiederherstellen';

  @override
  String get accountRestoring => 'Wird wiederhergestellt…';

  @override
  String get accountRestoreInvalidFile => 'Diese Datei ist keine DitMesh-Sicherung.';

  @override
  String get accountRestoreReplacesWarning => 'Die Wiederherstellung ersetzt die aktuelle Identität auf diesem Gerät.';

  @override
  String get accountUnlockTitle => 'Deine Identität entsperren';

  @override
  String get accountUnlockBody => 'Deine Identitätsdatei ist verschlüsselt. Gib das Passwort ein, um fortzufahren.';

  @override
  String get accountUnlockButton => 'Entsperren';

  @override
  String get accountUnlocking => 'Wird entsperrt…';

  @override
  String get accountUnlockRestoreInstead => 'Stattdessen aus Sicherung wiederherstellen';

  @override
  String get accountMeNoIdentity => 'Keine Identität geladen';

  @override
  String get accountSectionAccount => 'Konto';

  @override
  String get accountSectionTraining => 'Training';

  @override
  String get accountSectionAbout => 'Über';

  @override
  String get meNoteBackgroundTitle => 'Empfang auf dem Smartphone';

  @override
  String get meNoteBackgroundBody => 'DitMesh ist Peer-to-Peer und hat keinen Push-Server: Lass die App geöffnet, um Nachrichten zu empfangen. Im Hintergrund pausiert dein Smartphone DitMesh bald; Nachrichten an dich können beim Absender dann schon als gesendet erscheinen und kommen an, sobald du DitMesh wieder öffnest.';

  @override
  String get meNoteScreenReaderTitle => 'Screenreader und Morsetaste';

  @override
  String get meNoteScreenReaderBody => 'Mit einem Screenreader lassen sich Punkte und Striche nicht über die Haltedauer der Handtaste geben. Nutze im Chat stattdessen die Aktionen PUNKT und STRICH der Taste, löse ein Paddle einmal pro Element aus oder gib mit einer physischen Tastatur.';

  @override
  String get accountSectionDanger => 'Gefahrenbereich';

  @override
  String get accountEditProfile => 'Profil bearbeiten';

  @override
  String get accountEditProfileBody => 'Wird deinen Kontakten im Tox-Netzwerk angezeigt.';

  @override
  String get accountSetPassword => 'Passwort festlegen';

  @override
  String get accountChangePassword => 'Passwort ändern';

  @override
  String get accountRemovePassword => 'Passwort entfernen';

  @override
  String get accountCurrentPassword => 'Aktuelles Passwort';

  @override
  String get accountNewPassword => 'Neues Passwort';

  @override
  String get accountPasswordUpdated => 'Passwort aktualisiert';

  @override
  String get accountPasswordRemoved => 'Passwort entfernt';

  @override
  String get accountProfileUpdated => 'Profil aktualisiert';

  @override
  String get accountExportBackup => 'Sicherung exportieren';

  @override
  String get accountExportBackupSubtitle => 'Identität und Lernfortschritt in einer Datei speichern';

  @override
  String get accountTrainingDefaults => 'Standardwerte für Wiedergabe und Training';

  @override
  String get accountTrainingDefaultsSubtitle => 'Geschwindigkeit, Tonhöhe, Farnsworth-Abstände';

  @override
  String get accountAboutLicence => 'Lizenz';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => 'Quellcode';

  @override
  String get accountAboutSourceCopied => 'Quellcode-Link kopiert';

  @override
  String get accountAboutBackend => 'Backend';

  @override
  String get screenshotDemoBackend => 'Demositzung mit simuliertem Netzwerkstatus';

  @override
  String get accountDeleteIdentity => 'Identität löschen';

  @override
  String get accountDeleteIdentitySubtitle => 'Diese Identität, den Verlauf und Fortschritt von diesem Gerät löschen';

  @override
  String get accountDeleteDialogTitle => 'Diese Identität löschen?';

  @override
  String get accountDeleteDialogBody => 'Dadurch werden deine Identität, dein Chatverlauf und dein Lernfortschritt von diesem Gerät gelöscht. Ohne Sicherung ist keine Wiederherstellung möglich. Gib zur Bestätigung DELETE ein.';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => 'DELETE eingeben';

  @override
  String get accountDeleteButton => 'Löschen';

  @override
  String get accountRecoveryPendingDiscard => 'Wartende Identität verwerfen und neu beginnen';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return 'Sicherungsdatei ausgewählt ($bytes Bytes)';
  }

  @override
  String get chatSearchConversations => 'Gespräche durchsuchen';

  @override
  String get chatNoConversations => 'Noch keine Gespräche';

  @override
  String get chatNoSearchResults => 'Keine passenden Gespräche';

  @override
  String get chatPin => 'Anheften';

  @override
  String get chatUnpin => 'Lösen';

  @override
  String get chatMarkRead => 'Als gelesen markieren';

  @override
  String get chatDelete => 'Löschen';

  @override
  String get chatDeleteConversationTitle => 'Gespräch löschen?';

  @override
  String get chatDeleteConversationBody => 'Der lokale Verlauf dieses Gesprächs wird gelöscht. Tox speichert keine Kopie.';

  @override
  String get chatDraftPrefix => 'Entwurf: ';

  @override
  String get chatSelectConversation => 'Wähle ein Gespräch';

  @override
  String get chatContacts => 'Kontakte';

  @override
  String get chatNoMessages => 'Noch keine Nachrichten – sende CQ zum Starten.';

  @override
  String get chatTrainingMode => 'Trainingsmodus';

  @override
  String get chatTrainingModeOn => 'Trainingsmodus an: Text verborgen';

  @override
  String get chatTrainingModeOff => 'Trainingsmodus aus';

  @override
  String get chatAutoPlay => 'Empfangene Morsezeichen automatisch abspielen';

  @override
  String get chatAutoPlayOn => 'Automatische Wiedergabe an: neue Nachrichten werden beim Eintreffen abgespielt';

  @override
  String get chatAutoPlayOff => 'Automatische Wiedergabe aus';

  @override
  String get chatReveal => 'Einblenden';

  @override
  String get chatHiddenText => 'Erst hören, dann einblenden';

  @override
  String get chatPlay => 'Morse abspielen';

  @override
  String get chatStop => 'Stoppen';

  @override
  String get chatPlaybackSettings => 'Wiedergabeeinstellungen';

  @override
  String get chatCharacterSpeed => 'Zeichengeschwindigkeit';

  @override
  String get chatFarnsworthSpeed => 'Farnsworth-Geschwindigkeit';

  @override
  String get chatTone => 'Tonhöhe';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => 'Mitglieder';

  @override
  String get chatLeaveGroup => 'Gruppe verlassen';

  @override
  String get chatLeaveGroupTitle => 'Diese Gruppe verlassen?';

  @override
  String get chatLeaveGroupBody => 'Du empfängst keine Nachrichten mehr. Mit der Chat-ID kannst du später wieder beitreten.';

  @override
  String get chatLeave => 'Verlassen';

  @override
  String get chatConferenceNote => 'Klassische Konferenz: Morse-Tastdaten (v2) sind hier nicht verfügbar. Textnachrichten funktionieren weiterhin.';

  @override
  String get chatClearHistory => 'Verlauf löschen';

  @override
  String get chatModeStraightKey => 'Handtaste';

  @override
  String get chatModePaddles => 'Paddles';

  @override
  String get chatKeyMessage => 'Nachricht morsen';

  @override
  String get chatSend => 'Senden';

  @override
  String get chatTooLong => 'Zu lang für eine einzelne Tox-Nachricht';

  @override
  String get chatKeyHint => 'Auf der Taste morsen oder die Leertaste drücken';

  @override
  String get chatPaddleHint => 'Tippe auf die Paddles oder halte Ctrl gedrückt (links Punkt, rechts Strich)';

  @override
  String get chatDeleteLast => 'Letztes Zeichen löschen';

  @override
  String get chatNoFriends => 'Noch keine Freunde. Füge jemanden über die Tox-ID hinzu.';

  @override
  String get chatNoRequests => 'Keine offenen Anfragen';

  @override
  String get chatAddFriend => 'Freund hinzufügen';

  @override
  String get chatMyToxId => 'Meine Tox-ID';

  @override
  String get chatToxIdLabel => 'Tox-ID (76 Hexadezimalzeichen)';

  @override
  String get chatRequestPublicKey => 'Öffentlicher Schlüssel der Anfrage (64 Hex-Zeichen)';

  @override
  String get chatToxIdInvalid => 'Die Tox-ID muss genau 76 Hexadezimalzeichen lang sein';

  @override
  String get chatToxIdOwn => 'Das ist deine eigene Tox-ID';

  @override
  String get chatToxIdAlreadyFriend => 'Bereits in deiner Freundesliste';

  @override
  String get chatRequestMessage => 'Nachricht';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => 'Anfrage senden';

  @override
  String get chatRequestSent => 'Freundschaftsanfrage gesendet';

  @override
  String get chatScanQr => 'QR-Code scannen';

  @override
  String get chatScanQrDesktopHint => 'Auf dieser Plattform ist das Scannen mit der Kamera nicht verfügbar. Füge eine Tox-ID ein.';

  @override
  String get chatScanQrManualHint => 'Die Kamera ist nicht verfügbar. Füge die vollständige Tox-ID ein oder versuche erneut zu scannen.';

  @override
  String get chatScanQrTitle => 'Tox-ID scannen';

  @override
  String get chatScanQrNotToxId => 'Dieser QR-Code ist keine Tox-ID';

  @override
  String get chatAccept => 'Annehmen';

  @override
  String get chatReject => 'Ablehnen';

  @override
  String get chatCopied => 'In die Zwischenablage kopiert';

  @override
  String get chatNoIdentity => 'Keine Identität geladen';

  @override
  String get chatRemoveFriend => 'Freund entfernen';

  @override
  String get chatRemoveFriendTitle => 'Diesen Freund entfernen?';

  @override
  String get chatRemoveFriendBody => 'Diese Person kann dir danach keine Nachrichten mehr senden.';

  @override
  String get chatRemove => 'Entfernen';

  @override
  String get chatNoGroups => 'Noch keine Gruppen. Erstelle eine oder tritt über eine Chat-ID bei.';

  @override
  String get chatCreateGroup => 'Gruppe erstellen';

  @override
  String get chatJoinGroup => 'Gruppe beitreten';

  @override
  String get chatGroupName => 'Gruppenname';

  @override
  String get chatGroupNameRequired => 'Gib der Gruppe einen Namen';

  @override
  String get chatAdvanced => 'Erweitert';

  @override
  String get chatLegacyConference => 'Klassische Konferenz (ältere Clients)';

  @override
  String get chatLegacyConferenceHint => 'Nicht empfohlen: keine dauerhafte Chat-ID, keine Morse-Metadaten.';

  @override
  String get chatCreate => 'Erstellen';

  @override
  String get chatChatIdLabel => 'Chat-ID (64 Hexadezimalzeichen)';

  @override
  String get chatChatIdInvalid => 'Die Chat-ID muss genau 64 Hexadezimalzeichen lang sein';

  @override
  String get chatPassword => 'Passwort (optional)';

  @override
  String get chatJoin => 'Beitreten';

  @override
  String get chatJoinRequested => 'Beitritt läuft – die Gruppe erscheint, sobald ein Teilnehmer gefunden wurde.';

  @override
  String get chatConferenceBadge => 'Konferenz';

  @override
  String get chatCopyChatId => 'Chat-ID kopieren';

  @override
  String get learnContinueLesson => 'Lektion fortsetzen';

  @override
  String get learnSettings => 'Trainingseinstellungen';

  @override
  String get learnIdentityRequired => 'Erstelle oder entsperre deine Identität, um mit dem Training zu beginnen. Dein Fortschritt wird mit der Identität gespeichert und mit deiner Sicherung übertragen.';

  @override
  String get learnProgressSaveFailed => 'Fortschritt konnte nicht gespeichert werden. Das Ergebnis zählt, solange DitMesh geöffnet bleibt.';

  @override
  String get toolsTitle => 'Funkwerkzeuge';

  @override
  String get toolsGridTitle => 'Locator';

  @override
  String get toolsGridHint => 'Locator aus Koordinaten, Entfernung und Antennenrichtung';

  @override
  String get toolsBandsTitle => 'Bänder und Antennen';

  @override
  String get toolsBandsHint => 'Band einer Frequenz, Wellenlänge und Dipollänge';

  @override
  String get toolsSpeedTitle => 'CW-Geschwindigkeit';

  @override
  String get toolsSpeedHint => 'WPM in Punktlänge, Pausen und Zeichen pro Minute umrechnen';

  @override
  String get toolsRstTitle => 'RST-Rapport';

  @override
  String get toolsRstHint => 'Signalrapport erstellen und die Bedeutung jeder Ziffer ansehen';

  @override
  String get toolsClockTitle => 'UTC-Uhr';

  @override
  String get toolsClockHint => 'UTC-Zeit fürs Logbuch neben deiner Ortszeit';

  @override
  String get toolsGridFromCoordinates => 'Aus Koordinaten';

  @override
  String get toolsGridLatitude => 'Breitengrad';

  @override
  String get toolsGridLongitude => 'Längengrad';

  @override
  String get toolsGridCoordinatesHelp => 'Dezimalgrad; Süden und Westen sind negativ';

  @override
  String get toolsGridInvalidCoordinates => 'Breitengrad −90 bis 90, Längengrad −180 bis 180';

  @override
  String get toolsGridLocator => 'Locator';

  @override
  String get toolsGridDistanceSection => 'Entfernung und Richtung';

  @override
  String get toolsGridMine => 'Mein Locator';

  @override
  String get toolsGridTheirs => 'Locator der Gegenstation';

  @override
  String get toolsGridInvalidLocator => '2, 4, 6 oder 8 Zeichen, z. B. OM89ex';

  @override
  String get toolsGridCenter => 'Feldmitte';

  @override
  String get toolsGridDistance => 'Entfernung';

  @override
  String get toolsGridShortPath => 'Kurzweg-Richtung';

  @override
  String get toolsGridLongPath => 'Langweg-Richtung';

  @override
  String get toolsBandsFrequency => 'Frequenz (MHz)';

  @override
  String get toolsBandsInvalidFrequency => 'Gib eine Frequenz größer als 0 ein';

  @override
  String toolsBandsRegionLabel(int number) {
    return 'Region $number';
  }

  @override
  String get toolsBandsRegionHelp => '1: Europa, Afrika, Naher Osten – 2: Amerika – 3: Asien-Pazifik';

  @override
  String toolsBandsInBand(String band) {
    return 'Im Amateurband $band';
  }

  @override
  String get toolsBandsOutOfBand => 'Außerhalb der Amateurbänder';

  @override
  String get toolsBandsWavelength => 'Wellenlänge';

  @override
  String get toolsBandsDipole => 'Halbwellendipol (gesamt)';

  @override
  String get toolsBandsQuarterWave => 'Viertelwellenstrahler';

  @override
  String get toolsBandsAntennaNote => 'Längen mit Verkürzungsfaktor 0,95; auf Resonanz kürzen.';

  @override
  String get toolsBandsTable => 'Bandgrenzen';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'ITU-Zuweisungen. Deine Lizenz und der nationale Bandplan können enger sein.';

  @override
  String get toolsSpeedCharacter => 'Zeichengeschwindigkeit';

  @override
  String get toolsSpeedFarnsworth => 'Farnsworth-Abstände';

  @override
  String get toolsSpeedOverall => 'Gesamtgeschwindigkeit';

  @override
  String get toolsSpeedDit => 'Punkt';

  @override
  String get toolsSpeedDah => 'Strich';

  @override
  String get toolsSpeedCharGap => 'Zeichenpause';

  @override
  String get toolsSpeedWordGap => 'Wortpause';

  @override
  String get toolsSpeedCpm => 'Zeichen pro Minute';

  @override
  String get toolsSpeedParis => 'Ein PARIS-Wort';

  @override
  String get toolsRstReadability => 'Lesbarkeit (R)';

  @override
  String get toolsRstStrength => 'Signalstärke (S)';

  @override
  String get toolsRstTone => 'Tonqualität (T)';

  @override
  String get toolsRstReport => 'Rapport';

  @override
  String get toolsRstCut => 'Contest-Form';

  @override
  String get toolsRstPhone => 'Sprechfunk (ohne T)';

  @override
  String get toolsRstR1 => 'Nicht lesbar';

  @override
  String get toolsRstR2 => 'Kaum lesbar, einzelne Wörter';

  @override
  String get toolsRstR3 => 'Nur mit großer Mühe lesbar';

  @override
  String get toolsRstR4 => 'Fast mühelos lesbar';

  @override
  String get toolsRstR5 => 'Einwandfrei lesbar';

  @override
  String get toolsRstS1 => 'Schwach, kaum wahrnehmbar';

  @override
  String get toolsRstS2 => 'Sehr schwach';

  @override
  String get toolsRstS3 => 'Schwach';

  @override
  String get toolsRstS4 => 'Mäßig';

  @override
  String get toolsRstS5 => 'Ziemlich gut';

  @override
  String get toolsRstS6 => 'Gut';

  @override
  String get toolsRstS7 => 'Mäßig stark';

  @override
  String get toolsRstS8 => 'Stark';

  @override
  String get toolsRstS9 => 'Äußerst stark';

  @override
  String get toolsRstT1 => 'Sehr rau und breit, roher Wechselstromton';

  @override
  String get toolsRstT2 => 'Sehr rauer Wechselstromton, scharf und breit';

  @override
  String get toolsRstT3 => 'Rau, gleichgerichtet, aber ungefiltert';

  @override
  String get toolsRstT4 => 'Rau, mit geringer Filterung';

  @override
  String get toolsRstT5 => 'Gefiltert, aber stark durch Restwelligkeit moduliert';

  @override
  String get toolsRstT6 => 'Gefiltert, mit deutlicher Restwelligkeit';

  @override
  String get toolsRstT7 => 'Fast rein, mit geringer Restwelligkeit';

  @override
  String get toolsRstT8 => 'Nahezu perfekt, mit geringer Modulation';

  @override
  String get toolsRstT9 => 'Reiner Ton, ohne Restwelligkeit';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => 'Ortszeit';

  @override
  String get toolsClockNote => 'Logbücher und QSL-Karten verwenden UTC.';

  @override
  String get toolsPowerTitle => 'Leistung & dB';

  @override
  String get toolsPowerHint => 'Watt in dBm, dB in Verhältnis, S-Meter-Entsprechung';

  @override
  String get toolsPowerSection => 'Leistungspegel';

  @override
  String get toolsPowerValue => 'Leistung';

  @override
  String get toolsPowerInvalid => 'Gib eine Leistung über 0 ein';

  @override
  String get toolsPowerLevel => 'Pegel';

  @override
  String get toolsPowerSMeterHf => 'S-Meter unter 30 MHz';

  @override
  String get toolsPowerSMeterVhf => 'S-Meter über 30 MHz';

  @override
  String get toolsPowerSMeterNote => 'Skala der IARU-Region 1: S9 ist -73 dBm auf Kurzwelle und -93 dBm auf UKW, eine S-Stufe sind 6 dB.';

  @override
  String get toolsPowerRatioSection => 'Dezibel in Verhältnis';

  @override
  String get toolsPowerDb => 'Gewinn oder Verlust (dB)';

  @override
  String get toolsPowerRatio => 'Leistungsverhältnis';

  @override
  String get toolsPowerVoltageRatio => 'Spannungsverhältnis';

  @override
  String get toolsPowerSUnits => 'S-Stufen';

  @override
  String get toolsPowerDbNote => 'Doppelte Leistung sind +3 dB, zehnfache +10 dB. Eine S-Stufe sind 6 dB, also bringen 10 dB mehr Leistung auf der Gegenseite keine zwei S-Stufen.';

  @override
  String get toolsSwrTitle => 'SWR';

  @override
  String get toolsSwrHint => 'Stehwellenverhältnis aus Leistungsanzeige oder Impedanz, Rückflussdämpfung';

  @override
  String get toolsSwrFromPower => 'Aus vor- und rücklaufender Leistung';

  @override
  String get toolsSwrForward => 'Vorlaufende Leistung (W)';

  @override
  String get toolsSwrReflected => 'Rücklaufende Leistung (W)';

  @override
  String get toolsSwrInvalidPower => 'Die vorlaufende Leistung muss über 0 liegen, die rücklaufende zwischen 0 und der vorlaufenden';

  @override
  String get toolsSwrRatio => 'SWR';

  @override
  String get toolsSwrReturnLoss => 'Rückflussdämpfung';

  @override
  String get toolsSwrReflectedShare => 'Reflektierte Leistung';

  @override
  String get toolsSwrMismatchLoss => 'Fehlanpassungsverlust';

  @override
  String get toolsSwrCoefficient => 'Reflexionsfaktor';

  @override
  String get toolsSwrFromImpedance => 'Aus der Lastimpedanz';

  @override
  String get toolsSwrResistance => 'Widerstand R (Ω)';

  @override
  String get toolsSwrReactance => 'Blindwiderstand X (Ω)';

  @override
  String get toolsSwrReference => 'Leitungsimpedanz Z₀ (Ω)';

  @override
  String get toolsSwrInvalidImpedance => 'Der Widerstand muss mindestens 0 sein, die Leitungsimpedanz über 0';

  @override
  String get toolsSwrNote => 'Unter 1,5:1 ist ausgezeichnet, 2:1 ist für die meisten Geräte in Ordnung; viele Transceiver regeln über 3:1 die Leistung zurück.';

  @override
  String get toolsSunTitle => 'Sonnenaufgang & Grayline';

  @override
  String get toolsSunHint => 'Sonnenaufgang, Sonnenhöchststand und -untergang in UTC für deinen Locator und den der Gegenstation';

  @override
  String get toolsSunDate => 'Heute (UTC)';

  @override
  String get toolsSunSunrise => 'Sonnenaufgang';

  @override
  String get toolsSunNoon => 'Sonnenhöchststand';

  @override
  String get toolsSunSunset => 'Sonnenuntergang';

  @override
  String get toolsSunDayLength => 'Tageslänge';

  @override
  String get toolsSunPolarDay => 'Die Sonne geht heute nicht unter';

  @override
  String get toolsSunPolarNight => 'Die Sonne geht heute nicht auf';

  @override
  String get toolsSunNote => 'Grayline: etwa eine halbe Stunde um Sonnenauf- und -untergang öffnen die unteren Bänder entlang der Tag-Nacht-Grenze. Vergleiche beide Enden der Strecke.';

  @override
  String get toolsBeaconsTitle => 'NCDXF-Baken';

  @override
  String get toolsBeaconsHint => 'Welche IARU-Bake gerade auf 20 bis 10 m sendet und wo sie steht';

  @override
  String get toolsBeaconsOnAir => 'Jetzt auf Sendung';

  @override
  String get toolsBeaconsSlotRemaining => 'Zeitfenster endet in';

  @override
  String get toolsBeaconsLocatorHelp => 'Gib deinen Locator ein, um Richtung und Entfernung zu jeder Bake zu sehen.';

  @override
  String get toolsBeaconsSchedule => 'Alle Baken';

  @override
  String get toolsBeaconsOnAirNow => 'Auf Sendung';

  @override
  String toolsBeaconsNextIn(String time) {
    return 'Wieder auf 20 m in $time';
  }

  @override
  String get toolsBeaconsNote => 'Jede Bake sendet ihr Rufzeichen in CW mit 22 WPM, dann je einen Sekundenstrich mit 100 W, 10 W, 1 W und 0,1 W, und wechselt alle 10 Sekunden ein Band höher; ein Zyklus dauert 3 Minuten. Der Zeitplan folgt der Uhr dieses Geräts.';

  @override
  String get toolsBeaconsPlace4u1un => 'Vereinte Nationen, New York';

  @override
  String get toolsBeaconsPlaceVe8at => 'Inuvik, Nordwest-Territorien, Kanada';

  @override
  String get toolsBeaconsPlaceW6wx => 'Mt Umunhum, Kalifornien';

  @override
  String get toolsBeaconsPlaceKh6rs => 'Maui, Hawaii';

  @override
  String get toolsBeaconsPlaceZl6b => 'Masterton, Neuseeland';

  @override
  String get toolsBeaconsPlaceVk6rbp => 'Rolystone, Westaustralien';

  @override
  String get toolsBeaconsPlaceJa2igy => 'Mt Asama, Japan';

  @override
  String get toolsBeaconsPlaceRr9o => 'Nowosibirsk, Russland';

  @override
  String get toolsBeaconsPlaceVr2b => 'Hongkong';

  @override
  String get toolsBeaconsPlace4s7b => 'Colombo, Sri Lanka';

  @override
  String get toolsBeaconsPlaceZs6dn => 'Pretoria, Südafrika';

  @override
  String get toolsBeaconsPlace5z4b => 'Kikuyu, Kenia';

  @override
  String get toolsBeaconsPlace4x6tu => 'Tel Aviv, Israel';

  @override
  String get toolsBeaconsPlaceOh2b => 'Lohja, Finnland';

  @override
  String get toolsBeaconsPlaceCs3b => 'Madeira, Portugal';

  @override
  String get toolsBeaconsPlaceLu4aa => 'Buenos Aires, Argentinien';

  @override
  String get toolsBeaconsPlaceOa4b => 'Lima, Peru';

  @override
  String get toolsBeaconsPlaceYv5b => 'Caracas, Venezuela';

  @override
  String get toolsFeedlineTitle => 'Kabeldämpfung';

  @override
  String get toolsFeedlineHint => 'Dämpfung einer Koaxstrecke, SWR am Funkgerät, Stub-Längen';

  @override
  String get toolsFeedlineCable => 'Kabel';

  @override
  String get toolsFeedlineLength => 'Länge (m)';

  @override
  String get toolsFeedlineFrequency => 'Frequenz (MHz)';

  @override
  String get toolsFeedlineSwr => 'SWR an der Antenne';

  @override
  String get toolsFeedlinePower => 'Leistung in die Leitung (W)';

  @override
  String get toolsFeedlineInvalid => 'Länge mindestens 0, Frequenz und Leistung über 0, SWR mindestens 1';

  @override
  String get toolsFeedlineMatchedLoss => 'Dämpfung bei Anpassung';

  @override
  String get toolsFeedlineTotalLoss => 'Dämpfung bei diesem SWR';

  @override
  String get toolsFeedlineSwrAtRadio => 'SWR am Funkgerät';

  @override
  String get toolsFeedlinePowerAtAntenna => 'Leistung an der Antenne';

  @override
  String get toolsFeedlineElectricalLength => 'Elektrische Länge';

  @override
  String get toolsFeedlineSections => 'Leitungsabschnitte bei dieser Frequenz';

  @override
  String get toolsFeedlineImpedance => 'Impedanz';

  @override
  String get toolsFeedlineVelocityFactor => 'Verkürzungsfaktor';

  @override
  String get toolsFeedlineQuarterWave => 'Viertelwelle (λ/4)';

  @override
  String get toolsFeedlineHalfWave => 'Halbwelle (λ/2)';

  @override
  String get toolsFeedlineNote => 'Nenn-Dämpfungswerte: echte Kabel, Stecker und Alterung kommen hinzu. Die Dämpfung mit SWR berücksichtigt die zusätzlichen Wege der reflektierten Leistung auf der Leitung.';

  @override
  String get toolsLinkTitle => 'Linkbudget';

  @override
  String get toolsLinkHint => 'Funkhorizont, Freiraumdämpfung und Signal am anderen Ende';

  @override
  String get toolsLinkHorizonSection => 'Funkhorizont';

  @override
  String get toolsLinkHeightA => 'Deine Antennenhöhe (m)';

  @override
  String get toolsLinkHeightB => 'Antennenhöhe der Gegenstation (m)';

  @override
  String get toolsLinkInvalidHeight => 'Höhen mindestens 0';

  @override
  String get toolsLinkHorizonA => 'Dein Horizont';

  @override
  String get toolsLinkHorizonB => 'Horizont der Gegenstation';

  @override
  String get toolsLinkLineOfSight => 'Sichtverbindungsreichweite';

  @override
  String get toolsLinkPathSection => 'Strecke';

  @override
  String get toolsLinkPower => 'Sendeleistung (W)';

  @override
  String get toolsLinkTxLoss => 'Kabeldämpfung (dB)';

  @override
  String get toolsLinkTxGain => 'Dein Antennengewinn (dBi)';

  @override
  String get toolsLinkRxGain => 'Antennengewinn der Gegenstation (dBi)';

  @override
  String get toolsLinkFrequency => 'Frequenz (MHz)';

  @override
  String get toolsLinkDistance => 'Entfernung (km)';

  @override
  String get toolsLinkInvalid => 'Leistung, Frequenz und Entfernung über 0; Kabeldämpfung mindestens 0; Gewinne müssen Zahlen sein';

  @override
  String get toolsLinkEirp => 'EIRP';

  @override
  String get toolsLinkErp => 'ERP';

  @override
  String get toolsLinkPathLoss => 'Freiraumdämpfung';

  @override
  String get toolsLinkReceived => 'Signal am anderen Ende';

  @override
  String get toolsLinkReceivedVoltage => 'Spannung am anderen Ende (50 Ω)';

  @override
  String get toolsLinkSMeter => 'S-Meter';

  @override
  String get toolsLinkBeyondHorizon => 'Jenseits des Funkhorizonts für diese Antennenhöhen';

  @override
  String get toolsLinkNote => 'Freiraumwerte: Gelände, Gebäude, Bäume und der Boden fügen Dämpfung hinzu, also der beste Fall. ERP bezieht sich auf einen Dipol, EIRP auf einen isotropen Strahler, 2,15 dB Unterschied.';

  @override
  String get toolsCircuitTitle => 'HF-Schaltungen';

  @override
  String get toolsCircuitHint => 'LC-Resonanz und Blindwiderstand, Dämpfungsglieder, Anpassglieder';

  @override
  String get toolsCircuitResonanceSection => 'Schwingkreis';

  @override
  String get toolsCircuitFrequency => 'Frequenz (MHz)';

  @override
  String get toolsCircuitInductance => 'Induktivität (µH)';

  @override
  String get toolsCircuitCapacitance => 'Kapazität (pF)';

  @override
  String get toolsCircuitInductanceResult => 'Induktivität';

  @override
  String get toolsCircuitCapacitanceResult => 'Kapazität';

  @override
  String get toolsCircuitResonanceHelp => 'Zwei Werte eingeben, der dritte wird berechnet.';

  @override
  String get toolsCircuitInvalid => 'Werte müssen über 0 liegen';

  @override
  String get toolsCircuitResonantFrequency => 'Resonanzfrequenz';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return 'Induktiver Blindwiderstand bei $frequency';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return 'Kapazitiver Blindwiderstand bei $frequency';
  }

  @override
  String get toolsCircuitAttenuatorSection => 'Dämpfungsglied';

  @override
  String get toolsCircuitAttenuation => 'Dämpfung (dB)';

  @override
  String get toolsCircuitImpedance => 'Impedanz (Ω)';

  @override
  String get toolsCircuitPiSeries => 'π: Längswiderstand';

  @override
  String get toolsCircuitPiShunt => 'π: Querwiderstand an jedem Ende';

  @override
  String get toolsCircuitTeeSeries => 'T: Längswiderstand an jedem Ende';

  @override
  String get toolsCircuitTeeShunt => 'T: Querwiderstand';

  @override
  String get toolsCircuitPadSection => 'Anpassglied mit minimaler Dämpfung';

  @override
  String get toolsCircuitPadHigh => 'Höhere Impedanz (Ω)';

  @override
  String get toolsCircuitPadLow => 'Niedrigere Impedanz (Ω)';

  @override
  String get toolsCircuitPadInvalid => 'Beide Impedanzen müssen über 0 und verschieden sein';

  @override
  String get toolsCircuitPadSeries => 'Längswiderstand (hohe Seite)';

  @override
  String get toolsCircuitPadShunt => 'Querwiderstand (niedrige Seite)';

  @override
  String get toolsCircuitPadLoss => 'Dämpfung';

  @override
  String get toolsCircuitNote => 'Die Widerstandswerte sind exakt; wähle die nächsten Normwerte und messe nach. Das Anpassglied ist die geringste Dämpfung, die ein ohmsches Netzwerk zwischen zwei Impedanzen schafft, 5,7 dB für 75 Ω auf 50 Ω.';

  @override
  String get toolsMatchTitle => 'L-Glied-Anpassung';

  @override
  String get toolsMatchHint => 'Spulen- und Kondensatorwerte, die eine Antenne an die Leitung anpassen';

  @override
  String get toolsMatchFrequency => 'Frequenz (MHz)';

  @override
  String get toolsMatchResistance => 'Antennenwiderstand R (Ω)';

  @override
  String get toolsMatchReactance => 'Antennenblindwiderstand X (Ω)';

  @override
  String get toolsMatchReference => 'Leitungsimpedanz Z₀ (Ω)';

  @override
  String get toolsMatchInvalid => 'Frequenz, Widerstand und Leitungsimpedanz über 0; Blindwiderstand muss eine Zahl sein';

  @override
  String get toolsMatchSwrBefore => 'SWR vor der Anpassung';

  @override
  String get toolsMatchAlreadyMatched => 'Bereits angepasst, kein Netzwerk nötig.';

  @override
  String toolsMatchSolution(int index, String kind) {
    return 'Lösung $index · $kind';
  }

  @override
  String get toolsMatchLowPass => 'Tiefpass';

  @override
  String get toolsMatchHighPass => 'Hochpass';

  @override
  String get toolsMatchSeriesAtAntenna => 'In Reihe zur Antenne';

  @override
  String get toolsMatchSeriesAtRadio => 'In Reihe zum Funkgerät';

  @override
  String get toolsMatchShuntAcrossAntenna => 'Parallel zur Antenne';

  @override
  String get toolsMatchShuntAcrossRadio => 'Parallel zum Funkgerät';

  @override
  String get toolsMatchQ => 'Betriebsgüte Q';

  @override
  String get toolsMatchNoElement => 'Hier kein Bauteil nötig';

  @override
  String get toolsMatchNote => 'Verlustfreie Bauteile angenommen. „In Reihe“ liegt zwischen den beiden Seiten, „parallel“ von der Leitung nach Masse. Der Tiefpass dämpft auch Oberwellen; der Hochpass braucht oft kleinere Bauteile.';

  @override
  String get learnReceiveTitle => 'Empfangen';

  @override
  String get learnListen => 'Wird abgespielt';

  @override
  String get learnReady => 'Bereit';

  @override
  String get learnReplay => 'Erneut abspielen';

  @override
  String get learnAnswerHint => 'Gib ein, was du gehört hast';

  @override
  String get learnSubmit => 'Prüfen';

  @override
  String get learnNext => 'Weiter';

  @override
  String get learnFinish => 'Beenden';

  @override
  String get learnDone => 'Fertig';

  @override
  String get learnBackspace => 'Löschen';

  @override
  String get learnSpace => 'Leerzeichen';

  @override
  String get learnSent => 'Gesendet';

  @override
  String get learnYourCopy => 'Deine Mitschrift';

  @override
  String get learnRoundPerfect => 'Fehlerfrei aufgenommen!';

  @override
  String get learnSessionSummary => 'Übungsübersicht';

  @override
  String get learnLessonPassed => 'Lektion bestanden';

  @override
  String get learnLessonNotPassed => 'Bleib dran: 90 % schalten die nächste Lektion frei';

  @override
  String get learnWeakChars => 'Noch üben';

  @override
  String get learnConfusions => 'Verwechselt';

  @override
  String get learnNoFeedbackWarning => 'Ton, Blinken und Vibration sind ausgeschaltet – stattdessen blinkt der Bildschirm.';

  @override
  String get learnStraightKeyLabel => 'TASTE';

  @override
  String get learnDitLabel => 'PUNKT';

  @override
  String get learnDahLabel => 'STRICH';

  @override
  String get learnSettingsTitle => 'Trainingseinstellungen';

  @override
  String get learnCharacterSpeed => 'Zeichengeschwindigkeit';

  @override
  String get learnFarnsworth => 'Farnsworth-Abstände';

  @override
  String get learnFarnsworthHelp => 'Die Zeichen bleiben schnell; die Pausen dazwischen werden auf diese Geschwindigkeit verlängert.';

  @override
  String get learnEffectiveSpeed => 'Effektive Geschwindigkeit';

  @override
  String get learnTone => 'Tonhöhe';

  @override
  String get learnPlaySample => 'Beispiel abspielen';

  @override
  String get learnSessionLength => 'Übungslänge';

  @override
  String get learnFeedback => 'Rückmeldung';

  @override
  String get learnSound => 'Ton';

  @override
  String get learnFlash => 'Bildschirmblinken';

  @override
  String get learnHaptic => 'Vibration';

  @override
  String get referenceReferenceTitle => 'Morse-Nachschlagewerk';

  @override
  String get referenceTranslatorTitle => 'Übersetzer';

  @override
  String get referencePlay => 'Abspielen';

  @override
  String get referenceStop => 'Stoppen';

  @override
  String get referenceClear => 'Leeren';

  @override
  String get referenceClose => 'Schließen';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => 'Zeichen, Verkehrszeichen, Q-Gruppen suchen…';

  @override
  String get referenceClearSearch => 'Suche löschen';

  @override
  String get referenceNoResults => 'Keine passenden Suchergebnisse.';

  @override
  String get referenceCategories => 'Alle Kategorien';

  @override
  String get referenceSectionAlphabet => 'Alphabet';

  @override
  String get referenceSectionPunctuation => 'Satzzeichen';

  @override
  String get referenceSectionProsigns => 'Verkehrszeichen';

  @override
  String get referenceSectionQCodes => 'Q-Gruppen';

  @override
  String get referenceSectionAbbreviations => 'CW-Abkürzungen';

  @override
  String get referenceSectionKoch => 'Koch-Reihenfolge';

  @override
  String get referenceAlphabetHint => 'Wähle eine Karte, um das Zeichen zu hören und die zugehörige Merkhilfe zu sehen, falls vorhanden.';

  @override
  String get referenceKochHint => 'Die Reihenfolge, in der die Koch-Methode Zeichen einführt (LCWO-Abfolge). Beginne mit K und M; füge bei 90 % richtig aufgenommenen Zeichen ein weiteres hinzu.';

  @override
  String get referenceMnemonicTitle => 'Merkhilfe';

  @override
  String get referenceMeaningLabel => 'Bedeutung';

  @override
  String get referencePlaybackSettings => 'Wiedergabeeinstellungen';

  @override
  String get referenceCharacterSpeed => 'Zeichengeschwindigkeit';

  @override
  String get referenceFarnsworth => 'Farnsworth-Abstände';

  @override
  String get referenceFarnsworthHelp => 'Die Zeichen behalten ihre volle Geschwindigkeit; die Pausen werden für die effektive Geschwindigkeit verlängert.';

  @override
  String get referenceEffectiveSpeed => 'Effektive Geschwindigkeit';

  @override
  String get referenceTone => 'Tonhöhe';

  @override
  String get referenceModeTextToMorse => 'Text → Morse';

  @override
  String get referenceModeMorseToText => 'Morse → Text';

  @override
  String get referenceModeKey => 'Morsen';

  @override
  String get referenceTextInputLabel => 'Text';

  @override
  String get referenceTextInputHint => 'Text zum Codieren eingeben…';

  @override
  String get referencePatternOutputLabel => 'Morse';

  @override
  String get referenceCopyPattern => 'Muster kopieren';

  @override
  String get referencePatternCopied => 'Muster kopiert';

  @override
  String get referencePatternInputLabel => 'Morse';

  @override
  String get referencePatternInputHint => 'Gib . und - ein, Leerzeichen zwischen Buchstaben und / zwischen Wörtern';

  @override
  String get referenceTextOutputLabel => 'Text';

  @override
  String get referenceCopyText => 'Text kopieren';

  @override
  String get referenceTextCopied => 'Text kopiert';

  @override
  String get referenceUnknownPatternHelp => 'Muster ohne zugeordnetes Zeichen werden als <pattern> angezeigt.';

  @override
  String get referenceKeypadDit => 'Punkt';

  @override
  String get referenceKeypadDah => 'Strich';

  @override
  String get referenceKeypadCharGap => 'Buchstabenpause';

  @override
  String get referenceKeypadWordGap => 'Wortpause';

  @override
  String get referenceKeypadBackspace => 'Rücktaste';

  @override
  String get referenceKeyHint => 'Halte die Taste gedrückt, um zu senden. Halte auf einer Tastatur die Leertaste gedrückt.';

  @override
  String get referenceKeyLabel => 'TASTE';

  @override
  String get referenceKeyDecodedLabel => 'Decodiert';

  @override
  String get referenceKeyPendingLabel => 'Tastung';

  @override
  String get listenTitle => 'Mithören';

  @override
  String get listenStart => 'Starten';

  @override
  String get listenStop => 'Stoppen';

  @override
  String get listenStarting => 'Mikrofon wird gestartet…';

  @override
  String get listenClear => 'Text löschen';

  @override
  String get listenCopy => 'Text kopieren';

  @override
  String get listenCopied => 'Decodierter Text kopiert';

  @override
  String get listenSettings => 'Mithöreinstellungen';

  @override
  String get listenDecoded => 'Live-Dekodierung';

  @override
  String get listenEmptyHint => 'Richte das Mikrofon auf einen Morseton. Der decodierte Text erscheint hier.';

  @override
  String get listenIdleHint => 'Tippe auf „Starten“, um einen Morseton mitzuhören.';

  @override
  String get listenNotListening => 'Empfang inaktiv';

  @override
  String get listenPending => 'Empfang läuft';

  @override
  String get listenSpeed => 'Geschwindigkeit';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => 'Signal';

  @override
  String get listenToneOn => 'Ton';

  @override
  String get listenTone => 'Tonfrequenz';

  @override
  String get listenToneLocked => 'Ton eingerastet';

  @override
  String get listenToneSearching => 'Wird gesucht';

  @override
  String get listenToneManual => 'Manuell';

  @override
  String get listenAutoTune => 'Automatisch abstimmen';

  @override
  String get listenAutoTuneHelp => 'Folgt dem stärksten Ton zwischen 400 und 1000 Hz. Ziehe am Regler, um stattdessen manuell abzustimmen.';

  @override
  String get listenRetune => 'Automatisch';

  @override
  String get listenBlockSize => 'Analyseblock';

  @override
  String get listenBlockSizeHelp => 'Kleinere Blöcke erfassen Signalflanken genauer, nehmen aber mehr Rauschen auf. 256 Abtastwerte (5,3 ms) eignen sich für 5–40 WPM.';

  @override
  String get listenMinElement => 'Kürzestes Element';

  @override
  String get listenMinElementHelp => 'Kürzere Töne und Pausen werden als Klicks und Aussetzer ignoriert.';

  @override
  String get listenPermissionDenied => 'Der Mikrofonzugriff wurde verweigert. Erlaube ihn in den Systemeinstellungen und versuche es erneut.';

  @override
  String get listenPermissionRetry => 'Erneut versuchen';

  @override
  String get listenStartFailed => 'Das Mikrofon konnte nicht gestartet werden.';

  @override
  String get listenNoInput => 'Kein Mikrofon gefunden. Schließe eines an und versuche es erneut.';

  @override
  String get listenStreamFailed => 'Das Mikrofon wurde unerwartet beendet. Versuche es erneut.';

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
    return '$samples Abtastwerte ($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => 'Das Mithören wurde gestoppt, während die App im Hintergrund war.';

  @override
  String get notificationOpen => 'Öffnen';

  @override
  String get notificationChannelMessages => 'Nachrichten';

  @override
  String get notificationChannelMessagesDescription => 'Neue Morsenachrichten von Freunden und Gruppen';

  @override
  String get notificationChannelFriendRequests => 'Freundschaftsanfragen';

  @override
  String get notificationChannelFriendRequestsDescription => 'Jemand möchte dich als Freund hinzufügen';

  @override
  String get notificationChannelGroupInvites => 'Gruppeneinladungen';

  @override
  String get notificationChannelGroupInvitesDescription => 'Ein Freund hat dich in eine Gruppe eingeladen';

  @override
  String get notificationNewMessage => 'Neue Nachricht';

  @override
  String get notificationFriendRequestTitle => 'Neue Freundschaftsanfrage';

  @override
  String get accountNewPasswordRequired => 'Gib ein neues Passwort ein';

  @override
  String get accountToxIdQrSemantics => 'QR-Code der Tox-ID';

  @override
  String get accountBackupSaveDialogTitle => 'DitMesh-Sicherung speichern';

  @override
  String get accountBackupShareSubject => 'DitMesh-Identitätssicherung';

  @override
  String get accountBackupChooseDialogTitle => 'DitMesh-Sicherung wählen';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Nachrichten',
      one: '$count neue Nachricht',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return 'Freundschaftsanfrage von $name';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name: $message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return 'Einladung zu $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name hat dich eingeladen';
  }

  @override
  String desktopTrayShow(String app) {
    return '$app anzeigen';
  }

  @override
  String desktopTrayHide(String app) {
    return '$app verbergen';
  }

  @override
  String get desktopTraySoundOn => 'Ton an';

  @override
  String get desktopTraySoundOff => 'Ton aus';

  @override
  String desktopTrayQuit(String app) {
    return '$app beenden';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ungelesene Nachrichten',
      one: '$count ungelesene Nachricht',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => 'An';

  @override
  String get listenStateOff => 'Aus';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Bytes übrig',
      one: '$count Byte übrig',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Mitglieder',
      one: '$count Mitglied',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return 'Freunde ($count)';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return 'Freundschaftsanfragen ($count)';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return 'Gruppeneinladungen ($count)';
  }

  @override
  String chatMembersTitleCount(int count) {
    return 'Mitglieder · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return 'Eingeladen von $name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name (Du)';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label: $value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return 'Chinesischer Telegrafencode: $codes';
  }

  @override
  String get referenceTelegraphMainland => 'Festlandchina 1983';

  @override
  String get referenceTelegraphTaiwan => 'Taiwan / HK';

  @override
  String get referenceTelegraphNone => 'Nicht in diesem Codebuch';

  @override
  String get appearanceTitle => 'Darstellung';

  @override
  String get appearanceStyles => 'Oberflächenstil';

  @override
  String get appearanceChoose => 'Stil auswählen, Vorschau ansehen und anwenden';

  @override
  String get appearanceMode => 'Helligkeit';

  @override
  String get appearancePreview => 'Vorschau';

  @override
  String get appearanceApply => 'Stil anwenden';

  @override
  String get appearanceRestore => 'Standardwerte wiederherstellen';

  @override
  String get appearanceApplied => 'Darstellung gespeichert';

  @override
  String get appearanceSaveFailed => 'Darstellung konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get appearanceClassic => 'Messing-Handbuch';

  @override
  String get appearanceWhite => 'Minimalistisches Weiß';

  @override
  String get appearanceRadio => 'Nachtradio';

  @override
  String get appearanceCartoon => 'Lebendiger Comic';

  @override
  String get appearanceLight => 'Hell';

  @override
  String get appearanceDark => 'Dunkel';

  @override
  String get appearanceSubtitle => 'Fünf Stile mit hellem und dunklem Modus';

  @override
  String get chatHistoryConversationHideFailed => 'Der lokale Verlauf wurde gelöscht. Die Unterhaltung konnte nicht ausgeblendet werden.';

  @override
  String get chatHistorySendPending => 'Warte, bis der aktuelle Vorgang abgeschlossen ist, oder brich wartende Nachrichten ab. Versuche es dann erneut.';

  @override
  String get chatClearHistoryBody => 'Den Verlauf dieses Gesprächs auf diesem Gerät löschen? Kopien auf anderen Geräten sind nicht betroffen. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get chatLoadEarlier => 'Ältere Nachrichten laden';

  @override
  String get chatHistoryLoadFailed => 'Ältere Nachrichten konnten nicht geladen werden. Tippe, um es erneut zu versuchen.';

  @override
  String get chatRetryHistory => 'Erneut versuchen';

  @override
  String chatNewMessages(int count) {
    return '$count neue Nachrichten';
  }

  @override
  String get chatSelfMe => 'Ich';

  @override
  String get chatSelfLocalOnly => 'Nur auf diesem Gerät gespeichert';

  @override
  String get chatSelfContactSubtitle => 'Entwürfe, Übungen und Notizen · werden nie gesendet';

  @override
  String get learnLeaveDrillTitle => 'Diese Übung verlassen?';

  @override
  String get learnLeaveDrillBody => 'Die Runden dieser Übung werden nicht gespeichert.';

  @override
  String get learnLeaveDrillConfirm => 'Verlassen';

  @override
  String get chatScanQrPermissionDenied => 'DitMesh benötigt Kamerazugriff, um einen QR-Code zu scannen. Erlaube ihn in den Systemeinstellungen.';

  @override
  String get chatScanQrCameraUnavailable => 'Die Kamera ist auf diesem Gerät nicht verfügbar.';

  @override
  String get learnReplayAssistedNote => 'Wiederholt: Diese Übung zählt als Training, schaltet aber keine Lektion frei und ändert keine Wiederholungen.';

  @override
  String get messageStatusCancelled => 'Abgebrochen – nie gesendet';

  @override
  String get chatMessageLearnActions => 'Nachrichtenaktionen';

  @override
  String get chatPracticeMessage => 'Diese Nachricht mitschreiben';

  @override
  String get chatListenOnly => 'Nur-Hören-Training';

  @override
  String get chatListenOnlyHidden => 'Nur Hören: zum Anhören abspielen';

  @override
  String get chatPracticeTitle => 'Mitschreib-Übung';

  @override
  String chatPracticeUnsupported(String chars) {
    return 'Diese Nachricht enthält Zeichen ohne Morsecode: $chars. Sie werden ausgelassen.';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return '$count Zeichen können geübt werden.';
  }

  @override
  String get chatPracticeNothingTrainable => 'Nichts in dieser Nachricht lässt sich morsen.';

  @override
  String get chatPracticeConfirm => 'Den Rest üben';

  @override
  String get chatPracticeHint => 'Tipp';

  @override
  String chatPracticeHintShown(String symbols) {
    return 'Tipp: $symbols …';
  }

  @override
  String get chatPracticeAssisted => 'Mit Hilfe: zählt als Übung, nicht für Wiederholungen oder Tempo-Tipps.';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '$wrong falsch · $missed fehlend · $extra zu viel';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return 'Fehler üben: $symbols';
  }

  @override
  String get chatSearchMessages => 'Nachrichten suchen';

  @override
  String get chatSearchHint => 'Diesen Chat durchsuchen';

  @override
  String get chatSearchAnyone => 'Alle Absender';

  @override
  String get chatSearchMe => 'Ich';

  @override
  String get chatSearchThem => 'Gegenüber';

  @override
  String get chatSearchAnyDate => 'Beliebiges Datum';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => 'Gemerkt';

  @override
  String get chatSearchNoResults => 'Keine passenden Nachrichten.';

  @override
  String get chatSearchMore => 'Mehr laden';

  @override
  String get chatAddBookmark => 'Merken';

  @override
  String get chatRemoveBookmark => 'Nicht mehr merken';

  @override
  String get chatBookmarked => 'Gemerkt';

  @override
  String get chatBookmarkFailed => 'Lesezeichen konnte nicht gespeichert werden.';

  @override
  String get chatRetrySend => 'Erneut senden';

  @override
  String get chatCancelSend => 'Senden abbrechen';

  @override
  String get chatRetryQueued => 'Erneut eingereiht. Wird gesendet, sobald der Kontakt online ist.';

  @override
  String get chatSendCancelled => 'Abgebrochen. Die Nachricht wurde nicht gesendet.';

  @override
  String get chatRetryNotNeeded => 'Diese Nachricht ist nicht mehr fehlgeschlagen.';

  @override
  String get chatCancelTooLate => 'Zu spät: Die Nachricht ist bereits unterwegs und kommt eventuell an.';

  @override
  String get chatSendControlUnavailable => 'Für diese Nachricht nicht verfügbar.';

  @override
  String get chatSendControlFailed => 'Das hat nicht geklappt. Die Nachricht behält ihren Zustand; versuch es erneut.';

  @override
  String get workbenchTitle => 'Aufnahme-Werkbank';

  @override
  String get workbenchOpen => 'Aufnahmen';

  @override
  String get workbenchImport => 'Aufnahme importieren';

  @override
  String get workbenchEmpty => 'Importiere eine WAV-Aufnahme, um sie zu wiederholen, zu dekodieren und mitzuschreiben. Kein Mikrofon nötig.';

  @override
  String get workbenchFormats => 'WAV, 16-Bit-PCM, Mono oder Stereo, 8/16/44,1/48 kHz; bis 50 MB und 20 Minuten.';

  @override
  String get workbenchBackupNote => 'Aufnahmen bleiben auf diesem Gerät und sind nur dann im Identitäts-Backup, wenn du sie beim Exportieren einschließt. Titel, Notizen und Positionen gespeicherter Ausschnitte werden immer gesichert.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => 'Mono';

  @override
  String get workbenchStereo => 'Stereo';

  @override
  String get workbenchTruncated => 'Die Datei endet vorzeitig; nur das vorhandene Audio wird verwendet.';

  @override
  String get workbenchErrorNotWav => 'Das ist keine WAV-Datei.';

  @override
  String get workbenchErrorFormat => 'Derzeit wird nur 16-Bit-PCM-WAV unterstützt (kein MP3, AAC oder Float-WAV).';

  @override
  String get workbenchErrorChannels => 'Nur Mono- oder Stereoaufnahmen werden unterstützt.';

  @override
  String get workbenchErrorRate => 'Abtastrate nicht unterstützt. Verwende 8, 16, 44,1 oder 48 kHz.';

  @override
  String get workbenchErrorDamaged => 'Die Datei ist beschädigt oder unvollständig.';

  @override
  String get workbenchErrorTooLarge => 'Die Datei ist größer als 50 MB.';

  @override
  String get workbenchErrorTooLong => 'Die Aufnahme ist länger als 20 Minuten.';

  @override
  String get workbenchErrorIo => 'Die Datei konnte nicht gelesen werden.';

  @override
  String get workbenchErrorMissing => 'Die Aufnahmedatei fehlt.';

  @override
  String get workbenchStart => 'Start (s)';

  @override
  String get workbenchEnd => 'Ende (s)';

  @override
  String get workbenchSelectAll => 'Alles auswählen';

  @override
  String get workbenchPlay => 'Auswahl abspielen';

  @override
  String get workbenchStop => 'Stopp';

  @override
  String get workbenchLoop => 'Schleife';

  @override
  String get workbenchPlayLimit => 'Von längeren Auswahlen werden nur die ersten 5 Minuten abgespielt.';

  @override
  String get workbenchAutoTune => 'Ton automatisch finden';

  @override
  String workbenchManualTone(int hz) {
    return 'Ton: $hz Hz';
  }

  @override
  String get workbenchDecode => 'Auswahl dekodieren';

  @override
  String get workbenchCancel => 'Abbrechen';

  @override
  String workbenchDecoding(int percent) {
    return 'Dekodiere … $percent %';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return 'Ton $hz Hz · etwa $wpm WpM';
  }

  @override
  String get workbenchToneNotLocked => 'Kein stabiler Ton gefunden; versuch die manuelle Abstimmung.';

  @override
  String get workbenchNoText => 'In dieser Auswahl wurde nichts dekodiert.';

  @override
  String workbenchUnknown(String patterns) {
    return 'Unbekannte Muster: $patterns';
  }

  @override
  String get workbenchEdgeCut => 'Ein Zeichen am Rand der Auswahl ist abgeschnitten und kann falsch sein.';

  @override
  String get workbenchToneNote => 'Die Tonerkennung ist kein Vertrauenswert; prüfe den Text mit dem Ohr.';

  @override
  String get workbenchModeDecoder => 'Decoder';

  @override
  String get workbenchModeCopy => 'Selbst mitschreiben';

  @override
  String get workbenchDecoderHidden => 'Der Decodertext ist beim Mitschreiben verborgen.';

  @override
  String get workbenchShowDecoder => 'Decodertext zeigen';

  @override
  String get workbenchReference => 'Referenztext (optional)';

  @override
  String get workbenchReferenceHelp => 'Füge den gesendeten Text ein; sonst wird mit der Decoderausgabe verglichen.';

  @override
  String get workbenchAgainstDecoder => 'Mit der Decoderausgabe verglichen, die selbst falsch sein kann.';

  @override
  String get workbenchSave => 'Auswahl speichern';

  @override
  String get workbenchSaveTitle => 'Titel';

  @override
  String get workbenchSaveNote => 'Notiz';

  @override
  String get workbenchSaved => 'Auswahl gespeichert';

  @override
  String get workbenchSaveFailed => 'Auswahl konnte nicht gespeichert werden.';

  @override
  String get workbenchLibrary => 'Gespeicherte Auswahlen';

  @override
  String get workbenchLibraryEmpty => 'Noch keine gespeicherten Auswahlen.';

  @override
  String get workbenchMissing => 'Aufnahmedatei fehlt – wähle sie erneut oder lösche den Eintrag.';

  @override
  String get workbenchRelink => 'Datei erneut wählen';

  @override
  String get workbenchDelete => 'Löschen';

  @override
  String get guestTryLearning => 'Erst einmal lernen';

  @override
  String get guestBanner => 'Gastmodus: Fortschritt bleibt auf diesem Gerät. Chat braucht eine Identität.';

  @override
  String get guestGetIdentity => 'Identität einrichten';

  @override
  String get guestIdentityTitle => 'Identität erforderlich';

  @override
  String get guestIdentityBody => 'Chatten über Tox braucht deine eigene Identität. Erstelle eine neue, stelle ein Backup wieder her oder entsperre die auf diesem Gerät. Dein Gast-Lernfortschritt zieht automatisch in eine neue Identität um.';

  @override
  String get guestClearData => 'Gast-Lerndaten löschen';

  @override
  String get guestClearDataBody => 'Löscht Fortschritt, Pläne und Materialien aus dem Gastmodus auf diesem Gerät. Identitäten bleiben unberührt.';

  @override
  String get guestClearConfirm => 'Löschen';

  @override
  String get guestCleared => 'Gast-Lerndaten gelöscht.';

  @override
  String get guestClearFailed => 'Gastdaten konnten nicht gelöscht werden.';

  @override
  String get guestMigrationFailed => 'Deine Identität ist bereit, aber dein Gast-Lernfortschritt ist noch nicht umgezogen. Er ist sicher auf diesem Gerät.';

  @override
  String get guestChoiceBody => 'Du hast auch Gast-Lernfortschritt. Verwendet wird der Fortschritt der wiederhergestellten Identität; nichts wurde zusammengeführt.';

  @override
  String get guestChoiceKeep => 'Wiederhergestellten behalten';

  @override
  String get guestChoiceUseGuest => 'Gastfortschritt verwenden';

  @override
  String get chatJumpToLatest => 'Neueste Nachrichten';

  @override
  String get chatMessageGone => 'Diese Nachricht ist nicht mehr in diesem Chat.';

  @override
  String get chatListenOnlyPreview => 'Neue Nachricht – zum Mitschreiben anhören';

  @override
  String get accountBackupMediaTitle => 'Gespeicherte Aufnahmen einschließen?';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '$count gespeicherte Aufnahmen ($size MB). Titel, Notizen und Positionen sind immer im Backup, der Ton nur, wenn du ihn einschließt.';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return 'Gespeicherte Aufnahmen ($size MB) sind zu groß für ein Backup; nur Titel, Notizen und Positionen werden gesichert.';
  }

  @override
  String get accountBackupMediaInclude => 'Aufnahmen einschließen';

  @override
  String get accountBackupMediaSkip => 'Ohne Aufnahmen';

  @override
  String get diagTitle => 'Verbindungsdiagnose';

  @override
  String get diagScopeIdentity => 'Alle Unterhaltungen dieser Identität';

  @override
  String get diagScopeConversation => 'Nur diese Unterhaltung';

  @override
  String get diagOpenSubtitle => 'Warum Nachrichten warten und wie du neu verbindest';

  @override
  String get diagBannerDetails => 'Details';

  @override
  String get diagSummaryNoIdentity => 'Es ist keine Identität geöffnet, daher gibt es keine Verbindung zu prüfen.';

  @override
  String get diagSummaryOnlinePeerOnline => 'Du bist mit dem Tox-Netzwerk verbunden und dieser Kontakt ist online. Nachrichten gehen direkt an ihn.';

  @override
  String get diagSummaryOnlinePeerOffline => 'Du bist verbunden, aber dieser Kontakt ist offline. Nachrichten warten im Postausgang dieses Geräts und werden gesendet, sobald der Kontakt online ist.';

  @override
  String get diagSummaryOnline => 'Du bist mit dem Tox-Netzwerk verbunden.';

  @override
  String get diagSummaryConnecting => 'Verbindung zum Tox-Netzwerk wird hergestellt. Nach dem Start oder einem Netzwechsel kann das eine Minute dauern.';

  @override
  String get diagSummaryOffline => 'Du bist nicht mit dem Tox-Netzwerk verbunden. Bis die Verbindung zurück ist, kann nichts gesendet oder empfangen werden.';

  @override
  String get diagLocalLabel => 'Deine Verbindung';

  @override
  String diagSinceChanged(String time) {
    return 'Seit $time';
  }

  @override
  String diagSinceFirst(String time) {
    return 'Beobachtet seit $time';
  }

  @override
  String diagSinceResumed(String time) {
    return 'Beobachtet seit der Rückkehr in die App um $time';
  }

  @override
  String get diagLastOnlineLabel => 'Zuletzt beobachtete Verbindung';

  @override
  String get diagLastOnlineNow => 'Gerade verbunden';

  @override
  String get diagLastOnlineNone => 'Noch keine Verbindung beobachtet.';

  @override
  String get diagLastOnlineHint => 'Wann dieses Gerät zuletzt selbst verbunden war. Nicht, wann eine Nachricht jemanden erreicht hat.';

  @override
  String get diagPeerLabel => 'Kontakt';

  @override
  String get diagUnknown => 'Unbekannt';

  @override
  String get diagPeerUnknownHint => 'Ob ein Kontakt online ist, lässt sich nur sehen, während du verbunden bist.';

  @override
  String get diagPeerGroupHint => 'Ob Gruppenmitglieder online sind, zeigt die Mitgliederliste.';

  @override
  String get diagPendingLabel => 'Wartet auf Versand';

  @override
  String get diagPendingNone => 'Nichts in Warteschlange';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Nachrichten',
      one: '1 Nachricht',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return 'Älteste eingereiht $time';
  }

  @override
  String get diagPendingUnknown => 'Unbekannt, bis der Chat verbunden ist';

  @override
  String get diagPendingHint => 'Wartende Nachrichten bleiben auf diesem Gerät und werden automatisch gesendet, sobald der Kontakt erreichbar ist. Die Diagnose verwirft oder wiederholt sie nie.';

  @override
  String get diagReconnect => 'Dieses Gerät neu verbinden';

  @override
  String get diagReconnecting => 'Verbinde neu …';

  @override
  String diagReconnectFailed(String reason) {
    return 'Neu verbinden fehlgeschlagen: $reason';
  }

  @override
  String get diagReconnectNote => 'Neu verbinden startet den Verbindungsversuch neu. Bis du online bist, kann es trotzdem dauern; diese Seite aktualisiert sich dann.';

  @override
  String get diagAboutTitle => 'Wie sich DitMesh verbindet';

  @override
  String get diagAboutBody => 'Nachrichten laufen direkt über Tox ohne zentralen Nachrichtenserver. Öffentliche Einstiegsknoten helfen beim Netzzugang. Zum Zustellen müssen beide Seiten online sein. Nach einer Hintergrundpause verbindet sich DitMesh erneut.';

  @override
  String get diagDetailsTitle => 'Technische Details';

  @override
  String get diagDetailIdentity => 'Identität';

  @override
  String get diagDetailStatus => 'Status';

  @override
  String get diagDetailObserved => 'Beobachtet um';

  @override
  String get diagDetailQueued => 'Einträge in der Warteschlange';

  @override
  String get diagDetailError => 'Letzter Fehlercode';

  @override
  String get backupXTitle => 'Verschlüsselte Sicherung';

  @override
  String get backupXIntro => 'Wähle aus, was du auf ein anderes Gerät mitnehmen willst. Die ganze Datei wird mit einer Passphrase verschlüsselt, die du hier festlegst.';

  @override
  String get backupXCategoryIdentity => 'Identität und Tox-Profil';

  @override
  String get backupXCategoryTraining => 'Trainingsfortschritt und Materialien';

  @override
  String get backupXCategoryChat => 'Chatverlauf, einschließlich Notizen an mich';

  @override
  String get backupXCategoryMeta => 'Entwürfe, Anheftungen und Lesezeichen';

  @override
  String get backupXCategoryPrefs => 'App-Einstellungen';

  @override
  String get backupXPrefsHint => 'Wiedergabe, Benachrichtigungen, Darstellung und Sprache. Nie Fensterpositionen oder Tastenbelegungen.';

  @override
  String get backupXCategoryMedia => 'Gespeicherte Aufnahmen';

  @override
  String get backupXMediaHint => 'Standardmäßig aus: Aufnahmen können groß sein. Ohne sie kommen nur Titel und Notizen mit.';

  @override
  String get backupXCategoryPending => 'Nicht gesendete Nachrichten';

  @override
  String get backupXPendingHint => 'Sie kommen nur zur Durchsicht zurück und werden nie automatisch gesendet.';

  @override
  String get backupXRequired => 'Erforderlich';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Elemente',
      one: '1 Element',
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
    return 'Zu groß zum Einschließen ($size)';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return 'Der Chatverlauf enthält keine Nachrichten aus der Warteschlange, deren Zustellung nicht bestätigt ist ($count).';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gruppeneinladungen, die auf Offline-Kontakte warten, werden nicht übernommen.',
      one: '1 Gruppeneinladung, die auf einen Offline-Kontakt wartet, wird nicht übernommen.',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => 'Bewahre auch dein ursprüngliches Identitätspasswort auf. Um diese Identität wiederherzustellen, brauchst du dieses Passwort und die Sicherungs-Passphrase.';

  @override
  String backupXTotal(String size) {
    return 'Insgesamt etwa $size';
  }

  @override
  String get backupXPassphrase => 'Sicherungs-Passphrase';

  @override
  String get backupXPassphraseConfirm => 'Passphrase wiederholen';

  @override
  String get backupXPassphraseHint => 'Mindestens 8 Zeichen. Sie ist unabhängig von deinem Identitätspasswort und lässt sich nicht wiederherstellen.';

  @override
  String get backupXPassphraseTooShort => 'Mindestens 8 Zeichen verwenden';

  @override
  String get backupXPassphraseMismatch => 'Die Passphrasen stimmen nicht überein';

  @override
  String get backupXExport => 'Verschlüsselte Sicherung erstellen';

  @override
  String get backupXExporting => 'Sicherung wird erstellt …';

  @override
  String get backupXMigrationNote => 'Gerätewechsel? Schließe DitMesh mit dieser Identität auf dem alten Gerät, bevor du am neuen Gerät die Wiederherstellung bestätigst. Danach versucht das neue Gerät, sich zu verbinden.';

  @override
  String get backupXBusy => 'Deine Daten haben sich während der Sicherung ständig geändert. Versuche es erneut.';

  @override
  String get backupXTooLarge => 'Die Sicherung ist zu groß. Lass Aufnahmen weg und versuche es erneut.';

  @override
  String get restoreXWrongPassphrase => 'Falsche Passphrase, oder die Datei wurde verändert bzw. ist unvollständig.';

  @override
  String get restoreXUnsupported => 'Diese Sicherung stammt von einer neueren DitMesh-Version.';

  @override
  String get restoreXCheck => 'Sicherung öffnen';

  @override
  String get restoreXPreviewTitle => 'Inhalt der Sicherung';

  @override
  String restoreXCreated(String date) {
    return 'Erstellt $date';
  }

  @override
  String get restoreXIncluded => 'Enthalten';

  @override
  String get restoreXExcluded => 'Nicht in dieser Sicherung';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht gesendete Nachrichten kommen zur Durchsicht zurück. Sie werden nicht automatisch gesendet.',
      one: '1 nicht gesendete Nachricht kommt zur Durchsicht zurück. Sie wird nicht automatisch gesendet.',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bei der Sicherung warteten $count Nachrichten auf den Versand. Sie sind nicht enthalten.',
      one: 'Bei der Sicherung wartete eine Nachricht auf den Versand. Sie ist nicht enthalten.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => 'Identitätspasswort';

  @override
  String get restoreXIdentityPasswordNote => 'Die Identität in dieser Sicherung hat ein eigenes Passwort. Gib es ebenfalls ein.';

  @override
  String get restoreXConfirmTitle => 'Identität auf diesem Gerät ersetzen?';

  @override
  String get restoreXConfirmBody => 'Die Sicherung ersetzt Identität und Daten auf diesem Gerät. Schließe DitMesh mit dieser Identität auf dem alten Gerät, bevor du Ersetzen und wiederherstellen wählst. Danach versucht dieses Gerät, sich zu verbinden.';

  @override
  String get restoreXConfirm => 'Ersetzen und wiederherstellen';

  @override
  String get restoreXReportTitle => 'Wiederherstellung abgeschlossen';

  @override
  String get restoreXReportRestored => 'Wiederhergestellt';

  @override
  String get restoreXReportNotIncluded => 'Nicht wiederhergestellt';

  @override
  String get restoreXReportPrefsFailed => 'Einstellungen konnten nicht übernommen werden; deine bisherigen bleiben erhalten.';

  @override
  String restoreXReportPendingReview(int count) {
    return 'Die Sicherung brachte $count ungesendete Nachrichten zurück. Öffne unten die Prüfung.';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bei der Sicherung wartende Nachrichten wurden nicht übernommen. Prüfe dein altes Gerät vor dem erneuten Senden.',
      one: 'Eine bei der Sicherung wartende Nachricht wurde nicht übernommen. Prüfe dein altes Gerät vor dem erneuten Senden.',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wartende Gruppeneinladungen wurden nicht erneut gesendet.',
      one: '1 wartende Gruppeneinladung wurde nicht erneut gesendet.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => 'Falls DitMesh diese Identität auf dem alten Gerät noch verwendet, schließe es jetzt.';

  @override
  String get restoreXReportDone => 'Fertig';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht gesendete Nachrichten vom vorherigen Gerät',
      one: '1 nicht gesendete Nachricht vom vorherigen Gerät',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => 'Nicht gesendete Nachrichten';

  @override
  String get pendingReviewBody => 'Beim Erstellen der Sicherung warteten diese Nachrichten auf dem alten Gerät. Die wiederhergestellten Kopien dienen nur zur Prüfung und werden nicht automatisch gesendet. Prüfe vor dem erneuten Geben, ob das alte Gerät sie gesendet hat.';

  @override
  String pendingReviewQueuedAt(String time) {
    return 'Eingereiht $time auf dem vorherigen Gerät';
  }

  @override
  String get pendingReviewDismiss => 'Verwerfen';

  @override
  String get pendingReviewDismissAll => 'Alle verwerfen';

  @override
  String get pendingReviewEmpty => 'Nichts mehr zu prüfen.';

  @override
  String get backupXWizardInside => 'Die ganze Datei wird mit deiner Passphrase verschlüsselt. Deine Identität ist immer enthalten. Training und andere Daten werden nach Auswahl exportiert. Bewahre Datei und Passphrase sicher außerhalb dieses Geräts auf.';

  @override
  String get backupXMeSubtitle => 'Sichere deine Identität verschlüsselt. Chats und Trainingsfortschritt kannst du hinzufügen.';

  @override
  String get keysTitle => 'Tasten und externe Keyer';

  @override
  String get keysMeSubtitle => 'Tastenbelegung, Paddles und USB-Keyer-Adapter';

  @override
  String get keysIntro => 'Belege Tasten von Geräten, die System-Tastaturereignisse senden, etwa von USB- oder Bluetooth-Adaptern im Tastaturmodus. Das Profil speichert die Belegung.';

  @override
  String get keysStandardProfile => 'Standard';

  @override
  String get keysUnnamed => 'Unbenanntes Profil';

  @override
  String get keysEdit => 'Bearbeiten';

  @override
  String get keysNewProfile => 'Neues Profil';

  @override
  String get keysLimitations => 'Spezielle Bluetooth-Tastenprotokolle, MIDI und serielle Anschlüsse werden nicht direkt unterstützt. Firmware und Sender lassen sich nicht steuern. Getestete Adapter stehen in der Dokumentation.';

  @override
  String get keysEditTitle => 'Tastenprofil';

  @override
  String get keysName => 'Profilname';

  @override
  String get keysActionStraight => 'Handtaste';

  @override
  String get keysActionDit => 'Punkt-Paddle';

  @override
  String get keysActionDah => 'Strich-Paddle';

  @override
  String get keysPressKey => 'Taste drücken …';

  @override
  String get keysNone => 'Nicht festgelegt';

  @override
  String get keysSet => 'Festlegen';

  @override
  String keysReserved(String key) {
    return '$key ist vom System oder der App reserviert; wähle eine andere Taste.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key wird bereits für $action verwendet.';
  }

  @override
  String keysConflictSave(String keys) {
    return 'Jede Taste darf nur eine Aufgabe haben: $keys ist doppelt belegt.';
  }

  @override
  String get keysMissing => 'Lege die Tasten fest, die dieser Keyer-Modus braucht (beide Paddles bei Iambic).';

  @override
  String get keysSwapPaddles => 'Paddles tauschen (Linkshänder)';

  @override
  String get keysKeyerMode => 'Keyer-Modus';

  @override
  String get keysIambicA => 'Iambic A';

  @override
  String get keysIambicB => 'Iambic B';

  @override
  String get keysAdapterKeyer => 'Der Adapter erzeugt die Zeichen selbst';

  @override
  String get keysAdapterKeyerHint => 'Für Adapter mit eigenem Keyer: Seine getakteten Tastendrücke werden unverändert verwendet, ohne zweiten Iambic-Keyer in der App.';

  @override
  String get keysAppSidetone => 'App-Mithörton beim Geben';

  @override
  String get keysAppSidetoneHint => 'Ausschalten, wenn der Adapter selbst einen Mithörton erzeugt. Die Dekodierung bleibt unberührt.';

  @override
  String get keysTestTitle => 'Test';

  @override
  String get keysTestNote => 'Nur zum Testen: Nichts wird gesendet oder dem Training angerechnet.';

  @override
  String get keysTestRelease => 'Tasten lösen';

  @override
  String get keysAdapterActive => 'Der Keyer des Adapters wird verwendet: Paddle-Tasten wirken wie eine Handtaste.';

  @override
  String keysHintCustom(String keys) {
    return 'Tasten: $keys';
  }

  @override
  String get telegraphCodebook => 'Codebuch';

  @override
  String get telegraphCodebookMainland => 'Festland';

  @override
  String get telegraphCodebookTaiwan => 'Taiwan';

  @override
  String get telegraphInterpretAction => 'Als chinesischen Telegrafencode deuten';

  @override
  String get telegraphInterpretTitle => 'Deutung als Telegrafencode';

  @override
  String get telegraphInterpretNote => 'Nur hier angezeigt: Die Nachricht selbst bleibt unverändert und nichts wird gesendet.';

  @override
  String get telegraphUnresolved => 'Ungeklärt: Kein Zeichen hat diesen Code';

  @override
  String get telegraphMalformed => 'Keine vierstellige Gruppe';

  @override
  String get telegraphNotCode => 'Text, unverändert';

  @override
  String get telegraphAmbiguous => 'Mehrere Zeichen teilen sich diesen Code';

  @override
  String get groupPracticeTitle => 'Gruppentraining';

  @override
  String get groupPracticeIntro => 'Die Kursleitung gibt Übungen wie gewohnt im Gruppenchat. Jedes Mitglied wählt hier eine Übungsnachricht und schreibt sie im eigenen Tempo mit. Antworten und Ergebnisse bleiben auf deinem Gerät; nichts wird an die Gruppe gesendet.';

  @override
  String get groupPracticeNew => 'Neue Sitzung';

  @override
  String get groupPracticeTitleField => 'Titel';

  @override
  String get groupPracticeCreate => 'Erstellen';

  @override
  String get groupPracticeInstructor => 'Kursleitung';

  @override
  String get groupPracticeParticipant => 'Teilnehmer';

  @override
  String get groupPracticeInstructorHint => 'Gib jede Übung im Gruppenchat, füge sie hier als Runde hinzu und hake sie ab; kündige Durchgänge im Chat an.';

  @override
  String get groupPracticeParticipantHint => 'Füge die Übungsnachrichten der Kursleitung als Runden hinzu und schreibe jede hier mit.';

  @override
  String get groupPracticeLocalNote => 'Nur lokal: Runden, Rollen und Ergebnisse werden nicht mit anderen abgeglichen, und verpasste Nachrichten erreichen nicht unbedingt alle.';

  @override
  String get groupPracticeAddRound => 'Übung hinzufügen';

  @override
  String get groupPracticeNoMessages => 'Keine passenden Nachrichten im jüngsten Verlauf.';

  @override
  String get groupPracticeNotConnected => 'Der Gruppenverlauf ist erst verfügbar, wenn der Chat verbunden ist.';

  @override
  String get groupPracticeRoundOpen => 'Offen';

  @override
  String get groupPracticeRoundDone => 'Erledigt';

  @override
  String get groupPracticeRoundUnavailable => 'Nicht verfügbar';

  @override
  String get groupPracticeSourceGone => 'Die Übungsnachricht ist nicht mehr im Verlauf.';

  @override
  String get groupPracticeSourceLoading => 'Nachricht wird gesucht …';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Mitgeschrieben: $accuracy % ($count Versuche)',
      one: 'Mitgeschrieben: $accuracy %',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => 'Mitschreiben';

  @override
  String get groupPracticeRemoveRound => 'Runde entfernen';

  @override
  String get groupPracticeSummary => 'Übersicht';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '$done von $total Runden erledigt';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Runden nicht verfügbar',
      one: '1 Runde nicht verfügbar',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return 'Mitschreib-Genauigkeit: $accuracy %';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Versuche mit Hilfe',
      one: '1 Versuch mit Hilfe',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return 'Zum Teilen gib dein Ergebnis selbst im Gruppenchat, z. B. $done/$total $accuracy%. Nichts wird automatisch gesendet.';
  }

  @override
  String get groupPracticeComplete => 'Sitzung beenden';

  @override
  String get groupPracticeDeleteTitle => 'Diese Sitzung löschen?';

  @override
  String get groupPracticeDeleteBody => 'Runden und lokale Ergebnisse werden von diesem Gerät entfernt. Dein Trainingsverlauf und die Gruppennachrichten bleiben.';

  @override
  String get moderationBlock => 'Blockieren';

  @override
  String moderationBlockTitle(String name) {
    return '$name blockieren?';
  }

  @override
  String get moderationBlockFriendBody => 'Die Person wird aus deinen Freunden entfernt und eure Unterhaltung gelöscht. Ihre Nachrichten, Freundschaftsanfragen und Gruppeneinladungen erscheinen auf diesem Gerät nicht mehr. Sie wird nicht benachrichtigt.';

  @override
  String get moderationBlockMemberBody => 'Ihre Nachrichten in dieser Gruppe erscheinen auf diesem Gerät nicht mehr. Sie wird nicht benachrichtigt. Tox gibt jedem Mitglied in jeder Gruppe einen eigenen Schlüssel, daher gilt das nur für diese Gruppe.';

  @override
  String get moderationBlocked => 'Blockiert';

  @override
  String get moderationUnblock => 'Freigeben';

  @override
  String get moderationUnblocked => 'Freigegeben';

  @override
  String get moderationBlockedTitle => 'Blockierte Personen';

  @override
  String get moderationBlockedSubtitle => 'Ihre Nachrichten, Anfragen und Einladungen sind ausgeblendet';

  @override
  String get moderationBlockedEmpty => 'Du hast niemanden blockiert.';

  @override
  String get moderationBlockedNote => 'Blockieren wirkt auf diesem Gerät: Tox hat keinen zentralen Server, blockierte Personen können es also weiter versuchen, aber hier wird nichts von ihnen angezeigt.';

  @override
  String get termsGateTitle => 'Community-Richtlinien';

  @override
  String get termsGateIntro => 'DitMesh sendet Nachrichten direkt über Tox ohne zentralen Nachrichtenserver. Stimme zunächst diesen Regeln zu:';

  @override
  String get termsGateRuleZero => 'Null Toleranz: keine Belästigung, kein Hass, keine Drohungen, keine sexuellen Inhalte mit Minderjährigen, kein Spam, nichts Illegales.';

  @override
  String get termsGateRuleContacts => 'Direktnachrichten kommen von angenommenen Kontakten. Nach dem Gruppenbeitritt erhältst du Beiträge aller Gruppenmitglieder.';

  @override
  String get termsGateRuleBlock => 'Blockiere jede Person aus einer Unterhaltung, der Mitgliederliste einer Gruppe, einer Freundschaftsanfrage oder einer Einladung.';

  @override
  String get termsGateAgree => 'Zustimmen und weiter';

  @override
  String get termsGateReadFull => 'Vollständige Nutzungsbedingungen lesen';

  @override
  String get termsGateSaveFailed => 'Deine Antwort konnte nicht gespeichert werden. Versuche es erneut.';

  @override
  String get aboutPrivacyPolicy => 'Datenschutzerklärung';

  @override
  String get aboutTermsOfUse => 'Nutzungsbedingungen';

  @override
  String get aboutSupport => 'Technischer Support';

  @override
  String get aboutLinkFailed => 'Der Link ließ sich nicht öffnen und wurde kopiert.';

  @override
  String get errorPeerBlocked => 'Du hast diese Person blockiert. Gib sie zuerst unter Ich → Blockierte Personen frei.';

  @override
  String get offlineClearData => 'Lerndaten löschen';

  @override
  String get offlineClearDataBody => 'Löscht deinen Fortschritt, deine Pläne und Materialien auf diesem Gerät.';

  @override
  String get offlineCleared => 'Lerndaten gelöscht.';

  @override
  String get offlineClearFailed => 'Die Lerndaten konnten nicht gelöscht werden.';

  @override
  String get learnStorageUnavailable => 'Deine Trainingsdaten ließen sich auf diesem Gerät nicht öffnen. Versuche es erneut.';

  @override
  String get backendStartupFailedTitle => 'Chat-Backend nicht verfügbar';

  @override
  String get backendStartupFailedBody => 'DitMesh konnte das Tox-Netzwerk-Backend nicht starten. Prüfe, ob die nativen Bibliotheken installiert sind, und versuche es erneut.';

  @override
  String get bootstrapTitle => 'Netzwerk und Bootstrap';

  @override
  String get bootstrapDescription => 'Öffentliche Einstiegsknoten helfen beim Zugang zu Tox. Wähle hier die Knoten.';

  @override
  String get bootstrapModeAuto => 'Automatisch';

  @override
  String get bootstrapModeManual => 'Manuell';

  @override
  String get bootstrapModeLan => 'LAN-Host';

  @override
  String get bootstrapAutoDescription => 'Mit integrierten Knoten starten und die offizielle Liste im Hintergrund aktualisieren.';

  @override
  String get bootstrapManualDescription => 'Nur den gewählten Knoten verwenden. Hier kannst du auch einen LAN-Knoten eingeben.';

  @override
  String get bootstrapLanDescription => 'Auf diesem Desktop einen lokalen UDP/DHT-Knoten für andere LAN-Geräte betreiben.';

  @override
  String get bootstrapCurrentNode => 'Konfigurierter Bootstrap-Knoten';

  @override
  String get bootstrapNotTested => 'Noch nicht getestet';

  @override
  String get bootstrapHost => 'Host oder IP-Adresse';

  @override
  String get bootstrapPort => 'UDP-Port';

  @override
  String get bootstrapPublicKey => 'Öffentlicher DHT-Schlüssel';

  @override
  String get bootstrapTestNode => 'Knoten testen';

  @override
  String get bootstrapSaveNode => 'Getesteten Knoten verwenden';

  @override
  String get bootstrapChooseNode => 'Öffentlichen Knoten wählen';

  @override
  String get bootstrapReachable => 'DHT-Antwort empfangen';

  @override
  String get bootstrapUnreachable => 'Keine DHT-Antwort';

  @override
  String get bootstrapInvalid => 'Host, Port oder öffentlicher Schlüssel ungültig';

  @override
  String get bootstrapUdpUnavailable => 'Dieses Gerät konnte keine UDP-Prüfung ausführen. TCP wurde nicht getestet.';

  @override
  String get bootstrapProbeUnavailable => 'Die Prüfung konnte nicht starten. Die Erreichbarkeit des Knotens ist unbekannt.';

  @override
  String get bootstrapFallback => 'Die offizielle Liste konnte nicht geladen werden. Integrierte Ersatzknoten werden angezeigt.';

  @override
  String get bootstrapMaintainer => 'Betreiber';

  @override
  String get bootstrapLocation => 'Standort';

  @override
  String get bootstrapLastPing => 'Letzte öffentliche Prüfung';

  @override
  String get bootstrapSwitchTitle => 'Bootstrap-Knoten wechseln';

  @override
  String get bootstrapSwitchQuestion => 'Diesen Knoten verwenden?';

  @override
  String get bootstrapNotTestedWarning => 'Dieser Knoten wurde auf deinem Gerät noch nicht getestet.';

  @override
  String get bootstrapFailedWarning => 'Dieser Knoten hat auf die UDP-Prüfung nicht geantwortet. Er kann dennoch gewählt werden.';

  @override
  String get bootstrapInconclusiveWarning => 'Die Prüfung war nicht eindeutig. TCP wurde nicht getestet.';

  @override
  String get bootstrapSwitchConfirm => 'Knoten verwenden';

  @override
  String get bootstrapRefresh => 'Liste aktualisieren';

  @override
  String get bootstrapStartLan => 'LAN-Knoten starten';

  @override
  String get bootstrapStopLan => 'LAN-Knoten stoppen';

  @override
  String get bootstrapLanStopped => 'LAN-Knoten gestoppt';

  @override
  String get bootstrapLanRunning => 'LAN-Knoten läuft';

  @override
  String get bootstrapLanKeyChanges => 'Der DHT-Schlüssel ändert sich beim Neustart. Teile den aktuellen vollständigen Schlüssel.';

  @override
  String get bootstrapLanFirewallHint => 'Andere Geräte müssen diesen UDP-Port durch die lokale Firewall erreichen können.';

  @override
  String get bootstrapCopyNode => 'Knotendaten kopieren';

  @override
  String get bootstrapShareNode => 'Knotendaten teilen';

  @override
  String get bootstrapOperationFailed => 'Die Netzwerkeinstellung konnte nicht angewendet werden.';

  @override
  String get bootstrapServiceUnavailable => 'Für dieses Backend sind keine Netzwerkeinstellungen verfügbar.';

  @override
  String get bootstrapSource => 'Offizielle öffentliche Knotenliste';

  @override
  String get bootstrapOnline => 'Online';

  @override
  String get bootstrapOffline => 'Offline';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP: $udp · TCP: $tcp';
  }

  @override
  String get errorNotFriend => 'Diese Person ist nicht mehr in deiner Freundesliste. Füge sie erneut hinzu, um Nachrichten zu senden.';

  @override
  String get chatAcceptWithPassword => 'Mit Passwort annehmen';

  @override
  String chatGroupPasswordTitle(String name) {
    return 'Passwort für $name';
  }

  @override
  String get chatGroupPasswordField => 'Gruppenpasswort';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name hat den Beitritt abgelehnt: Das Passwort ist falsch oder fehlt.';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name hat den Beitritt abgelehnt: Die Gruppe ist voll.';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name hat den Beitritt abgelehnt.';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name hat die erneute Verbindung abgelehnt. Der Verlauf bleibt erhalten; versuche es mit dem Gruppenpasswort erneut.';
  }

  @override
  String get firstChatTitle => 'Dein erster Morse-Chat';

  @override
  String get firstChatStart => 'Loslegen';

  @override
  String get firstChatDismiss => 'Anleitung schließen';

  @override
  String get firstChatKeyTitle => '1. CQ an dich selbst geben';

  @override
  String get firstChatKeyBody => 'Gib CQ mit der Taste: kurz drücken für einen Punkt, länger für einen Strich. Der dekodierte Entwurf bleibt schreibgeschützt.';

  @override
  String get firstChatSelf => 'Im Selbst-Chat ausprobieren';

  @override
  String get firstChatListenTitle => '2. Anhören und korrigieren';

  @override
  String get firstChatListenBody => 'Höre den Entwurf über das kleine Dreieck vorab an und korrigiere ihn mit Löschen neben dem Entwurf. Spiele danach die Nachricht ab. Nachrichten an dich selbst bleiben auf dem Gerät.';

  @override
  String get firstChatFriendTitle => '3. Mit Freunden chatten';

  @override
  String get firstChatFriendBody => 'Öffne Kontakte, füge einen Freund per QR-Code oder Tox-ID hinzu und warte auf die Annahme.';

  @override
  String get firstChatFriend => 'Freund hinzufügen';

  @override
  String get firstChatOnline => 'Für die Zustellung müssen beide Apps laufen und verbunden sein.';

  @override
  String get pendingMessagesRefresh => 'Liste aktualisieren';

  @override
  String get pendingMessagesTitle => 'Wartende und fehlgeschlagene Nachrichten';

  @override
  String get pendingMessagesExplanation => 'Wartende Nachrichten bleiben auf diesem Gerät, bis beide Apps verbunden sind. Du kannst sie abbrechen oder bestätigte Fehlschläge erneut senden.';

  @override
  String get pendingMessagesEmpty => 'Keine wartenden oder fehlgeschlagenen Nachrichten';

  @override
  String get deliveryDetailsTitle => 'Zustellungsdetails';

  @override
  String get deliveryLocalTitle => 'Lokal gespeichert';

  @override
  String get deliveryLocalDetail => 'Diese Nachricht an dich selbst ist auf diesem Gerät gespeichert.';

  @override
  String get deliverySentDetail => 'Die App hat die Nachricht an den Transport übergeben und wartet auf die Empfangsbestätigung.';

  @override
  String get deliveryPeerTitle => 'Empfang bestätigt';

  @override
  String get deliveryPeerDetail => 'Der Empfänger hat den Empfang bestätigt. Lesen oder Anhören ist damit nicht bestätigt.';

  @override
  String get deliveryGroupTitle => 'Von einem Gruppenmitglied empfangen';

  @override
  String get deliveryGroupDetail => 'Mindestens ein Mitglied hat den Empfang bestätigt. Andere können noch offline sein.';

  @override
  String get deliveryLocalOffline => 'Dieses Gerät ist noch nicht verbunden.';

  @override
  String get deliveryPeerOffline => 'Dein Freund ist offline.';

  @override
  String get deliveryGroupWaiting => 'Warten auf Verbindung zur Gruppe.';

  @override
  String get chatPreviewDraft => 'Entwurf anhören';

  @override
  String get chatStopPreview => 'Vorschau stoppen';

  @override
  String get chatMessagePlayback => 'Nachricht abspielen';

  @override
  String get chatOriginalRhythm => 'Ursprünglicher Tast-Rhythmus';

  @override
  String get chatListenerRhythm => 'Dein Hörtempo';

  @override
  String get chatOriginalAvailable => 'Tastzeiten und Pausen wurden aufgezeichnet.';

  @override
  String get chatOriginalUnavailable => 'Originalrhythmus fehlt; Wiedergabe in deinem Hörtempo.';

  @override
  String get chatOriginalPlaying => 'Originalrhythmus wird abgespielt';

  @override
  String get chatListenerPlaying => 'Wiedergabe in deinem Hörtempo';

  @override
  String get chatPause => 'Pause';

  @override
  String get chatResume => 'Fortsetzen';

  @override
  String get chatPreviousWord => 'Vorheriges Wort';

  @override
  String get chatNextWord => 'Nächstes Wort';

  @override
  String chatWordNumber(int number) {
    return 'Wort $number';
  }

  @override
  String get chatRangeStart => 'Erstes Wort';

  @override
  String get chatRangeEnd => 'Letztes Wort';

  @override
  String get chatRepeatRange => 'Ausgewählte Wörter wiederholen';

  @override
  String get chatLoopRange => 'Ausgewählte Wörter in Schleife';

  @override
  String get chatPlaybackProgress => 'Wiedergabefortschritt';

  @override
  String chatWordProgress(int current, int total) {
    return 'Wort $current von $total';
  }

  @override
  String get chatOriginalPreference => 'Originalrhythmus verwenden, wenn eine passende Aufzeichnung vorliegt.';

  @override
  String chatConversationActions(String name) {
    return 'Aktionen für $name';
  }

  @override
  String get chatDraftSaveFailed => 'Der Entwurf konnte nicht gespeichert werden. Lass diese Ansicht offen oder sende ihn jetzt.';

  @override
  String get chatSearchClearDates => 'Zeitraum entfernen';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name hat die erneute Verbindung abgelehnt. Der Verlauf bleibt erhalten; du kannst es erneut versuchen.';
  }

  @override
  String get errorUnsupportedDataVersion => 'Diese Daten wurden mit einer neueren DitMesh-Version gespeichert. Aktualisiere die App, um sie zu öffnen. Die Dateien bleiben erhalten.';

  @override
  String get desktopCloseToTray => 'Nach dem Schließen im Infobereich weiterlaufen';

  @override
  String get desktopCloseToTrayDescription => 'Aus: Das Schließen des Fensters beendet die App. Erfordert einen verfügbaren Infobereich.';

  @override
  String get learnFlashNotice => 'Kleine blinkende Anzeige. Bei Lichtempfindlichkeit vermeiden; bei reduzierter Bewegung leuchtet sie konstant.';

  @override
  String get learnHapticUnavailable => 'Vibration ist auf diesem Gerät nicht verfügbar.';

  @override
  String get listenMissingCaptureTool => 'Installiere pulseaudio-utils, um das Mikrofon unter Linux zu verwenden.';

  @override
  String get locationServices => 'Standort';

  @override
  String get nearbyVisible => 'Für Personen in der Nähe sichtbar';

  @override
  String get nearbyVisibleDesc => 'Teilnehmer in denselben öffentlichen Tox-Gruppen können deinen Anzeigenamen und ungefähren Standort sehen.';

  @override
  String get peopleNearby => 'Personen in der Nähe';

  @override
  String get locationPermissionDenied => 'Der Standortzugriff wurde verweigert. Erlaube ihn in den Systemeinstellungen, um Standortfunktionen zu nutzen.';

  @override
  String get locationServiceDisabled => 'Die Ortungsdienste sind auf diesem Gerät ausgeschaltet.';

  @override
  String get locationUnavailable => 'Dein aktueller Standort ist derzeit nicht verfügbar.';

  @override
  String get nearbyLocating => 'Standort wird ermittelt…';

  @override
  String get nearbyJoining => 'Personen in der Nähe werden gesucht…';

  @override
  String get nearbyNobody => 'Noch niemand in der Nähe. Personen erscheinen hier, sobald sie online sind.';

  @override
  String get nearbyDhtNotReady => 'Noch nicht mit dem Tox-Netzwerk verbunden.';

  @override
  String get nearbyNoLocation => 'Dein Standort ist nicht verfügbar.';

  @override
  String get nearbyOff => 'Aktiviere in den Einstellungen „Standort“ und „Für Personen in der Nähe sichtbar“, um zu sehen, wer in der Nähe ist.';

  @override
  String nearbyPeopleCount(int count) {
    return '$count Personen in der Nähe';
  }

  @override
  String get nearbySayHi => 'Hallo sagen';

  @override
  String get nearbySendRequest => 'Anfrage senden';

  @override
  String get nearbyRequestMessageHint => 'Kurze Nachricht hinzufügen (optional)';

  @override
  String get nearbyRequestSent => 'Anfrage gesendet.';

  @override
  String get nearbyRequestLimit => 'Zu viele Anfragen. Versuche es später erneut.';

  @override
  String get nearbyRequestTooLong => 'Die Nachricht ist zu lang.';

  @override
  String get nearbyPeerGone => 'Diese Person ist nicht mehr in der Nähe.';

  @override
  String get nearbyBlock => 'Blockieren';

  @override
  String get nearbyBlocked => 'Für diese Sitzung blockiert.';

  @override
  String get nearbyConsentTitle => 'Deine Tox-ID teilen?';

  @override
  String nearbyConsentBody(String name) {
    return 'Deine Tox-ID wird an $name gesendet, damit diese Person dir eine Freundschaftsanfrage senden kann. Niemand sonst erhält sie.';
  }

  @override
  String get nearbyPrivacyTitle => 'Personen in der Nähe';

  @override
  String get nearbyPrivacyBody => 'DitMesh teilt deinen Anzeigenamen und ungefähren Standort (auf etwa 100 m genau) in öffentlichen Tox-Gruppen für deine Region. Wer einer dieser Gruppen beitritt, kann diese Daten unabhängig vom tatsächlichen Standort empfangen. Deine Tox-ID wird nur geteilt, wenn du ausdrücklich eine Anfrage in der Umgebungssuche sendest oder beantwortest. Die Umgebungssuche funktioniert nur im Vordergrund. Wenn du die Seite „Personen in der Nähe“ verlässt, kann die Freigabe bei geöffneter App noch bis zu 5 Minuten weiterlaufen. Deaktiviere die Sichtbarkeit, um die Freigabe zu beenden.';

  @override
  String get nearbyPrivacyAccept => 'Sichtbarkeit in der Nähe aktivieren';

  @override
  String nearbyReplyBody(String name) {
    return '$name hat auf deine Anfrage über „Personen in der Nähe“ geantwortet. Als Freund hinzufügen?';
  }

  @override
  String get nearbyUnnamed => 'Jemand in der Nähe';

  @override
  String nearbyDistanceMeters(int meters) {
    return 'etwa $meters m';
  }

  @override
  String nearbyDistanceKm(String km) {
    return 'etwa $km km';
  }

  @override
  String get nearbyIncomingTitle => 'Freundschaftsanfrage aus der Nähe';

  @override
  String nearbyIncomingBody(String name) {
    return '$name möchte dich hinzufügen. Wenn du annimmst, erhält die Person eine Freundschaftsanfrage mit deinem öffentlichen Schlüssel.';
  }

  @override
  String get nearbyIncomingAccept => 'Annehmen';

  @override
  String get nearbyIncomingDecline => 'Ablehnen';

  @override
  String get nearbyPaused => 'Pausiert. Tippe auf Aktualisieren, um erneut zu suchen.';

  @override
  String get nearbyCellUnavailable => 'Dein Gebiet ist derzeit nicht verfügbar. Es wird automatisch erneut versucht.';

  @override
  String get locationServicesDesc => 'DitMesh ruft deinen Standort nur bei geöffneter App ab: für aktuelle Koordinaten, den Locator, die optionale Suche nach Personen in der Nähe und Standortnachrichten, die du selbst im Chat sendest. Die Standortfunktion ist standardmäßig ausgeschaltet.';

  @override
  String get locationUseCurrent => 'Aktuellen Standort verwenden';

  @override
  String get locationCurrent => 'Aktueller Standort';

  @override
  String get locationSaveFailed => 'Die Standorteinstellungen konnten nicht gespeichert werden. Versuche es erneut.';

  @override
  String get locationSystemSettings => 'Systemeinstellungen öffnen';

  @override
  String get locationDisabledHint => 'Aktiviere „Standort“ in den Einstellungen, um deine aktuelle Position zu verwenden.';

  @override
  String get nearbyUnavailable => '„Personen in der Nähe“ ist erst verfügbar, wenn eine Tox-Sitzung geöffnet ist.';

  @override
  String get chatLocationLabel => 'Standort';

  @override
  String get chatSendLocation => 'Aktuellen Standort senden';

  @override
  String get chatViewLocation => 'Geteilten Standort ansehen';

  @override
  String get chatLocationShareTitle => 'Aktuellen Standort teilen?';

  @override
  String chatLocationShareBody(String name) {
    return 'Diesen Standort an $name senden? Die Koordinaten werden im Verlauf dieses Chats gespeichert.';
  }

  @override
  String chatLocationSnapshot(String time) {
    return 'Geteilt: $time';
  }

  @override
  String get chatLocationInvalid => 'Diese Standortnachricht ist ungültig.';

  @override
  String get chatLocationNotShared => 'Diese Person hat in diesem Chat noch keinen Standort geteilt.';

  @override
  String get chatOpenMaps => 'In Karten öffnen';

  @override
  String get chatCopyCoordinates => 'Koordinaten kopieren';

  @override
  String get chatOpenMapsFailed => 'Für diesen Standort konnte keine Karte geöffnet werden.';

  @override
  String get chatLocationSent => 'Standort gesendet.';

  @override
  String get chatLocationSendFailed => 'Dieser Standort konnte nicht gesendet werden. Versuche es erneut.';

  @override
  String get learnSettingsSaveFailed => 'Die Trainingseinstellungen konnten nicht gespeichert werden. Bitte erneut versuchen.';

  @override
  String get accountSectionPrivacy => 'Datenschutz und Berechtigungen';

  @override
  String get accountPersonalInfoList => 'Erhobene personenbezogene Daten';

  @override
  String get accountThirdPartyShareList => 'Weitergabe an Dritte';

  @override
  String get accountPermissionList => 'Berechtigungen';

  @override
  String get privacyConsentTitle => 'Willkommen bei DitMesh';

  @override
  String get privacyConsentSummary => 'DitMesh nutzt das Tox-Peer-to-Peer-Netz für Chats. Lies vor dem Fortfahren die Datenschutzerklärung und die Nutzungsbedingungen, um zu erfahren, wie die App mit Daten und Berechtigungen umgeht.';

  @override
  String get privacyConsentAccept => 'Zustimmen und fortfahren';

  @override
  String get privacyConsentDecline => 'Ablehnen und beenden';

  @override
  String get privacyConsentSaving => 'Wird gespeichert …';

  @override
  String get privacyConsentSaveFailed => 'Deine Auswahl konnte nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get listenMicPurposeTitle => 'Mikrofonzugriff';

  @override
  String get listenMicPurposeBody => 'DitMesh verwendet das Mikrofon nur zum Dekodieren von Morsezeichen auf der Seite „Mithören“. Die App verarbeitet die Audiodaten auf deinem Gerät und lädt sie nicht hoch.';

  @override
  String get listenMicPurposeContinue => 'Weiter';

  @override
  String get personalInfoListText => 'DitMesh speichert deine Tox-Identität, Kontakte, Gruppen, Nachrichten, Entwürfe, Lesezeichen, Lerndaten und Einstellungen im App-Speicher. Der Entwickler erhält diese Daten nicht. Wenn du einen Standort sendest, erhalten ihn die ausgewählten Empfänger und behalten ihn im Chatverlauf. Die optionale Suche in der Nähe teilt einen ungefähren Standort, solange sie aktiv ist.';

  @override
  String get thirdPartyShareText => 'Nachrichten und Profile gehen über Tox direkt an die vorgesehenen Teilnehmer. Teilnehmer können deine IP-Adresse und öffentliche Bootstrap-Knoten die Verbindungen sehen. Die automatische Knotenliste nutzt nodes.tox.chat. Öffnest du einen Standort in einer Karten-App oder wählst einen Cloud-Dateianbieter, verarbeitet dieser Dienst die von dir freigegebenen Informationen.\n\nUnter Android scannt Google ML Kit QR-Codes auf dem Gerät. Google erhält Diagnose- und Nutzungsdaten, etwa die App-Version, Geräteinformationen und Leistungsdaten des Scanners. Kamerabilder und die dekodierten QR-Inhalte werden lokal verarbeitet und nicht an Google gesendet.';

  @override
  String get permissionListText => 'Mikrofon: Morse-Audio auf dem Gerät dekodieren.\nKamera: QR-Codes mit Tox-IDs scannen.\nStandort: Locator ausfüllen, einen Standort senden oder die optionale Suche in der Nähe verwenden, nur im Vordergrund.\nBenachrichtigungen: lokale Nachrichtenhinweise.\nLokales Netzwerk auf Apple-Geräten: mit lokalen Knoten verbinden.\nDateiauswahl und Teilen: ausgewählte Dateien importieren oder exportieren.';

  @override
  String get technicalSupportText => 'Verbindungsprobleme\nPrüfe dein Netzwerk und dann die Bootstrap-Knoten in den Netzwerkeinstellungen. Damit eine Nachricht zugestellt wird, benötigen beide Teilnehmer eine erreichbare Tox-Verbindung.\n\nMikrofon\nWenn sich das Mithören nicht starten lässt, prüfe in den Systemeinstellungen, ob DitMesh auf das Mikrofon zugreifen darf und das Mikrofon verfügbar ist. Wenn die Dekodierung unzuverlässig ist, bringe die Tonquelle näher heran.\n\nEin Problem melden\nNotiere Gerät, Betriebssystem, App-Version und die Schritte zum Reproduzieren. Veröffentliche keine privaten Nachrichten, Identitätsdateien, Passphrasen oder Sicherungen.';

  @override
  String get legalDocumentUnavailable => 'Dieses Dokument konnte nicht geladen werden.';

  @override
  String get firstChatNextTitle => 'Bereit für einen echten Kontakt?';

  @override
  String get firstChatChooseFriend => 'Freund auswählen';

  @override
  String get firstChatExchangeTitle => '4. CQ senden, hören, antworten';

  @override
  String get firstChatExchangeBody => 'Taste CQ an einen Freund. Bitte ihn, es anzuhören und eine Antwort zu tasten. Höre seine Antwort und vergleiche im Nachrichtenplayer den Originalrhythmus mit deinem eigenen Tempo.';

  @override
  String get firstChatReceiptBody => 'In der Warteschlange bedeutet lokal gespeichert; gesendet bedeutet vom Transport angenommen; zugestellt erfordert eine Empfangsbestätigung. In Gruppen bestätigt sie mindestens ein Mitglied, nicht dass alle zugehört haben.';

  @override
  String pendingReviewDismissAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiederhergestellte Nachrichten verwerfen?',
      one: 'Eine wiederhergestellte Nachricht verwerfen?',
    );
    return '$_temp0 Die lokalen Kopien zur Prüfung werden dauerhaft gelöscht.';
  }

  @override
  String get pendingReviewDismissed => 'Wiederhergestellte Nachricht verworfen.';

  @override
  String get pendingReviewUndo => 'Rückgängig';

  @override
  String get pendingReviewSaveError => 'Änderung konnte nicht gespeichert werden. Die Liste wurde beibehalten.';

  @override
  String get restoreXCurrentIdentity => 'Aktuelle Identität auf diesem Gerät';

  @override
  String get restoreXLockedIdentity => 'Gesperrt. Name und Fingerabdruck sind nicht verfügbar.';

  @override
  String get restoreXNoCurrentIdentity => 'Keine Identität auf diesem Gerät.';

  @override
  String get restoreXBackupIdentity => 'Identität in dieser Sicherung';

  @override
  String get restoreXPassphraseHelp => 'Gib die beim Erstellen dieser Sicherung gewählte Passphrase ein.';

  @override
  String get restoreXPendingReviewTitle => 'Wiederhergestellte Nachrichten zur Prüfung';

  @override
  String get groupInviteAcceptanceFailed => 'Einladung konnte nicht angenommen werden';

  @override
  String get groupInviteRetryAccept => 'Erneut annehmen';

  @override
  String get chatDraftOfflineQueue => 'Nach dem Senden wartet die Nachricht auf diesem Gerät, bis dein Kontakt online ist.';

  @override
  String get chatDraftQueued => 'Auf diesem Gerät in die Warteschlange gestellt.';

  @override
  String get chatKeyTouchHint => 'Halte die Taste auf dem Bildschirm';

  @override
  String get chatPaddleTouchHint => 'Halte eines der Paddles auf dem Bildschirm';

  @override
  String get keysSpace => 'Leertaste';

  @override
  String get keysLeftControl => 'Strg links';

  @override
  String get keysRightControl => 'Strg rechts';

  @override
  String get keysBindingUnchanged => 'Die bisherige Belegung bleibt erhalten.';

  @override
  String get backupXGoToPassphrase => 'Sicherungs-Passphrase festlegen';

  @override
  String get restoreXFirstConfirmTitle => 'Dieses Backup wiederherstellen?';

  @override
  String get restoreXFirstConfirmBody => 'Identität und Daten aus der Sicherung werden wiederhergestellt. Schließe DitMesh mit dieser Identität auf dem alten Gerät, bevor du die Wiederherstellung bestätigst. Danach versucht dieses Gerät, sich zu verbinden.';

  @override
  String get restoreXFirstConfirm => 'Wiederherstellung bestätigen';

  @override
  String get deliveryMessageTime => 'Nachrichtenzeit';

  @override
  String chatPracticeFromConversation(String name) {
    return 'Aus Unterhaltung: $name';
  }

  @override
  String get chatRefreshMembers => 'Mitglieder aktualisieren';

  @override
  String get pendingSendingUncancellable => 'Dieser Sendevorgang kann nicht mehr abgebrochen werden.';

  @override
  String get diagWaitForPeer => 'Warte auf den Kontakt oder prüfe die ausstehenden Nachrichten.';

  @override
  String get diagReconnectOwnNote => 'Nur dieses Gerät wird neu verbunden. Der Kontakt geht dadurch nicht online.';

  @override
  String get chatScanQrPermissionHelp => 'Der Kamerazugriff wurde verweigert. Erlaube DitMesh den Zugriff in den Systemeinstellungen oder füge die vollständige Tox-ID ein.';

  @override
  String get groupInviteReconnectHint => 'Dieses Gerät hat die Tox-Verbindung verloren. Warte auf die Verbindung und versuche es erneut.';

  @override
  String restoreXReviewAction(int count) {
    return '$count Nachrichten prüfen';
  }

  @override
  String get locationEnableHere => 'Aktiviere hier den Standortschalter, um den aktuellen Standort zu verwenden.';

  @override
  String chatSearchConversationScope(String name) {
    return 'In der Unterhaltung mit $name suchen';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return 'Sicherung gespeichert: $name';
  }

  @override
  String get accountBackupCopyLocation => 'Speicherort kopieren';

  @override
  String get accountNotificationsPermitted => 'Systembenachrichtigungen erlaubt';

  @override
  String workbenchDeleteClipTitle(String name) {
    return '„$name“ löschen?';
  }

  @override
  String get workbenchDeleteClipAndFile => 'Der gespeicherte Bereich und die Notiz sowie die lokale Aufnahme in DitMesh werden gelöscht. Die importierte Originaldatei bleibt erhalten.';

  @override
  String get workbenchDeleteClipOnly => 'Der gespeicherte Bereich und die Notiz werden entfernt. Aufnahmedateien bleiben erhalten.';

  @override
  String get workbenchRemovedClipAndFile => 'Clip und lokale Aufnahme gelöscht.';

  @override
  String get workbenchRemovedClip => 'Clip gelöscht. Die Aufnahmedatei wurde nicht gelöscht.';

  @override
  String get workbenchRemovedClipFileError => 'Der Clip wurde gelöscht. DitMesh konnte die lokale Aufnahme nicht löschen.';

  @override
  String get chatRejectRequestTitle => 'Diese Kontaktanfrage ablehnen?';

  @override
  String get chatRejectRequestBody => 'Diese und künftige Anfragen dieser Person werden ausgeblendet. Unter Kontakte → Abgelehnte Anfragen kannst du sie wieder zulassen.';

  @override
  String get chatRequestRejected => 'Anfrage abgelehnt. Weitere Anfragen kannst du unter Kontakte → Abgelehnte Anfragen verwalten.';

  @override
  String get chatRejectedRequests => 'Abgelehnte Anfragen';

  @override
  String get chatRejectedRequestsHelp => 'Anfragen von diesen öffentlichen Schlüsseln werden ausgeblendet. Neue Anfragen zuzulassen hebt eine Sperre nicht auf.';

  @override
  String get chatRejectedRequestsEmpty => 'Hier gibt es keine abgelehnten Absender.';

  @override
  String get chatAllowFutureRequests => 'Neue Anfragen zulassen';

  @override
  String get chatFutureRequestsAllowed => 'Anfragefilter entfernt. Eine separate Sperre bleibt bestehen.';

  @override
  String get moderationBlockRequestTitle => 'Diese Person blockieren?';

  @override
  String get moderationBlockRequestBody => 'Die Anfrage wird abgelehnt. Weitere Direktnachrichten, Kontaktanfragen und Gruppeneinladungen dieser Person werden hier ausgeblendet. Sie wird nicht benachrichtigt.';

  @override
  String get accountBackupShareClosed => 'Die Systemfreigabe wurde geschlossen. Du kannst die Sicherung erneut teilen.';

  @override
  String get nearbyHideSession => 'Diese Sitzung ausblenden';

  @override
  String get nearbySessionHidden => 'Diese Sitzung wurde ausgeblendet. Eine neue Sitzung dieser Person kann wieder erscheinen.';

  @override
  String get pendingReviewOpenConversation => 'Ursprünglichen Chat öffnen';

  @override
  String get pendingReviewMissingContact => 'Dieser Chat ist nicht verfügbar. Stelle den Kontakt wieder her oder füge ihn hinzu, bevor du erneut sendest.';

  @override
  String get pendingReviewMissingGroup => 'Diese Gruppe ist nicht verfügbar. Tritt ihr erneut bei, bevor du die Nachricht sendest.';

  @override
  String get pendingReviewIgnoreCopy => 'Diese Kopie verwerfen';

  @override
  String pendingReviewDismissedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count wiederhergestellte Kopien verworfen.',
      one: 'Eine wiederhergestellte Kopie verworfen.',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCompleteTitle => 'Diese Übung beenden?';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return 'Die Ergebnisse für $done von $total Runden bleiben auf diesem Gerät. Offene Runden bleiben offen. Runden und Ergebnisse können danach nicht mehr geändert werden.';
  }

  @override
  String get groupPracticeEnded => 'Übung beendet. Gespeicherte Runden und Ergebnisse sind schreibgeschützt.';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return 'Diese Aufnahme ist $actual lang. Die gespeicherten Ausschnitte benötigen mindestens $minimum. Wähle eine längere WAV-Datei, um die Originalbereiche zu erhalten.';
  }

  @override
  String get deliveryFailedNext => 'Öffne den Postausgang, um diese Nachricht erneut zu senden.';

  @override
  String get chatMemberLocations => 'Standorte der Mitglieder';

  @override
  String chatLocationShareGroup(String name) {
    return 'Aktuellen Standort an $name senden? Gruppenmitglieder können ihn speichern oder weiterleiten.';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return 'Geschätzte Genauigkeit: $meters m';
  }

  @override
  String get chatLocationMapsConfirm => 'Die ausgewählten Koordinaten werden möglicherweise an einen externen Kartendienst gesendet.';

  @override
  String get chatLiveLocationTitle => 'Live-Standort';

  @override
  String get chatLiveLocationShare => 'Live-Standort teilen';

  @override
  String get chatLiveLocationDetails => 'Nur die ausgewählten Personen erhalten Aktualisierungen. Wenn Sie die App verlassen oder ihr Fenster ausblenden, endet die Freigabe.';

  @override
  String get chatLiveLocationApproximate => 'Ungefährer Standort (Raster von etwa 1 km)';

  @override
  String get chatLiveLocationPrecise => 'Genauen Standort für diese Freigabe zulassen';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · $count ausgewählt · $remaining';
  }

  @override
  String get chatLiveLocationStart => 'Freigabe starten';

  @override
  String get chatLiveLocationStop => 'Freigabe beenden';

  @override
  String get chatLiveLocationUnsupported => 'Live-Standort ist in diesem Chat nicht verfügbar. Sie können einen einzelnen Standort senden.';

  @override
  String get chatLiveLocationNoPeers => 'Keine geeigneten Empfänger sind online.';

  @override
  String get chatLiveLocationWaiting => 'Warten, bis diese Person ihren Live-Standort teilt.';

  @override
  String chatLiveLocationReceived(String time) {
    return 'Live-Standort · empfangen um $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => 'Wählen Sie bis zu 32 aktuelle Gruppenmitglieder.';

  @override
  String get chatLiveLocationEnded => 'Die Live-Freigabe ist beendet.';

  @override
  String get chatLiveLocationShareOther => 'Beenden Sie die aktuelle Freigabe, bevor Sie eine neue starten.';

  @override
  String get chatLiveLocationUpdateUnavailable => 'Standortaktualisierung nicht verfügbar';

  @override
  String get chatLiveLocationGroupAudience => 'Die Gruppenmitglieder können sich ändern. Nur die bestätigten Personen erhalten diesen Live-Standort.';

  @override
  String get chatLiveLocationView => 'Live-Standort ansehen';

  @override
  String get chatLiveLocationUpdateSent => 'Standortaktualisierung gesendet.';

  @override
  String get chatLiveLocationWaitingForViewer => 'Warten, bis ein Empfänger die Standortseite öffnet.';

  @override
  String get chatLocationMapsAppleProviders => 'Apple Karten wird zuerst geöffnet. OpenStreetMap dient als Alternative.';

  @override
  String get chatLocationMapsSystemProviders => 'Ihre Standard-Karten-App wird zuerst geöffnet. OpenStreetMap dient als Alternative.';

  @override
  String get chatLocationMapsWebProvider => 'OpenStreetMap wird in Ihrem Browser geöffnet.';

  @override
  String get chatMemberLocationsOnMap => 'Mitgliederstandorte auf der Karte';

  @override
  String get chatMemberMapView => 'Karte';

  @override
  String get chatMemberListView => 'Liste';

  @override
  String get chatMemberMapFit => 'Alle Standorte anzeigen';

  @override
  String get chatMemberMapAccessibility => 'Karte der geteilten Mitgliederstandorte';

  @override
  String get chatMemberMapEmpty => 'Kein aktuelles Gruppenmitglied hat einen Standort geteilt.';

  @override
  String get chatMemberMapZoomIn => 'Vergrößern';

  @override
  String get chatMemberMapZoomOut => 'Verkleinern';

  @override
  String get nearbyNotSharing => 'Ungefährer Standort wird nicht geteilt';

  @override
  String get nearbySharingNow => 'Ungefährer Standort wird gerade geteilt';

  @override
  String nearbySharingUntil(String time) {
    return 'Ungefährer Standort wird bis spätestens $time geteilt';
  }

  @override
  String get chatLocationSnapshotType => 'Einmaliger Standort ohne Live-Aktualisierung';

  @override
  String get chatMemberMapSnapshotLegend => 'Einmalige Markierungen zeigen den zuletzt geteilten Standort.';

  @override
  String get chatMemberMapChoosePin => 'Tippe auf eine Markierung, um die Freigabezeit zu sehen.';
}
