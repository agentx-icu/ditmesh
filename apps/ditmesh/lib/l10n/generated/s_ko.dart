// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class SKo extends S {
  SKo([String locale = 'ko']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => '채팅';

  @override
  String get navGroups => '그룹';

  @override
  String get navMe => '내 정보';

  @override
  String get navReference => '참고';

  @override
  String get navChatDescription => 'Tox P2P를 통한 서버 없는 일대일 모스 통신.';

  @override
  String get navGroupsDescription => '그룹 통신망 — 여러 운용자가 하나의 채널을 공유하며 송신합니다.';

  @override
  String get navReferenceDescription => '문자표, 절차 부호, Q 부호, 약어와 양방향 변환기.';

  @override
  String get navMeDescription => '콜사인, Tox 신원 정보, 학습 진도와 설정.';

  @override
  String get shellOfflineBanner => '오프라인: Tox 네트워크에 연결되지 않았습니다. 온라인으로 돌아오면 메시지를 보냅니다.';

  @override
  String get actionOk => '확인';

  @override
  String get actionCancel => '취소';

  @override
  String get actionSave => '저장';

  @override
  String get actionDelete => '삭제';

  @override
  String get actionCopy => '복사';

  @override
  String get actionShare => '공유';

  @override
  String get actionRetry => '다시 시도';

  @override
  String get actionClose => '닫기';

  @override
  String get actionSearch => '검색';

  @override
  String get actionSettings => '설정';

  @override
  String get connectionConnecting => '연결 중…';

  @override
  String get connectionOnline => '온라인';

  @override
  String get connectionOffline => '오프라인';

  @override
  String get messageStatusPending => '이 기기에서 대기 중';

  @override
  String get messageStatusPendingDetail => '메시지가 기기에 저장되었습니다. 양쪽 앱이 실행 중이고 연결 가능하면 전송됩니다.';

  @override
  String get messageStatusSending => '전송 중';

  @override
  String get messageStatusSent => '전송됨';

  @override
  String get messageStatusUnconfirmed => '전송 여부를 확인할 수 없습니다. 다시 보내기 전에 받는 사람에게 확인하세요.';

  @override
  String get messageStatusFailed => '전송 실패';

  @override
  String get errorWrongPassword => '비밀번호가 올바르지 않습니다. 다시 시도하세요.';

  @override
  String get errorPeerOffline => '연락처가 오프라인입니다. 접속할 때까지 메시지가 이 기기에서 대기합니다.';

  @override
  String get errorInvalidToxId => '유효한 Tox ID가 아닙니다(16진수 문자 76개여야 합니다).';

  @override
  String get errorAlreadyFriend => '이 Tox ID는 이미 친구 목록에 있습니다.';

  @override
  String get errorOwnId => '본인의 Tox ID입니다.';

  @override
  String get errorGroupNotFound => '그룹을 찾을 수 없습니다.';

  @override
  String get errorMessageTooLong => '메시지가 Tox 메시지 한 건의 길이 제한을 초과합니다.';

  @override
  String get errorChatHistoryUnavailable => '채팅 기록을 저장할 수 없습니다. 기기 저장 공간을 확인하세요.';

  @override
  String get errorChatSendHistoryUnconfirmed => '메시지가 전송되었을 수 있으나 기록을 저장할 수 없습니다. 다시 보내기 전에 확인하세요.';

  @override
  String get errorUnknown => '문제가 발생했습니다';

  @override
  String get errorTeardownUnconfirmed => '이전 Tox 세션이 아직 완전히 종료되지 않았습니다. 잠시 후 다시 시도하거나 앱을 다시 시작하세요.';

  @override
  String get errorIdentityDeletionPending => '신원이 삭제되었습니다. 로컬 파일 정리가 보류 중입니다. 저장 공간을 확인하고 다시 시도하세요.';

  @override
  String get errorIdentityRecoveryPending => '이전 신원이 아직 복구를 기다리고 있습니다. 앱을 다시 시작해 재시도하거나, 신원 데이터를 삭제하고 처음부터 시작하세요.';

  @override
  String get languageTitle => '언어';

  @override
  String get languageSystemDefault => '시스템 기본값';

  @override
  String get languageSaveFailed => '언어 설정을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String learnLessonOf(int lesson, int total) {
    return '강의 $lesson / $total';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$total개 중 $correct개 정답';
  }

  @override
  String learnRoundOf(int round) {
    return '라운드 $round';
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
      other: '$count개 문자 송신 완료',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target을 놓쳤습니다';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target을 $answered로 잘못 들었습니다';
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
      other: '문자 $count개',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개 항목',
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
    return '건너뜀(모스 부호 없음): $chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Koch 학습 순서: $position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return '추정 $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID를 클립보드에 복사했습니다';

  @override
  String get accountShowQr => 'QR 코드 보기';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => '표시 이름';

  @override
  String get accountDisplayNameHint => '콜사인 또는 별명';

  @override
  String get accountDisplayNameRequired => '표시 이름을 입력하세요';

  @override
  String get accountStatusMessage => '상태 메시지';

  @override
  String get accountPassword => '비밀번호';

  @override
  String get accountPasswordOptional => '비밀번호(선택 사항)';

  @override
  String get accountConfirmPassword => '비밀번호 확인';

  @override
  String get accountPasswordsDoNotMatch => '비밀번호가 일치하지 않습니다';

  @override
  String get accountShowPassword => '비밀번호 표시';

  @override
  String get accountHidePassword => '비밀번호 숨기기';

  @override
  String get accountStrengthWeak => '약함: 8자 이상 사용하세요';

  @override
  String get accountStrengthFair => '보통: 12자 이상으로 여러 문자 종류를 섞으면 더 안전합니다';

  @override
  String get accountStrengthStrong => '강함';

  @override
  String get accountStartupInspecting => '신원 정보 확인 중…';

  @override
  String get accountStartupOpening => '신원 정보 여는 중…';

  @override
  String get accountStartupFailedTitle => '시작할 수 없습니다';

  @override
  String get accountStartupFailedBody => 'DitMesh가 신원 정보를 읽지 못했습니다. 변경된 내용은 없습니다. 다시 시도할 수 있습니다.';

  @override
  String get accountConnectionTapToReconnect => '탭하여 다시 연결';

  @override
  String get accountWelcomeTitle => '신원 정보는 이 기기에 저장됩니다';

  @override
  String get accountWelcomeIntro => 'DitMesh는 Tox 피어 투 피어 네트워크를 사용합니다. 가입 없이 기기에 저장된 키 쌍으로 신원을 만들 수 있습니다.';

  @override
  String get accountWelcomePointNoServer => '중앙 메시지 서버, 전화번호, 이메일이 필요하지 않습니다. 모스 부호로 직접 통신합니다.';

  @override
  String get accountWelcomePointTraining => '직선 키나 아이암빅 패들로 모스 부호를 입력해 개인 또는 그룹 채팅을 할 수 있습니다.';

  @override
  String get accountWelcomePointBackup => '다른 누구도 신원 정보를 복구해 줄 수 없습니다. 생성 후 바로 백업하세요. 백업이 없으면 기기를 잃을 때 신원 정보도 잃게 됩니다.';

  @override
  String get accountCreateIdentity => '신원 정보 생성';

  @override
  String get accountRestoreFromBackup => '백업에서 복원';

  @override
  String get accountCreateTitle => '내 신원 정보 생성';

  @override
  String get accountCreateBody => '다른 사람에게 보일 이름을 정하세요. 비밀번호는 이 기기의 신원 정보 파일을 암호화합니다. 비밀번호 없이 앱을 열려면 비워 두세요.';

  @override
  String get accountCreateButton => '생성';

  @override
  String get accountCreating => '생성 중…';

  @override
  String get accountBackupTitle => '지금 신원 정보를 백업하세요';

  @override
  String get accountBackupBody => '이 기기의 데이터를 잃고 사용할 수 있는 백업이 없다면 이 신원을 복구할 수 없습니다. 백업 파일과 암호문을 보관하세요.';

  @override
  String get accountBackupWhatIsInside => '백업 파일에는 비밀번호로 암호화된 신원 키와 학습 진도가 들어 있습니다. 이 기기 밖의 안전한 곳에 보관하세요.';

  @override
  String get accountBackupWhatIsInsidePlain => '백업 파일에는 암호화되지 않은 신원 키와 학습 진도가 들어 있습니다. 이 파일을 가진 사람은 누구나 당신의 신원을 사용할 수 있습니다. 키를 암호화하려면 먼저 비밀번호를 설정하고, 파일은 안전한 곳에 보관하세요.';

  @override
  String get accountPasswordScope => '비밀번호는 신원 키를 암호화합니다. 메시지 기록은 디스크에 암호화되지 않은 채로 남으며, 기기 암호화로 보호할 수 있습니다.';

  @override
  String get accountSectionNotifications => '알림';

  @override
  String get accountNotificationsSystemManaged => '알림 권한은 기기에서 관리합니다.';

  @override
  String get accountNotificationsEnable => '알림 표시';

  @override
  String get accountNotificationsEnableSubtitle => '새 메시지, 친구 요청, 그룹 초대';

  @override
  String get accountNotificationsContent => '메시지 내용 표시';

  @override
  String get accountNotificationsContentSubtitle => '끄면 메시지 알림에 대화 이름, 발신자, 본문과 모스 부호가 표시되지 않습니다. 잠금 화면 미리보기는 시스템 설정에 따릅니다.';

  @override
  String get accountNotificationsAllow => '알림 허용';

  @override
  String get accountNotificationsAllowSubtitle => '시스템에 알림 권한을 요청합니다';

  @override
  String get accountNotificationsBlocked => '시스템 설정에서 차단됨';

  @override
  String get accountNotificationsBlockedSubtitle => 'Android에서 설정 → 앱 → DitMesh → 알림을 열고 메시지 알림을 켜세요.';

  @override
  String get accountNotificationsDenied => '시스템 설정에서 DitMesh 알림이 꺼져 있습니다.';

  @override
  String get accountBackupSaveFile => '백업 파일 저장';

  @override
  String get accountBackupShareFile => '백업 파일 공유';

  @override
  String get accountBackupSaved => '백업을 저장했습니다. 선택한 위치에서 .mcqbackup 파일을 찾으세요.';

  @override
  String get accountBackupNotSaved => '이번 저장을 취소했습니다. 다시 내보낼 수 있습니다.';

  @override
  String get accountBackupShareReturned => '시스템 공유 화면을 열었습니다. 선택한 폴더나 공유 대상 앱에서 .mcqbackup 백업 파일을 확인하세요.';

  @override
  String get accountBackupFailed => '백업을 기록할 수 없습니다';

  @override
  String get accountBackupAcknowledge => '기기 데이터가 소실되고 백업이 없으면 신원을 복구할 수 없음을 이해합니다.';

  @override
  String get accountBackupContinue => 'DitMesh 시작';

  @override
  String get accountBackupShowQrHint => '친구는 Tox ID로 나를 추가합니다. 텍스트나 QR 코드로 공유할 수 있습니다.';

  @override
  String get accountRestoreTitle => '백업에서 복원';

  @override
  String get accountRestoreBody => 'DitMesh에서 내보낸 백업 파일을 선택하세요. 신원 정보에 비밀번호를 설정했다면 여기서 입력해야 합니다.';

  @override
  String get accountRestoreChooseFile => '백업 파일 선택';

  @override
  String get accountRestoreNoFile => '먼저 백업 파일을 선택하세요';

  @override
  String get accountRestoreButton => '복원';

  @override
  String get accountRestoring => '복원 중…';

  @override
  String get accountRestoreInvalidFile => '이 파일은 DitMesh 백업이 아닙니다.';

  @override
  String get accountRestoreReplacesWarning => '복원하면 이 기기의 현재 신원 정보가 교체됩니다.';

  @override
  String get accountUnlockTitle => '신원 정보 잠금 해제';

  @override
  String get accountUnlockBody => '신원 정보 파일이 암호화되어 있습니다. 계속하려면 비밀번호를 입력하세요.';

  @override
  String get accountUnlockButton => '잠금 해제';

  @override
  String get accountUnlocking => '잠금 해제 중…';

  @override
  String get accountUnlockRestoreInstead => '대신 백업에서 복원';

  @override
  String get accountMeNoIdentity => '신원 정보가 불러와지지 않았습니다';

  @override
  String get accountSectionAccount => '계정';

  @override
  String get accountSectionTraining => '훈련';

  @override
  String get accountSectionAbout => '앱 정보';

  @override
  String get meNoteBackgroundTitle => '휴대폰에서 메시지 받기';

  @override
  String get meNoteBackgroundBody => 'DitMesh는 푸시 서버가 없는 P2P 앱이므로 메시지를 받으려면 앱을 열어 두세요. 백그라운드에서는 휴대폰이 곧 DitMesh를 일시 중지합니다. 그동안 보낸 메시지는 상대 화면에 이미 전송됨으로 보일 수 있으며, DitMesh를 다시 열면 도착합니다.';

  @override
  String get meNoteScreenReaderTitle => '스크린 리더와 키잉';

  @override
  String get meNoteScreenReaderBody => '스크린 리더로는 수동 전건을 누르는 시간으로 단점과 장점을 칠 수 없습니다. 채팅에서는 전건의 \'단점\'·\'장점\' 동작을 쓰거나, 패들을 한 번 활성화할 때마다 한 요소씩 치거나, 물리 키보드로 키잉하세요.';

  @override
  String get accountSectionDanger => '위험한 작업';

  @override
  String get accountEditProfile => '프로필 편집';

  @override
  String get accountEditProfileBody => 'Tox 네트워크의 연락처에게 표시됩니다.';

  @override
  String get accountSetPassword => '비밀번호 설정';

  @override
  String get accountChangePassword => '비밀번호 변경';

  @override
  String get accountRemovePassword => '비밀번호 제거';

  @override
  String get accountCurrentPassword => '현재 비밀번호';

  @override
  String get accountNewPassword => '새 비밀번호';

  @override
  String get accountPasswordUpdated => '비밀번호가 변경되었습니다';

  @override
  String get accountPasswordRemoved => '비밀번호가 제거되었습니다';

  @override
  String get accountProfileUpdated => '프로필이 수정되었습니다';

  @override
  String get accountExportBackup => '백업 내보내기';

  @override
  String get accountExportBackupSubtitle => '신원 정보와 학습 진도를 파일에 저장';

  @override
  String get accountTrainingDefaults => '재생 및 훈련 기본 설정';

  @override
  String get accountTrainingDefaultsSubtitle => '속도, 음높이, Farnsworth 간격';

  @override
  String get accountAboutLicence => '라이선스';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => '소스 코드';

  @override
  String get accountAboutSourceCopied => '소스 코드 링크를 복사했습니다';

  @override
  String get accountAboutBackend => '백엔드';

  @override
  String get screenshotDemoBackend => '네트워크 상태를 모의로 표시하는 데모 세션';

  @override
  String get accountDeleteIdentity => '신원 정보 삭제';

  @override
  String get accountDeleteIdentitySubtitle => '이 기기에서 신원 정보, 기록과 학습 진도 삭제';

  @override
  String get accountDeleteDialogTitle => '이 신원 정보를 삭제할까요?';

  @override
  String get accountDeleteDialogBody => '이 기기에서 신원 정보, 채팅 기록과 학습 진도를 삭제합니다. 백업이 없으면 복구할 수 없습니다. 확인하려면 DELETE를 입력하세요.';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => 'DELETE 입력';

  @override
  String get accountDeleteButton => '삭제';

  @override
  String get accountRecoveryPendingDiscard => '복구 대기 중인 신원을 버리고 처음부터 시작';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return '백업 파일 선택됨($bytes바이트)';
  }

  @override
  String get chatSearchConversations => '대화 검색';

  @override
  String get chatNoConversations => '아직 대화가 없습니다';

  @override
  String get chatNoSearchResults => '일치하는 대화가 없습니다';

  @override
  String get chatPin => '고정';

  @override
  String get chatUnpin => '고정 해제';

  @override
  String get chatMarkRead => '읽음으로 표시';

  @override
  String get chatDelete => '삭제';

  @override
  String get chatDeleteConversationTitle => '대화를 삭제할까요?';

  @override
  String get chatDeleteConversationBody => '이 기기에 저장된 대화 기록이 삭제됩니다. Tox에는 사본이 없습니다.';

  @override
  String get chatDraftPrefix => '초안: ';

  @override
  String get chatSelectConversation => '대화 선택';

  @override
  String get chatContacts => '연락처';

  @override
  String get chatNoMessages => '아직 메시지가 없습니다. CQ를 보내 통신을 시작하세요.';

  @override
  String get chatTrainingMode => '훈련 모드';

  @override
  String get chatTrainingModeOn => '훈련 모드 켜짐: 텍스트 숨김';

  @override
  String get chatTrainingModeOff => '훈련 모드 꺼짐';

  @override
  String get chatAutoPlay => '받은 모스 부호 자동 재생';

  @override
  String get chatAutoPlayOn => '자동 재생 켜짐: 새 메시지가 도착하면 재생됩니다';

  @override
  String get chatAutoPlayOff => '자동 재생 꺼짐';

  @override
  String get chatReveal => '보기';

  @override
  String get chatHiddenText => '먼저 듣고 나서 보기';

  @override
  String get chatPlay => '모스 부호 재생';

  @override
  String get chatStop => '정지';

  @override
  String get chatPlaybackSettings => '재생 설정';

  @override
  String get chatCharacterSpeed => '문자 속도';

  @override
  String get chatFarnsworthSpeed => 'Farnsworth 속도';

  @override
  String get chatTone => '음높이';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => '회원';

  @override
  String get chatLeaveGroup => '그룹 나가기';

  @override
  String get chatLeaveGroupTitle => '이 그룹에서 나갈까요?';

  @override
  String get chatLeaveGroupBody => '더 이상 메시지를 받지 않습니다. 나중에 채팅 ID로 다시 참여할 수 있습니다.';

  @override
  String get chatLeave => '나가기';

  @override
  String get chatConferenceNote => '구형 회의: 여기서는 모스 전건 조작 메타데이터(v2)를 사용할 수 없습니다. 텍스트는 사용할 수 있습니다.';

  @override
  String get chatClearHistory => '기록 지우기';

  @override
  String get chatModeStraightKey => '수동 전건';

  @override
  String get chatModePaddles => '패들';

  @override
  String get chatKeyMessage => '전건으로 메시지를 입력하세요';

  @override
  String get chatSend => '보내기';

  @override
  String get chatTooLong => 'Tox 메시지 한 건의 길이 제한을 초과합니다';

  @override
  String get chatKeyHint => '전건 영역을 누르거나 스페이스 키를 누르세요';

  @override
  String get chatPaddleHint => '패들을 탭하거나 Ctrl을 누르세요(왼쪽: 단점, 오른쪽: 장점)';

  @override
  String get chatDeleteLast => '마지막 문자 삭제';

  @override
  String get chatNoFriends => '아직 친구가 없습니다. 상대방의 Tox ID로 추가하세요.';

  @override
  String get chatNoRequests => '대기 중인 요청이 없습니다';

  @override
  String get chatAddFriend => '친구 추가';

  @override
  String get chatMyToxId => '내 Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID(16진수 문자 76개)';

  @override
  String get chatRequestPublicKey => '요청자의 공개 키(16진수 64자)';

  @override
  String get chatToxIdInvalid => 'Tox ID는 정확히 76개의 16진수 문자여야 합니다';

  @override
  String get chatToxIdOwn => '본인의 Tox ID입니다';

  @override
  String get chatToxIdAlreadyFriend => '이미 친구 목록에 있습니다';

  @override
  String get chatRequestMessage => '메시지';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => '요청 보내기';

  @override
  String get chatRequestSent => '친구 요청을 보냈습니다';

  @override
  String get chatScanQr => 'QR 코드 스캔';

  @override
  String get chatScanQrDesktopHint => '이 플랫폼에서는 카메라로 스캔할 수 없습니다. Tox ID를 붙여넣으세요.';

  @override
  String get chatScanQrManualHint => '카메라를 사용할 수 없습니다. 전체 Tox ID를 붙여넣거나 다시 스캔하세요.';

  @override
  String get chatScanQrTitle => 'Tox ID 스캔';

  @override
  String get chatScanQrNotToxId => '이 QR 코드는 Tox ID가 아닙니다';

  @override
  String get chatAccept => '수락';

  @override
  String get chatReject => '거절';

  @override
  String get chatCopied => '클립보드에 복사했습니다';

  @override
  String get chatNoIdentity => '신원 정보가 불러와지지 않았습니다';

  @override
  String get chatRemoveFriend => '친구 삭제';

  @override
  String get chatRemoveFriendTitle => '이 친구를 삭제할까요?';

  @override
  String get chatRemoveFriendBody => '상대방이 더 이상 나에게 메시지를 보낼 수 없습니다.';

  @override
  String get chatRemove => '삭제';

  @override
  String get chatNoGroups => '아직 그룹이 없습니다. 그룹을 만들거나 채팅 ID로 참여하세요.';

  @override
  String get chatCreateGroup => '그룹 만들기';

  @override
  String get chatJoinGroup => '그룹 참여';

  @override
  String get chatGroupName => '그룹 이름';

  @override
  String get chatGroupNameRequired => '그룹 이름을 입력하세요';

  @override
  String get chatAdvanced => '고급';

  @override
  String get chatLegacyConference => '구형 회의(이전 클라이언트용)';

  @override
  String get chatLegacyConferenceHint => '권장하지 않음: 고정 채팅 ID와 모스 메타데이터가 없습니다.';

  @override
  String get chatCreate => '만들기';

  @override
  String get chatChatIdLabel => '채팅 ID(16진수 문자 64개)';

  @override
  String get chatChatIdInvalid => '채팅 ID는 정확히 64개의 16진수 문자여야 합니다';

  @override
  String get chatPassword => '비밀번호(선택 사항)';

  @override
  String get chatJoin => '참여';

  @override
  String get chatJoinRequested => '참여 중 — 회원을 찾으면 그룹이 표시됩니다.';

  @override
  String get chatConferenceBadge => '회의';

  @override
  String get chatCopyChatId => '채팅 ID 복사';

  @override
  String get learnContinueLesson => '강의 계속하기';

  @override
  String get learnSettings => '훈련 설정';

  @override
  String get learnIdentityRequired => '훈련을 시작하려면 신원 정보를 생성하거나 잠금을 해제하세요. 진도는 신원 정보와 함께 저장되며 백업에도 포함됩니다.';

  @override
  String get learnProgressSaveFailed => '진행 상황을 저장하지 못했습니다. DitMesh를 닫기 전까지는 이번 결과가 유지됩니다.';

  @override
  String get toolsTitle => '무선 도구';

  @override
  String get toolsGridTitle => '그리드 로케이터';

  @override
  String get toolsGridHint => '좌표를 로케이터로 변환하고 거리와 안테나 방위각 확인';

  @override
  String get toolsBandsTitle => '주파수 대역과 안테나';

  @override
  String get toolsBandsHint => '주파수가 속한 대역, 파장과 다이폴 길이 확인';

  @override
  String get toolsSpeedTitle => 'CW 속도';

  @override
  String get toolsSpeedHint => 'WPM을 단점 길이, 간격과 분당 문자 수로 변환';

  @override
  String get toolsRstTitle => 'RST 신호 보고';

  @override
  String get toolsRstHint => '신호 보고를 구성하고 각 숫자의 의미 확인';

  @override
  String get toolsClockTitle => 'UTC 시계';

  @override
  String get toolsClockHint => '로그에 쓰는 UTC 시간과 현지 시간을 함께 표시';

  @override
  String get toolsGridFromCoordinates => '좌표로 계산';

  @override
  String get toolsGridLatitude => '위도';

  @override
  String get toolsGridLongitude => '경도';

  @override
  String get toolsGridCoordinatesHelp => '십진수 도 단위로 입력하세요. 남위와 서경은 음수입니다';

  @override
  String get toolsGridInvalidCoordinates => '위도는 -90~90, 경도는 -180~180';

  @override
  String get toolsGridLocator => '로케이터';

  @override
  String get toolsGridDistanceSection => '거리와 방위각';

  @override
  String get toolsGridMine => '내 로케이터';

  @override
  String get toolsGridTheirs => '상대방 로케이터';

  @override
  String get toolsGridInvalidLocator => '2, 4, 6 또는 8자로 입력하세요. 예: OM89ex';

  @override
  String get toolsGridCenter => '그리드 중심';

  @override
  String get toolsGridDistance => '거리';

  @override
  String get toolsGridShortPath => '단경로 방위각';

  @override
  String get toolsGridLongPath => '장경로 방위각';

  @override
  String get toolsBandsFrequency => '주파수(MHz)';

  @override
  String get toolsBandsInvalidFrequency => '0보다 큰 주파수를 입력하세요';

  @override
  String toolsBandsRegionLabel(int number) {
    return '제$number지역';
  }

  @override
  String get toolsBandsRegionHelp => '1: 유럽, 아프리카, 중동 — 2: 아메리카 — 3: 아시아·태평양';

  @override
  String toolsBandsInBand(String band) {
    return '$band 아마추어 무선 대역에 포함';
  }

  @override
  String get toolsBandsOutOfBand => '아마추어 무선 대역 밖';

  @override
  String get toolsBandsWavelength => '파장';

  @override
  String get toolsBandsDipole => '반파장 다이폴(전체 길이)';

  @override
  String get toolsBandsQuarterWave => '1/4파장 수직 안테나';

  @override
  String get toolsBandsAntennaNote => '길이에 0.95 단축 계수가 반영되어 있습니다. 공진하도록 길이를 조정하세요.';

  @override
  String get toolsBandsTable => '주파수 대역 경계';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => 'ITU의 주파수 분배입니다. 면허와 국가별 주파수 계획에 따라 허용 범위가 더 좁을 수 있습니다.';

  @override
  String get toolsSpeedCharacter => '문자 속도';

  @override
  String get toolsSpeedFarnsworth => 'Farnsworth 간격';

  @override
  String get toolsSpeedOverall => '전체 속도';

  @override
  String get toolsSpeedDit => '단점';

  @override
  String get toolsSpeedDah => '장점';

  @override
  String get toolsSpeedCharGap => '문자 사이 간격';

  @override
  String get toolsSpeedWordGap => '단어 사이 간격';

  @override
  String get toolsSpeedCpm => '분당 문자 수';

  @override
  String get toolsSpeedParis => 'PARIS 한 단어 송신 시간';

  @override
  String get toolsRstReadability => '명료도(R)';

  @override
  String get toolsRstStrength => '신호 강도(S)';

  @override
  String get toolsRstTone => '음질(T)';

  @override
  String get toolsRstReport => '보고';

  @override
  String get toolsRstCut => '대회용 약식 표기';

  @override
  String get toolsRstPhone => '음성 통신(음질 항목 없음)';

  @override
  String get toolsRstR1 => '알아들을 수 없음';

  @override
  String get toolsRstR2 => '겨우 알아들을 수 있으며 가끔 단어가 들림';

  @override
  String get toolsRstR3 => '상당히 어렵지만 알아들을 수 있음';

  @override
  String get toolsRstR4 => '거의 어려움 없이 알아들을 수 있음';

  @override
  String get toolsRstR5 => '완전히 알아들을 수 있음';

  @override
  String get toolsRstS1 => '미약하여 겨우 감지됨';

  @override
  String get toolsRstS2 => '매우 약함';

  @override
  String get toolsRstS3 => '약함';

  @override
  String get toolsRstS4 => '보통';

  @override
  String get toolsRstS5 => '비교적 양호함';

  @override
  String get toolsRstS6 => '양호함';

  @override
  String get toolsRstS7 => '비교적 강함';

  @override
  String get toolsRstS8 => '강함';

  @override
  String get toolsRstS9 => '매우 강함';

  @override
  String get toolsRstT1 => '매우 거칠고 폭이 넓은 미정류 교류음';

  @override
  String get toolsRstT2 => '매우 거칠고 날카로우며 폭이 넓은 교류음';

  @override
  String get toolsRstT3 => '거친 음, 정류되었으나 평활화되지 않음';

  @override
  String get toolsRstT4 => '거친 음이나 약간의 평활화 흔적이 있음';

  @override
  String get toolsRstT5 => '평활화되었으나 리플 변조가 심함';

  @override
  String get toolsRstT6 => '평활화되었으나 뚜렷한 리플이 있음';

  @override
  String get toolsRstT7 => '거의 순수한 음이나 약간의 리플이 있음';

  @override
  String get toolsRstT8 => '거의 완벽한 음으로 아주 약한 변조 흔적이 있음';

  @override
  String get toolsRstT9 => '완벽한 음으로 리플이 전혀 없음';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => '현지 시간';

  @override
  String get toolsClockNote => '로그와 QSL 카드에는 UTC를 사용합니다.';

  @override
  String get toolsPowerTitle => '전력과 dB';

  @override
  String get toolsPowerHint => '와트와 dBm 변환, dB를 배율로, S 미터 환산';

  @override
  String get toolsPowerSection => '전력 레벨';

  @override
  String get toolsPowerValue => '전력';

  @override
  String get toolsPowerInvalid => '0보다 큰 전력을 입력하세요';

  @override
  String get toolsPowerLevel => '레벨';

  @override
  String get toolsPowerSMeterHf => 'S 미터 (30 MHz 미만)';

  @override
  String get toolsPowerSMeterVhf => 'S 미터 (30 MHz 이상)';

  @override
  String get toolsPowerSMeterNote => 'IARU 제1지역 기준: HF에서 S9는 -73 dBm, VHF에서는 -93 dBm이며 1 S 단위는 6 dB입니다.';

  @override
  String get toolsPowerRatioSection => 'dB를 배율로';

  @override
  String get toolsPowerDb => '이득 또는 손실 (dB)';

  @override
  String get toolsPowerRatio => '전력 배율';

  @override
  String get toolsPowerVoltageRatio => '전압 배율';

  @override
  String get toolsPowerSUnits => 'S 단위';

  @override
  String get toolsPowerDbNote => '전력이 두 배면 +3 dB, 열 배면 +10 dB입니다. 1 S 단위가 6 dB이므로 10 dB를 올려도 상대방에게는 2 S 단위가 안 됩니다.';

  @override
  String get toolsSwrTitle => 'SWR';

  @override
  String get toolsSwrHint => '전력 측정값이나 임피던스로 정재파비와 반사 손실 계산';

  @override
  String get toolsSwrFromPower => '진행파·반사파 전력으로';

  @override
  String get toolsSwrForward => '진행파 전력 (W)';

  @override
  String get toolsSwrReflected => '반사파 전력 (W)';

  @override
  String get toolsSwrInvalidPower => '진행파 전력은 0보다 크고, 반사파 전력은 0 이상 진행파 전력 이하여야 합니다';

  @override
  String get toolsSwrRatio => 'SWR';

  @override
  String get toolsSwrReturnLoss => '반사 손실';

  @override
  String get toolsSwrReflectedShare => '반사 전력 비율';

  @override
  String get toolsSwrMismatchLoss => '부정합 손실';

  @override
  String get toolsSwrCoefficient => '반사 계수';

  @override
  String get toolsSwrFromImpedance => '부하 임피던스로';

  @override
  String get toolsSwrResistance => '저항 R (Ω)';

  @override
  String get toolsSwrReactance => '리액턴스 X (Ω)';

  @override
  String get toolsSwrReference => '급전선 임피던스 Z₀ (Ω)';

  @override
  String get toolsSwrInvalidImpedance => '저항은 0 이상, 급전선 임피던스는 0보다 커야 합니다';

  @override
  String get toolsSwrNote => '1.5:1 미만이면 아주 좋고 2:1도 대부분의 무전기에 문제없습니다. 많은 무전기가 3:1을 넘으면 출력을 줄입니다.';

  @override
  String get toolsSunTitle => '일출과 그레이 라인';

  @override
  String get toolsSunHint => '내 로케이터와 상대 로케이터의 오늘 일출·정오·일몰 (UTC)';

  @override
  String get toolsSunDate => '오늘 (UTC)';

  @override
  String get toolsSunSunrise => '일출';

  @override
  String get toolsSunNoon => '태양 정오';

  @override
  String get toolsSunSunset => '일몰';

  @override
  String get toolsSunDayLength => '낮의 길이';

  @override
  String get toolsSunPolarDay => '하루 종일 해가 지지 않습니다 (백야)';

  @override
  String get toolsSunPolarNight => '하루 종일 해가 뜨지 않습니다 (극야)';

  @override
  String get toolsSunNote => '그레이 라인: 일출과 일몰 전후 약 30분 동안 낮은 밴드가 밤낮 경계선을 따라 열립니다. 경로 양 끝을 비교하세요.';

  @override
  String get toolsBeaconsTitle => 'NCDXF 비컨';

  @override
  String get toolsBeaconsHint => '지금 20 m~10 m 각 주파수에서 송신 중인 IARU 비컨과 그 위치';

  @override
  String get toolsBeaconsOnAir => '현재 송신 중';

  @override
  String get toolsBeaconsSlotRemaining => '슬롯 종료까지';

  @override
  String get toolsBeaconsLocatorHelp => '내 로케이터를 입력하면 각 비컨까지의 방위와 거리가 표시됩니다.';

  @override
  String get toolsBeaconsSchedule => '전체 비컨';

  @override
  String get toolsBeaconsOnAirNow => '송신 중';

  @override
  String toolsBeaconsNextIn(String time) {
    return '$time 후 20 m에서 송신';
  }

  @override
  String get toolsBeaconsNote => '각 비컨은 22 WPM CW로 호출부호를 보낸 뒤 100 W, 10 W, 1 W, 0.1 W로 1초짜리 장점을 보냅니다. 10초마다 다음 밴드로 올라가며 3분에 한 바퀴 돕니다. 시각은 이 기기의 시계를 따릅니다.';

  @override
  String get toolsBeaconsPlace4u1un => '유엔, 뉴욕';

  @override
  String get toolsBeaconsPlaceVe8at => '이누빅, 캐나다 노스웨스트 준주';

  @override
  String get toolsBeaconsPlaceW6wx => '우뭄훔산, 캘리포니아';

  @override
  String get toolsBeaconsPlaceKh6rs => '마우이, 하와이';

  @override
  String get toolsBeaconsPlaceZl6b => '마스터턴, 뉴질랜드';

  @override
  String get toolsBeaconsPlaceVk6rbp => '롤리스톤, 서호주';

  @override
  String get toolsBeaconsPlaceJa2igy => '아사마산, 일본';

  @override
  String get toolsBeaconsPlaceRr9o => '노보시비르스크, 러시아';

  @override
  String get toolsBeaconsPlaceVr2b => '홍콩';

  @override
  String get toolsBeaconsPlace4s7b => '콜롬보, 스리랑카';

  @override
  String get toolsBeaconsPlaceZs6dn => '프리토리아, 남아프리카';

  @override
  String get toolsBeaconsPlace5z4b => '키쿠유, 케냐';

  @override
  String get toolsBeaconsPlace4x6tu => '텔아비브, 이스라엘';

  @override
  String get toolsBeaconsPlaceOh2b => '로야, 핀란드';

  @override
  String get toolsBeaconsPlaceCs3b => '마데이라, 포르투갈';

  @override
  String get toolsBeaconsPlaceLu4aa => '부에노스아이레스, 아르헨티나';

  @override
  String get toolsBeaconsPlaceOa4b => '리마, 페루';

  @override
  String get toolsBeaconsPlaceYv5b => '카라카스, 베네수엘라';

  @override
  String get toolsFeedlineTitle => '급전선 손실';

  @override
  String get toolsFeedlineHint => '동축 케이블 손실, 무전기 쪽 SWR, λ/4·λ/2 선로 길이';

  @override
  String get toolsFeedlineCable => '케이블';

  @override
  String get toolsFeedlineLength => '길이 (m)';

  @override
  String get toolsFeedlineFrequency => '주파수 (MHz)';

  @override
  String get toolsFeedlineSwr => '안테나 쪽 SWR';

  @override
  String get toolsFeedlinePower => '급전선 입력 전력 (W)';

  @override
  String get toolsFeedlineInvalid => '길이는 0 이상, 주파수와 전력은 0 초과, SWR은 1 이상이어야 합니다';

  @override
  String get toolsFeedlineMatchedLoss => '정합 시 손실';

  @override
  String get toolsFeedlineTotalLoss => '이 SWR에서의 손실';

  @override
  String get toolsFeedlineSwrAtRadio => '무전기 쪽에서 보이는 SWR';

  @override
  String get toolsFeedlinePowerAtAntenna => '안테나에 도달하는 전력';

  @override
  String get toolsFeedlineElectricalLength => '전기적 길이';

  @override
  String get toolsFeedlineSections => '이 주파수에서의 선로 길이';

  @override
  String get toolsFeedlineImpedance => '임피던스';

  @override
  String get toolsFeedlineVelocityFactor => '속도 계수';

  @override
  String get toolsFeedlineQuarterWave => '1/4 파장 (λ/4)';

  @override
  String get toolsFeedlineHalfWave => '1/2 파장 (λ/2)';

  @override
  String get toolsFeedlineNote => '감쇠는 공칭값이며 실제 케이블, 커넥터, 노화로 더 늘어납니다. SWR을 포함한 손실은 반사 전력이 선로를 오가며 추가로 잃는 양을 포함합니다.';

  @override
  String get toolsLinkTitle => '링크 버짓';

  @override
  String get toolsLinkHint => '전파 가시거리, 자유 공간 손실, 상대방이 받는 신호';

  @override
  String get toolsLinkHorizonSection => '전파 가시거리';

  @override
  String get toolsLinkHeightA => '내 안테나 높이 (m)';

  @override
  String get toolsLinkHeightB => '상대 안테나 높이 (m)';

  @override
  String get toolsLinkInvalidHeight => '높이는 0 이상이어야 합니다';

  @override
  String get toolsLinkHorizonA => '내 가시거리';

  @override
  String get toolsLinkHorizonB => '상대 가시거리';

  @override
  String get toolsLinkLineOfSight => '가시선 통달 거리';

  @override
  String get toolsLinkPathSection => '전파 경로';

  @override
  String get toolsLinkPower => '송신 전력 (W)';

  @override
  String get toolsLinkTxLoss => '급전선 손실 (dB)';

  @override
  String get toolsLinkTxGain => '내 안테나 이득 (dBi)';

  @override
  String get toolsLinkRxGain => '상대 안테나 이득 (dBi)';

  @override
  String get toolsLinkFrequency => '주파수 (MHz)';

  @override
  String get toolsLinkDistance => '거리 (km)';

  @override
  String get toolsLinkInvalid => '전력, 주파수, 거리는 0 초과, 급전선 손실은 0 이상, 이득은 숫자여야 합니다';

  @override
  String get toolsLinkEirp => 'EIRP';

  @override
  String get toolsLinkErp => 'ERP';

  @override
  String get toolsLinkPathLoss => '자유 공간 손실';

  @override
  String get toolsLinkReceived => '상대방이 받는 신호';

  @override
  String get toolsLinkReceivedVoltage => '상대방 쪽 전압 (50 Ω)';

  @override
  String get toolsLinkSMeter => 'S 미터';

  @override
  String get toolsLinkBeyondHorizon => '두 안테나 높이에서의 전파 가시거리를 넘어섭니다';

  @override
  String get toolsLinkNote => '자유 공간 값입니다. 지형, 건물, 나무, 지면이 손실을 더하므로 최상의 경우로 보십시오. ERP는 다이폴 기준, EIRP는 등방성 안테나 기준이며 2.15 dB 차이입니다.';

  @override
  String get toolsCircuitTitle => 'RF 회로';

  @override
  String get toolsCircuitHint => 'LC 공진과 리액턴스, 감쇠기, 임피던스 패드';

  @override
  String get toolsCircuitResonanceSection => '공진 회로';

  @override
  String get toolsCircuitFrequency => '주파수 (MHz)';

  @override
  String get toolsCircuitInductance => '인덕턴스 (µH)';

  @override
  String get toolsCircuitCapacitance => '커패시턴스 (pF)';

  @override
  String get toolsCircuitInductanceResult => '인덕턴스';

  @override
  String get toolsCircuitCapacitanceResult => '커패시턴스';

  @override
  String get toolsCircuitResonanceHelp => '두 값을 입력하면 나머지를 계산합니다.';

  @override
  String get toolsCircuitInvalid => '값은 0보다 커야 합니다';

  @override
  String get toolsCircuitResonantFrequency => '공진 주파수';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return '$frequency에서의 유도성 리액턴스';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return '$frequency에서의 용량성 리액턴스';
  }

  @override
  String get toolsCircuitAttenuatorSection => '감쇠기';

  @override
  String get toolsCircuitAttenuation => '감쇠량 (dB)';

  @override
  String get toolsCircuitImpedance => '임피던스 (Ω)';

  @override
  String get toolsCircuitPiSeries => 'π형: 직렬 저항';

  @override
  String get toolsCircuitPiShunt => 'π형: 양단 접지 저항';

  @override
  String get toolsCircuitTeeSeries => 'T형: 양단 직렬 저항';

  @override
  String get toolsCircuitTeeShunt => 'T형: 접지 저항';

  @override
  String get toolsCircuitPadSection => '최소 손실 패드';

  @override
  String get toolsCircuitPadHigh => '높은 쪽 임피던스 (Ω)';

  @override
  String get toolsCircuitPadLow => '낮은 쪽 임피던스 (Ω)';

  @override
  String get toolsCircuitPadInvalid => '두 임피던스는 0보다 크고 서로 달라야 합니다';

  @override
  String get toolsCircuitPadSeries => '직렬 저항 (높은 쪽)';

  @override
  String get toolsCircuitPadShunt => '병렬 저항 (낮은 쪽)';

  @override
  String get toolsCircuitPadLoss => '손실';

  @override
  String get toolsCircuitNote => '저항값은 계산값 그대로입니다. 가장 가까운 표준값을 고르고 계측기로 확인하십시오. 패드는 저항만으로 두 임피던스를 맞추는 최소 손실 구성이며 75 Ω→50 Ω에서 5.7 dB입니다.';

  @override
  String get toolsMatchTitle => 'L형 매칭';

  @override
  String get toolsMatchHint => '안테나를 급전선에 맞추는 코일과 커패시터 값';

  @override
  String get toolsMatchFrequency => '주파수 (MHz)';

  @override
  String get toolsMatchResistance => '안테나 저항 R (Ω)';

  @override
  String get toolsMatchReactance => '안테나 리액턴스 X (Ω)';

  @override
  String get toolsMatchReference => '급전선 임피던스 Z₀ (Ω)';

  @override
  String get toolsMatchInvalid => '주파수, 저항, 급전선 임피던스는 0 초과, 리액턴스는 숫자여야 합니다';

  @override
  String get toolsMatchSwrBefore => '매칭 전 SWR';

  @override
  String get toolsMatchAlreadyMatched => '이미 정합되어 회로가 필요 없습니다.';

  @override
  String toolsMatchSolution(int index, String kind) {
    return '해 $index · $kind';
  }

  @override
  String get toolsMatchLowPass => '저역 통과';

  @override
  String get toolsMatchHighPass => '고역 통과';

  @override
  String get toolsMatchSeriesAtAntenna => '안테나와 직렬';

  @override
  String get toolsMatchSeriesAtRadio => '무전기와 직렬';

  @override
  String get toolsMatchShuntAcrossAntenna => '안테나 쪽에 병렬';

  @override
  String get toolsMatchShuntAcrossRadio => '무전기 쪽에 병렬';

  @override
  String get toolsMatchQ => '부하 Q';

  @override
  String get toolsMatchNoElement => '여기에는 부품이 필요 없음';

  @override
  String get toolsMatchNote => '부품은 무손실로 가정합니다. \'직렬\'은 양쪽 사이에, \'병렬\'은 선로와 접지 사이에 넣습니다. 저역 통과형은 고조파도 억제하고, 고역 통과형은 부품이 더 작은 경우가 많습니다.';

  @override
  String get learnReceiveTitle => '수신';

  @override
  String get learnListen => '재생 중';

  @override
  String get learnReady => '준비 완료';

  @override
  String get learnReplay => '다시 재생';

  @override
  String get learnAnswerHint => '들은 내용을 입력하세요';

  @override
  String get learnSubmit => '정답 확인';

  @override
  String get learnNext => '다음';

  @override
  String get learnFinish => '종료';

  @override
  String get learnDone => '완료';

  @override
  String get learnBackspace => '삭제';

  @override
  String get learnSpace => '공백';

  @override
  String get learnSent => '송신 내용';

  @override
  String get learnYourCopy => '받아쓴 내용';

  @override
  String get learnRoundPerfect => '모두 정확히 받아썼습니다!';

  @override
  String get learnSessionSummary => '연습 요약';

  @override
  String get learnLessonPassed => '강의 통과';

  @override
  String get learnLessonNotPassed => '계속 연습하세요: 정답률 90%면 다음 문자가 열립니다';

  @override
  String get learnWeakChars => '더 연습할 문자';

  @override
  String get learnConfusions => '혼동한 문자';

  @override
  String get learnNoFeedbackWarning => '소리, 화면 깜박임과 진동이 모두 꺼져 있습니다. 대신 화면을 깜박입니다.';

  @override
  String get learnStraightKeyLabel => '전건';

  @override
  String get learnDitLabel => '단점';

  @override
  String get learnDahLabel => '장점';

  @override
  String get learnSettingsTitle => '훈련 설정';

  @override
  String get learnCharacterSpeed => '문자 속도';

  @override
  String get learnFarnsworth => 'Farnsworth 간격';

  @override
  String get learnFarnsworthHelp => '문자는 빠르게 유지하고 문자 사이 간격을 이 속도에 맞춰 늘립니다.';

  @override
  String get learnEffectiveSpeed => '실효 속도';

  @override
  String get learnTone => '음높이';

  @override
  String get learnPlaySample => '예시 재생';

  @override
  String get learnSessionLength => '연습 길이';

  @override
  String get learnFeedback => '피드백';

  @override
  String get learnSound => '소리';

  @override
  String get learnFlash => '화면 깜박임';

  @override
  String get learnHaptic => '진동';

  @override
  String get referenceReferenceTitle => '모스 부호 참고 자료';

  @override
  String get referenceTranslatorTitle => '변환기';

  @override
  String get referencePlay => '재생';

  @override
  String get referenceStop => '정지';

  @override
  String get referenceClear => '지우기';

  @override
  String get referenceClose => '닫기';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => '문자, 절차 부호, Q 부호 검색…';

  @override
  String get referenceClearSearch => '검색 지우기';

  @override
  String get referenceNoResults => '검색과 일치하는 항목이 없습니다.';

  @override
  String get referenceCategories => '모든 분류';

  @override
  String get referenceSectionAlphabet => '문자표';

  @override
  String get referenceSectionPunctuation => '문장 부호';

  @override
  String get referenceSectionProsigns => '절차 부호';

  @override
  String get referenceSectionQCodes => 'Q 부호';

  @override
  String get referenceSectionAbbreviations => 'CW 약어';

  @override
  String get referenceSectionKoch => 'Koch 학습 순서';

  @override
  String get referenceAlphabetHint => '카드를 선택하면 해당 문자의 소리를 듣고, 암기법이 있으면 확인할 수 있습니다.';

  @override
  String get referenceKochHint => 'Koch 방식으로 문자를 배우는 순서입니다(LCWO 순서). K와 M으로 시작하고 받아쓰기 정답률이 90%에 도달하면 문자를 하나 추가합니다.';

  @override
  String get referenceMnemonicTitle => '암기법';

  @override
  String get referenceMeaningLabel => '의미';

  @override
  String get referencePlaybackSettings => '재생 설정';

  @override
  String get referenceCharacterSpeed => '문자 속도';

  @override
  String get referenceFarnsworth => 'Farnsworth 간격';

  @override
  String get referenceFarnsworthHelp => '문자 속도는 유지하고 간격을 실효 속도에 맞춰 늘립니다.';

  @override
  String get referenceEffectiveSpeed => '실효 속도';

  @override
  String get referenceTone => '음높이';

  @override
  String get referenceModeTextToMorse => '텍스트 → 모스 부호';

  @override
  String get referenceModeMorseToText => '모스 부호 → 텍스트';

  @override
  String get referenceModeKey => '전건 송신';

  @override
  String get referenceTextInputLabel => '텍스트';

  @override
  String get referenceTextInputHint => '부호로 변환할 텍스트 입력…';

  @override
  String get referencePatternOutputLabel => '모스 부호';

  @override
  String get referenceCopyPattern => '부호 복사';

  @override
  String get referencePatternCopied => '부호를 복사했습니다';

  @override
  String get referencePatternInputLabel => '모스 부호';

  @override
  String get referencePatternInputHint => '.과 -를 입력하고 문자 사이는 공백, 단어 사이는 /로 구분하세요';

  @override
  String get referenceTextOutputLabel => '텍스트';

  @override
  String get referenceCopyText => '텍스트 복사';

  @override
  String get referenceTextCopied => '텍스트를 복사했습니다';

  @override
  String get referenceUnknownPatternHelp => '대응하는 문자가 없는 부호는 <pattern>으로 표시됩니다.';

  @override
  String get referenceKeypadDit => '단점';

  @override
  String get referenceKeypadDah => '장점';

  @override
  String get referenceKeypadCharGap => '문자 간격';

  @override
  String get referenceKeypadWordGap => '단어 간격';

  @override
  String get referenceKeypadBackspace => '백스페이스';

  @override
  String get referenceKeyHint => '전건을 길게 눌러 송신하세요. 키보드에서는 스페이스 키를 길게 누르세요.';

  @override
  String get referenceKeyLabel => '전건';

  @override
  String get referenceKeyDecodedLabel => '해독 결과';

  @override
  String get referenceKeyPendingLabel => '송신 중';

  @override
  String get listenTitle => '듣기';

  @override
  String get listenStart => '시작';

  @override
  String get listenStop => '정지';

  @override
  String get listenStarting => '마이크 시작 중…';

  @override
  String get listenClear => '텍스트 지우기';

  @override
  String get listenCopy => '텍스트 복사';

  @override
  String get listenCopied => '해독된 텍스트를 복사했습니다';

  @override
  String get listenSettings => '듣기 설정';

  @override
  String get listenDecoded => '실시간 해독';

  @override
  String get listenEmptyHint => '마이크를 모스 부호 소리 쪽으로 향하게 하세요. 해독된 텍스트가 여기에 표시됩니다.';

  @override
  String get listenIdleHint => '「시작」을 탭하여 모스 부호 소리를 들어 보세요.';

  @override
  String get listenNotListening => '수신 중이 아님';

  @override
  String get listenPending => '수신 중';

  @override
  String get listenSpeed => '속도';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => '신호';

  @override
  String get listenToneOn => '소리 감지';

  @override
  String get listenTone => '음 주파수';

  @override
  String get listenToneLocked => '톤 잠김';

  @override
  String get listenToneSearching => '탐색 중';

  @override
  String get listenToneManual => '수동';

  @override
  String get listenAutoTune => '자동 동조';

  @override
  String get listenAutoTuneHelp => '400–1000 Hz 범위에서 가장 강한 음을 추적합니다. 슬라이더를 움직이면 수동으로 동조할 수 있습니다.';

  @override
  String get listenRetune => '자동';

  @override
  String get listenBlockSize => '분석 블록';

  @override
  String get listenBlockSizeHelp => '블록이 작을수록 단점과 장점의 경계를 정확히 찾지만 잡음에 더 민감해집니다. 256샘플(5.3 ms)은 5–40 WPM에 적합합니다.';

  @override
  String get listenMinElement => '최소 부호 요소 길이';

  @override
  String get listenMinElementHelp => '이 길이보다 짧은 음과 간격은 잡음이나 순간 끊김으로 보고 무시합니다.';

  @override
  String get listenPermissionDenied => '마이크 접근이 거부되었습니다. 시스템 설정에서 허용한 후 다시 시도하세요.';

  @override
  String get listenPermissionRetry => '다시 시도';

  @override
  String get listenStartFailed => '마이크를 시작할 수 없습니다.';

  @override
  String get listenNoInput => '마이크를 찾을 수 없습니다. 연결한 후 다시 시도하세요.';

  @override
  String get listenStreamFailed => '마이크가 예기치 않게 중지되었습니다. 다시 시도하세요.';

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
    return '$samples샘플($ms ms)';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => '앱이 백그라운드로 이동하여 듣기를 중지했습니다.';

  @override
  String get notificationOpen => '열기';

  @override
  String get notificationChannelMessages => '메시지';

  @override
  String get notificationChannelMessagesDescription => '친구와 그룹이 보내는 새 모스 메시지';

  @override
  String get notificationChannelFriendRequests => '친구 요청';

  @override
  String get notificationChannelFriendRequestsDescription => '누군가 나를 친구로 추가하려고 합니다';

  @override
  String get notificationChannelGroupInvites => '그룹 초대';

  @override
  String get notificationChannelGroupInvitesDescription => '친구가 그룹에 초대했습니다';

  @override
  String get notificationNewMessage => '새 메시지';

  @override
  String get notificationFriendRequestTitle => '새 친구 요청';

  @override
  String get accountNewPasswordRequired => '새 비밀번호를 입력하세요';

  @override
  String get accountToxIdQrSemantics => 'Tox ID QR 코드';

  @override
  String get accountBackupSaveDialogTitle => 'DitMesh 백업 저장';

  @override
  String get accountBackupShareSubject => 'DitMesh 신원 정보 백업';

  @override
  String get accountBackupChooseDialogTitle => 'DitMesh 백업 선택';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '새 메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return '$name님의 친구 요청';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name: $message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return '$group 초대';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name님이 초대했습니다';
  }

  @override
  String desktopTrayShow(String app) {
    return '$app 표시';
  }

  @override
  String desktopTrayHide(String app) {
    return '$app 숨기기';
  }

  @override
  String get desktopTraySoundOn => '소리 켜짐';

  @override
  String get desktopTraySoundOff => '소리 꺼짐';

  @override
  String desktopTrayQuit(String app) {
    return '$app 종료';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '읽지 않은 메시지 $count개',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => '켜짐';

  @override
  String get listenStateOff => '꺼짐';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count바이트 남음',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '회원 $count명',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return '친구($count)';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return '친구 요청($count)';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return '그룹 초대($count)';
  }

  @override
  String chatMembersTitleCount(int count) {
    return '회원 · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return '초대한 사람: $name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name(나)';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label: $value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return '중국어 전신 부호: $codes';
  }

  @override
  String get referenceTelegraphMainland => '중국 본토(1983)';

  @override
  String get referenceTelegraphTaiwan => '대만 / 홍콩';

  @override
  String get referenceTelegraphNone => '이 부호표에 없음';

  @override
  String get appearanceTitle => '화면 모양';

  @override
  String get appearanceStyles => '인터페이스 스타일';

  @override
  String get appearanceChoose => '스타일을 선택하고 미리 본 후 적용하세요';

  @override
  String get appearanceMode => '밝기';

  @override
  String get appearancePreview => '미리 보기';

  @override
  String get appearanceApply => '스타일 적용';

  @override
  String get appearanceRestore => '기본값 복원';

  @override
  String get appearanceApplied => '화면 모양을 저장했습니다';

  @override
  String get appearanceSaveFailed => '화면 모양을 저장할 수 없습니다. 다시 시도하세요.';

  @override
  String get appearanceClassic => '황동 핸드북';

  @override
  String get appearanceWhite => '미니멀 화이트';

  @override
  String get appearanceRadio => '밤의 무선국';

  @override
  String get appearanceCartoon => '산뜻한 만화';

  @override
  String get appearanceLight => '밝게';

  @override
  String get appearanceDark => '어둡게';

  @override
  String get appearanceSubtitle => '밝은 모드와 어두운 모드를 지원하는 다섯 가지 스타일';

  @override
  String get chatHistoryConversationHideFailed => '로컬 기록은 삭제되었지만 대화를 숨기지 못했습니다.';

  @override
  String get chatHistorySendPending => '현재 작업이 끝날 때까지 기다리거나 대기 중인 메시지를 취소한 후 다시 시도하세요.';

  @override
  String get chatClearHistoryBody => '이 기기에 저장된 대화 기록을 삭제할까요? 다른 기기의 사본에는 영향을 주지 않습니다. 되돌릴 수 없습니다.';

  @override
  String get chatLoadEarlier => '이전 메시지 불러오기';

  @override
  String get chatHistoryLoadFailed => '이전 메시지를 불러올 수 없습니다. 탭하여 다시 시도하세요.';

  @override
  String get chatRetryHistory => '다시 시도';

  @override
  String chatNewMessages(int count) {
    return '새 메시지 $count개';
  }

  @override
  String get chatSelfMe => '나';

  @override
  String get chatSelfLocalOnly => '이 기기에만 저장';

  @override
  String get chatSelfContactSubtitle => '초안, 연습과 메모 · 전송되지 않음';

  @override
  String get learnLeaveDrillTitle => '이 세션을 나가시겠습니까?';

  @override
  String get learnLeaveDrillBody => '이 세션에서 진행한 라운드는 저장되지 않습니다.';

  @override
  String get learnLeaveDrillConfirm => '나가기';

  @override
  String get chatScanQrPermissionDenied => 'QR 코드를 스캔하려면 DitMesh에 카메라 접근 권한이 필요합니다. 시스템 설정에서 허용하세요.';

  @override
  String get chatScanQrCameraUnavailable => '이 기기에서는 카메라를 사용할 수 없습니다.';

  @override
  String get learnReplayAssistedNote => '다시 들음: 연습으로는 집계되지만 레슨 해제나 복습 갱신에는 반영되지 않습니다.';

  @override
  String get messageStatusCancelled => '취소됨 — 전송되지 않음';

  @override
  String get chatMessageLearnActions => '메시지 작업';

  @override
  String get chatPracticeMessage => '이 메시지 수신 연습';

  @override
  String get chatListenOnly => '듣기 전용 훈련';

  @override
  String get chatListenOnlyHidden => '듣기 전용: 재생을 눌러 들으세요';

  @override
  String get chatPracticeTitle => '수신 연습';

  @override
  String chatPracticeUnsupported(String chars) {
    return '이 메시지에 모스로 칠 수 없는 문자가 있습니다: $chars. 연습에서 제외됩니다.';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return '$count자를 연습할 수 있습니다.';
  }

  @override
  String get chatPracticeNothingTrainable => '이 메시지에는 모스로 연습할 내용이 없습니다.';

  @override
  String get chatPracticeConfirm => '나머지 연습';

  @override
  String get chatPracticeHint => '힌트';

  @override
  String chatPracticeHintShown(String symbols) {
    return '힌트: $symbols …';
  }

  @override
  String get chatPracticeAssisted => '보조 사용: 연습으로는 집계되지만 복습이나 속도 조언에는 쓰이지 않습니다.';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '틀림 $wrong · 빠짐 $missed · 추가 $extra';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return '틀린 문자 연습: $symbols';
  }

  @override
  String get chatSearchMessages => '메시지 검색';

  @override
  String get chatSearchHint => '이 대화에서 검색';

  @override
  String get chatSearchAnyone => '모든 발신자';

  @override
  String get chatSearchMe => '나';

  @override
  String get chatSearchThem => '상대';

  @override
  String get chatSearchAnyDate => '모든 날짜';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => '북마크';

  @override
  String get chatSearchNoResults => '일치하는 메시지가 없습니다.';

  @override
  String get chatSearchMore => '더 보기';

  @override
  String get chatAddBookmark => '북마크';

  @override
  String get chatRemoveBookmark => '북마크 해제';

  @override
  String get chatBookmarked => '북마크됨';

  @override
  String get chatBookmarkFailed => '북마크를 저장하지 못했습니다.';

  @override
  String get chatRetrySend => '다시 보내기';

  @override
  String get chatCancelSend => '전송 취소';

  @override
  String get chatRetryQueued => '다시 대기열에 넣었습니다. 상대가 온라인이 되면 보냅니다.';

  @override
  String get chatSendCancelled => '취소했습니다. 메시지는 전송되지 않았습니다.';

  @override
  String get chatRetryNotNeeded => '이 메시지는 더 이상 실패 상태가 아닙니다.';

  @override
  String get chatCancelTooLate => '취소하기에 늦었습니다. 메시지가 이미 네트워크로 넘어가 도착할 수 있습니다.';

  @override
  String get chatSendControlUnavailable => '이 메시지에는 사용할 수 없습니다.';

  @override
  String get chatSendControlFailed => '실패했습니다. 메시지 상태는 그대로입니다. 다시 시도하세요.';

  @override
  String get workbenchTitle => '녹음 작업대';

  @override
  String get workbenchOpen => '녹음';

  @override
  String get workbenchImport => '녹음 가져오기';

  @override
  String get workbenchEmpty => 'WAV 녹음을 가져와 반복 재생, 해독, 직접 받아 적기를 할 수 있습니다. 마이크는 필요 없습니다.';

  @override
  String get workbenchFormats => 'WAV, 16비트 PCM, 모노 또는 스테레오, 8/16/44.1/48 kHz, 최대 50MB·20분.';

  @override
  String get workbenchBackupNote => '녹음은 이 기기에 남으며, 백업을 내보낼 때 포함하기로 선택하지 않으면 신원 백업에 들어가지 않습니다. 저장한 구간의 제목, 메모, 위치는 항상 백업됩니다.';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => '모노';

  @override
  String get workbenchStereo => '스테레오';

  @override
  String get workbenchTruncated => '파일이 일찍 끝납니다. 있는 오디오만 사용합니다.';

  @override
  String get workbenchErrorNotWav => 'WAV 파일이 아닙니다.';

  @override
  String get workbenchErrorFormat => '현재는 16비트 PCM WAV만 지원합니다(MP3, AAC, 부동소수점 WAV 불가).';

  @override
  String get workbenchErrorChannels => '모노 또는 스테레오 녹음만 지원합니다.';

  @override
  String get workbenchErrorRate => '지원하지 않는 샘플레이트입니다. 8, 16, 44.1, 48kHz를 사용하세요.';

  @override
  String get workbenchErrorDamaged => '파일이 손상되었거나 불완전합니다.';

  @override
  String get workbenchErrorTooLarge => '파일이 50MB를 넘습니다.';

  @override
  String get workbenchErrorTooLong => '녹음이 20분을 넘습니다.';

  @override
  String get workbenchErrorIo => '파일을 읽을 수 없습니다.';

  @override
  String get workbenchErrorMissing => '녹음 파일이 없습니다.';

  @override
  String get workbenchStart => '시작(초)';

  @override
  String get workbenchEnd => '끝(초)';

  @override
  String get workbenchSelectAll => '전체 선택';

  @override
  String get workbenchPlay => '선택 구간 재생';

  @override
  String get workbenchStop => '정지';

  @override
  String get workbenchLoop => '반복';

  @override
  String get workbenchPlayLimit => '긴 구간은 처음 5분만 재생합니다.';

  @override
  String get workbenchAutoTune => '톤 자동 찾기';

  @override
  String workbenchManualTone(int hz) {
    return '톤: $hz Hz';
  }

  @override
  String get workbenchDecode => '선택 구간 해독';

  @override
  String get workbenchCancel => '취소';

  @override
  String workbenchDecoding(int percent) {
    return '해독 중… $percent%';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return '톤 ${hz}Hz · 약 $wpm WPM';
  }

  @override
  String get workbenchToneNotLocked => '안정된 톤을 찾지 못했습니다. 수동 조정을 해 보세요.';

  @override
  String get workbenchNoText => '이 구간에서 해독된 내용이 없습니다.';

  @override
  String workbenchUnknown(String patterns) {
    return '알 수 없는 패턴: $patterns';
  }

  @override
  String get workbenchEdgeCut => '구간 가장자리의 문자가 잘려 틀릴 수 있습니다.';

  @override
  String get workbenchToneNote => '톤 고정은 신뢰도가 아닙니다. 귀로 텍스트를 확인하세요.';

  @override
  String get workbenchModeDecoder => '디코더';

  @override
  String get workbenchModeCopy => '직접 받아 적기';

  @override
  String get workbenchDecoderHidden => '받아 적는 동안 디코더 텍스트는 숨겨집니다.';

  @override
  String get workbenchShowDecoder => '디코더 텍스트 보기';

  @override
  String get workbenchReference => '기준 텍스트(선택)';

  @override
  String get workbenchReferenceHelp => '보낸 텍스트를 붙여 넣으세요. 없으면 디코더 출력과 비교합니다.';

  @override
  String get workbenchAgainstDecoder => '디코더 출력과 비교했으며, 출력 자체가 틀릴 수 있습니다.';

  @override
  String get workbenchSave => '구간 저장';

  @override
  String get workbenchSaveTitle => '제목';

  @override
  String get workbenchSaveNote => '메모';

  @override
  String get workbenchSaved => '구간을 저장했습니다';

  @override
  String get workbenchSaveFailed => '구간을 저장할 수 없습니다.';

  @override
  String get workbenchLibrary => '저장한 구간';

  @override
  String get workbenchLibraryEmpty => '아직 저장한 구간이 없습니다.';

  @override
  String get workbenchMissing => '녹음 파일이 없습니다. 다시 선택하거나 항목을 삭제하세요.';

  @override
  String get workbenchRelink => '파일 다시 선택';

  @override
  String get workbenchDelete => '삭제';

  @override
  String get guestTryLearning => '먼저 학습해 보기';

  @override
  String get guestBanner => '게스트 학습: 진행 상황은 이 기기에 남습니다. 채팅에는 신원이 필요합니다.';

  @override
  String get guestGetIdentity => '신원 설정';

  @override
  String get guestIdentityTitle => '신원 필요';

  @override
  String get guestIdentityBody => 'Tox 채팅에는 자신의 신원이 필요합니다. 새로 만들거나 백업을 복원하거나 이 기기의 신원을 잠금 해제하세요. 새 신원을 만들면 게스트 학습 진행 상황이 자동으로 옮겨집니다.';

  @override
  String get guestClearData => '게스트 학습 데이터 삭제';

  @override
  String get guestClearDataBody => '이 기기에서 게스트로 만든 진행 상황, 계획, 자료를 삭제합니다. 신원에는 영향이 없습니다.';

  @override
  String get guestClearConfirm => '삭제';

  @override
  String get guestCleared => '게스트 학습 데이터를 삭제했습니다.';

  @override
  String get guestClearFailed => '게스트 데이터를 삭제하지 못했습니다.';

  @override
  String get guestMigrationFailed => '신원은 준비되었지만 게스트 학습 진행 상황이 아직 옮겨지지 않았습니다. 이 기기에 안전하게 남아 있습니다.';

  @override
  String get guestChoiceBody => '게스트 학습 진행 상황도 있습니다. 복원한 신원의 진행 상황을 사용 중이며 합치지 않았습니다.';

  @override
  String get guestChoiceKeep => '복원본 유지';

  @override
  String get guestChoiceUseGuest => '게스트 진행 상황 사용';

  @override
  String get chatJumpToLatest => '최신 메시지';

  @override
  String get chatMessageGone => '그 메시지는 더 이상 이 대화에 없습니다.';

  @override
  String get chatListenOnlyPreview => '새 메시지 — 들으며 받아 적으세요';

  @override
  String get accountBackupMediaTitle => '저장한 녹음을 포함할까요?';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '저장한 녹음 $count개(${size}MB). 제목, 메모, 위치는 항상 백업되며, 오디오는 포함할 때만 들어갑니다.';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return '저장한 녹음(${size}MB)은 너무 커서 백업에 넣을 수 없습니다. 제목, 메모, 위치만 포함됩니다.';
  }

  @override
  String get accountBackupMediaInclude => '녹음 포함';

  @override
  String get accountBackupMediaSkip => '녹음 없이';

  @override
  String get diagTitle => '연결 진단';

  @override
  String get diagScopeIdentity => '이 신원의 모든 대화';

  @override
  String get diagScopeConversation => '현재 대화만';

  @override
  String get diagOpenSubtitle => '메시지가 대기 중인 이유와 다시 연결하는 방법';

  @override
  String get diagBannerDetails => '자세히';

  @override
  String get diagSummaryNoIdentity => '열린 ID가 없어 확인할 연결이 없습니다.';

  @override
  String get diagSummaryOnlinePeerOnline => 'Tox 네트워크에 연결되어 있고 이 연락처도 온라인입니다. 메시지가 바로 전달됩니다.';

  @override
  String get diagSummaryOnlinePeerOffline => '연결되어 있지만 이 연락처는 오프라인입니다. 메시지는 이 기기의 보낼 편지함에서 기다리다가 상대가 온라인이 되면 전송됩니다.';

  @override
  String get diagSummaryOnline => 'Tox 네트워크에 연결되어 있습니다.';

  @override
  String get diagSummaryConnecting => 'Tox 네트워크에 연결하는 중입니다. 앱 시작 직후나 네트워크가 바뀐 뒤에는 1분 정도 걸릴 수 있습니다.';

  @override
  String get diagSummaryOffline => 'Tox 네트워크에 연결되어 있지 않습니다. 연결이 돌아올 때까지 아무것도 주고받을 수 없습니다.';

  @override
  String get diagLocalLabel => '내 연결';

  @override
  String diagSinceChanged(String time) {
    return '$time부터';
  }

  @override
  String diagSinceFirst(String time) {
    return '$time부터 관찰됨';
  }

  @override
  String diagSinceResumed(String time) {
    return '$time에 앱으로 돌아온 뒤부터 관찰됨';
  }

  @override
  String get diagLastOnlineLabel => '마지막으로 확인된 연결';

  @override
  String get diagLastOnlineNow => '지금 연결됨';

  @override
  String get diagLastOnlineNone => '아직 확인된 연결이 없습니다.';

  @override
  String get diagLastOnlineHint => '이 기기가 자신의 연결을 마지막으로 확인한 시각입니다. 메시지가 상대에게 도착한 시각이 아닙니다.';

  @override
  String get diagPeerLabel => '연락처';

  @override
  String get diagUnknown => '알 수 없음';

  @override
  String get diagPeerUnknownHint => '연락처의 접속 여부는 내가 연결되어 있을 때만 볼 수 있습니다.';

  @override
  String get diagPeerGroupHint => '그룹 멤버의 접속 여부는 멤버 목록에 표시됩니다.';

  @override
  String get diagPendingLabel => '전송 대기';

  @override
  String get diagPendingNone => '대기 중인 메시지 없음';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return '가장 오래된 메시지: $time';
  }

  @override
  String get diagPendingUnknown => '채팅이 연결될 때까지 알 수 없음';

  @override
  String get diagPendingHint => '대기 중인 메시지는 이 기기에 남아 있다가 상대에게 닿을 수 있을 때 자동으로 전송됩니다. 진단은 메시지를 삭제하거나 다시 보내지 않습니다.';

  @override
  String get diagReconnect => '이 기기 다시 연결';

  @override
  String get diagReconnecting => '다시 연결하는 중…';

  @override
  String diagReconnectFailed(String reason) {
    return '다시 연결하지 못했습니다: $reason';
  }

  @override
  String get diagReconnectNote => '다시 연결하면 연결 시도를 새로 시작합니다. 온라인이 되기까지 시간이 걸릴 수 있으며, 그때 이 페이지가 갱신됩니다.';

  @override
  String get diagAboutTitle => 'DitMesh의 연결 방식';

  @override
  String get diagAboutBody => '기기는 중앙 메시지 서버 없이 Tox로 메시지를 직접 주고받습니다. 공개 부트스트랩 노드가 네트워크 접속을 돕습니다. 전달에는 양쪽 모두 온라인이어야 합니다. 앱으로 돌아오면 다시 연결합니다.';

  @override
  String get diagDetailsTitle => '기술 세부 정보';

  @override
  String get diagDetailIdentity => 'ID';

  @override
  String get diagDetailStatus => '상태';

  @override
  String get diagDetailObserved => '관찰 시각';

  @override
  String get diagDetailQueued => '대기열 항목';

  @override
  String get diagDetailError => '마지막 오류 코드';

  @override
  String get backupXTitle => '암호화 백업';

  @override
  String get backupXIntro => '다른 기기로 가져갈 항목을 고르세요. 파일 전체가 여기서 정한 암호 문구로 암호화됩니다.';

  @override
  String get backupXCategoryIdentity => 'ID와 Tox 프로필';

  @override
  String get backupXCategoryTraining => '연습 진도와 자료';

  @override
  String get backupXCategoryChat => '채팅 기록(나에게 쓴 메모 포함)';

  @override
  String get backupXCategoryMeta => '임시 저장, 고정, 북마크';

  @override
  String get backupXCategoryPrefs => '앱 환경설정';

  @override
  String get backupXPrefsHint => '재생, 알림, 모양, 언어. 창 위치나 키 할당은 포함하지 않습니다.';

  @override
  String get backupXCategoryMedia => '저장한 녹음';

  @override
  String get backupXMediaHint => '기본값은 꺼짐: 녹음은 클 수 있습니다. 제외하면 제목과 메모만 옮겨집니다.';

  @override
  String get backupXCategoryPending => '보내지 않은 메시지';

  @override
  String get backupXPendingHint => '검토용으로만 돌아오며 자동으로 전송되지 않습니다.';

  @override
  String get backupXRequired => '필수';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count개',
    );
    return '$_temp0 · $size';
  }

  @override
  String backupXSizeKb(String size) {
    return '${size}KB';
  }

  @override
  String backupXSizeMb(String size) {
    return '${size}MB';
  }

  @override
  String backupXMediaTooLarge(String size) {
    return '너무 커서 포함할 수 없음($size)';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return '전송 여부를 확인할 수 없는 대기 메시지 $count건은 채팅 기록 백업에 포함되지 않습니다.';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '오프라인 친구를 기다리는 그룹 초대 $count건은 옮겨지지 않습니다.',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => '기존 ID 비밀번호도 안전하게 보관하세요. 이 ID를 복원하려면 기존 비밀번호와 백업 암호 문구가 모두 필요합니다.';

  @override
  String backupXTotal(String size) {
    return '합계 약 $size';
  }

  @override
  String get backupXPassphrase => '백업 암호 문구';

  @override
  String get backupXPassphraseConfirm => '암호 문구 다시 입력';

  @override
  String get backupXPassphraseHint => '8자 이상. ID 비밀번호와 별개이며 복구할 수 없습니다.';

  @override
  String get backupXPassphraseTooShort => '8자 이상 입력하세요';

  @override
  String get backupXPassphraseMismatch => '암호 문구가 일치하지 않습니다';

  @override
  String get backupXExport => '암호화 백업 만들기';

  @override
  String get backupXExporting => '백업 만드는 중…';

  @override
  String get backupXMigrationNote => '기기를 교체할 때는 새 기기에서 복원을 확인하기 전에 이전 기기에서 이 신원을 사용하는 DitMesh를 종료하세요. 복원 후 새 기기가 연결을 시도합니다.';

  @override
  String get backupXBusy => '백업하는 동안 데이터가 계속 바뀌었습니다. 다시 시도하세요.';

  @override
  String get backupXTooLarge => '백업이 너무 큽니다. 녹음을 빼고 다시 시도하세요.';

  @override
  String get restoreXWrongPassphrase => '암호 문구가 틀렸거나 파일이 변경되었거나 불완전합니다.';

  @override
  String get restoreXUnsupported => '이 백업은 더 새로운 버전의 DitMesh로 만들어졌습니다.';

  @override
  String get restoreXCheck => '백업 열기';

  @override
  String get restoreXPreviewTitle => '백업 내용';

  @override
  String restoreXCreated(String date) {
    return '만든 시각 $date';
  }

  @override
  String get restoreXIncluded => '포함됨';

  @override
  String get restoreXExcluded => '이 백업에 없음';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '보내지 않은 메시지 $count개가 검토용으로 돌아옵니다. 자동으로 전송되지 않습니다.',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이 백업을 만들 때 대기 중이던 메시지가 $count개 있었습니다. 이 백업에는 포함되지 않았습니다.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => 'ID 비밀번호';

  @override
  String get restoreXIdentityPasswordNote => '이 백업의 ID에는 별도 비밀번호가 있습니다. 함께 입력하세요.';

  @override
  String get restoreXConfirmTitle => '이 기기의 ID를 바꿀까요?';

  @override
  String get restoreXConfirmBody => '백업은 이 기기의 신원과 데이터를 덮어씁니다. ‘교체 및 복원’을 선택하기 전에 이전 기기에서 이 신원을 사용하는 DitMesh를 종료하세요. 복원 후 이 기기가 연결을 시도합니다.';

  @override
  String get restoreXConfirm => '바꾸고 복원';

  @override
  String get restoreXReportTitle => '복원 완료';

  @override
  String get restoreXReportRestored => '복원됨';

  @override
  String get restoreXReportNotIncluded => '복원되지 않음';

  @override
  String get restoreXReportPrefsFailed => '환경설정을 적용하지 못했습니다. 이전 설정이 유지됩니다.';

  @override
  String restoreXReportPendingReview(int count) {
    return '백업에서 보류 메시지 $count개를 복원했습니다. 아래 검토 화면을 열어 확인하세요.';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '백업을 만들 때 대기 중이던 메시지 $count개가 포함되지 않았습니다. 다시 보내기 전에 이전 기기에서 확인하세요.',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '대기 중이던 그룹 초대 $count건은 다시 보내지 않았습니다.',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => '이전 기기의 DitMesh가 아직 이 신원을 사용 중이면 지금 종료하세요.';

  @override
  String get restoreXReportDone => '완료';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '이전 기기의 보내지 않은 메시지 $count개',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => '보내지 않은 메시지';

  @override
  String get pendingReviewBody => '백업할 당시 이 메시지는 이전 기기에서 전송 대기 중이었습니다. 복원한 사본은 확인용이며 자동으로 전송되지 않습니다. 다시 전송하기 전에 이전 기기에서 보냈는지 확인하세요.';

  @override
  String pendingReviewQueuedAt(String time) {
    return '이전 기기에서 $time에 대기열에 추가됨';
  }

  @override
  String get pendingReviewDismiss => '닫기';

  @override
  String get pendingReviewDismissAll => '모두 닫기';

  @override
  String get pendingReviewEmpty => '더 검토할 항목이 없습니다.';

  @override
  String get backupXWizardInside => '설정한 암호 문구로 전체 파일이 암호화됩니다. ID는 항상 포함됩니다. 훈련 및 기타 데이터는 선택한 항목만 내보냅니다. 기기 외부의 안전한 곳에 파일과 암호 문구를 보관하세요.';

  @override
  String get backupXMeSubtitle => '신원을 암호화해 백업하고 대화 기록과 훈련 진행도를 선택하여 포함하세요.';

  @override
  String get keysTitle => '키와 외부 키어';

  @override
  String get keysMeSubtitle => '키 할당, 패들, USB 키어 어댑터';

  @override
  String get keysIntro => '시스템 키보드 이벤트를 보내는 기기를 지정할 수 있습니다. 키보드처럼 작동하는 USB 또는 Bluetooth 어댑터도 포함됩니다. 프로필은 키 지정을 저장합니다.';

  @override
  String get keysStandardProfile => '기본';

  @override
  String get keysUnnamed => '이름 없는 프로필';

  @override
  String get keysEdit => '편집';

  @override
  String get keysNewProfile => '새 프로필';

  @override
  String get keysLimitations => '전용 Bluetooth 전건 프로토콜, MIDI 또는 직렬 포트에는 직접 연결하지 않습니다. 펌웨어나 송신기 설정도 지원하지 않습니다. 테스트한 어댑터는 문서에 있습니다.';

  @override
  String get keysEditTitle => '키 프로필';

  @override
  String get keysName => '프로필 이름';

  @override
  String get keysActionStraight => '스트레이트 키';

  @override
  String get keysActionDit => '점 패들';

  @override
  String get keysActionDah => '선 패들';

  @override
  String get keysPressKey => '키를 누르세요…';

  @override
  String get keysNone => '설정 안 됨';

  @override
  String get keysSet => '지정';

  @override
  String keysReserved(String key) {
    return '$key은(는) 시스템이나 앱이 사용하는 키입니다. 다른 키를 고르세요.';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key은(는) 이미 $action에 쓰이고 있습니다.';
  }

  @override
  String keysConflictSave(String keys) {
    return '키 하나에는 동작 하나만 지정할 수 있습니다: $keys이(가) 중복되었습니다.';
  }

  @override
  String get keysMissing => '이 키어 모드에 필요한 키를 지정하세요(아이앰빅은 두 패들 모두).';

  @override
  String get keysSwapPaddles => '패들 바꾸기(왼손잡이)';

  @override
  String get keysKeyerMode => '키어 모드';

  @override
  String get keysIambicA => '아이앰빅 A';

  @override
  String get keysIambicB => '아이앰빅 B';

  @override
  String get keysAdapterKeyer => '어댑터가 직접 부호를 만듦';

  @override
  String get keysAdapterKeyerHint => '자체 키어가 있는 어댑터용: 어댑터가 타이밍을 맞춘 눌림·뗌을 그대로 쓰며 앱에서 아이앰빅을 한 번 더 만들지 않습니다.';

  @override
  String get keysAppSidetone => '키잉할 때 앱 사이드톤';

  @override
  String get keysAppSidetoneHint => '어댑터가 자체 사이드톤을 낼 때 끄세요. 해독에는 영향이 없습니다.';

  @override
  String get keysTestTitle => '테스트';

  @override
  String get keysTestNote => '테스트 전용: 아무것도 전송하거나 연습 기록에 더하지 않습니다.';

  @override
  String get keysTestRelease => '키 놓기';

  @override
  String get keysAdapterActive => '어댑터의 키어를 사용 중: 패들 키는 스트레이트 키로 동작합니다.';

  @override
  String keysHintCustom(String keys) {
    return '키: $keys';
  }

  @override
  String get telegraphCodebook => '부호표';

  @override
  String get telegraphCodebookMainland => '중국 대륙';

  @override
  String get telegraphCodebookTaiwan => '대만';

  @override
  String get telegraphInterpretAction => '중국어 전신 부호로 해석';

  @override
  String get telegraphInterpretTitle => '전신 부호 해석';

  @override
  String get telegraphInterpretNote => '여기에만 표시됩니다. 메시지는 바뀌지 않고 아무것도 전송되지 않습니다.';

  @override
  String get telegraphUnresolved => '미해결: 이 부호에 해당하는 글자가 없습니다';

  @override
  String get telegraphMalformed => '네 자리 묶음이 아닙니다';

  @override
  String get telegraphNotCode => '텍스트(그대로 둠)';

  @override
  String get telegraphAmbiguous => '여러 글자가 이 부호를 함께 씁니다';

  @override
  String get groupPracticeTitle => '그룹 연습';

  @override
  String get groupPracticeIntro => '강사는 평소처럼 그룹 채팅에서 연습 문제를 키잉합니다. 각 멤버는 여기서 연습 메시지를 골라 자기 속도로 받아 적습니다. 답과 점수는 이 기기에만 남고 그룹에 아무것도 보내지 않습니다.';

  @override
  String get groupPracticeNew => '새 세션';

  @override
  String get groupPracticeTitleField => '제목';

  @override
  String get groupPracticeCreate => '만들기';

  @override
  String get groupPracticeInstructor => '강사';

  @override
  String get groupPracticeParticipant => '참가자';

  @override
  String get groupPracticeInstructorHint => '각 연습을 그룹 채팅에서 키잉하고 여기에 라운드로 추가해 체크하세요. 차례는 채팅에서 알리세요.';

  @override
  String get groupPracticeParticipantHint => '강사의 연습 메시지를 라운드로 추가하고 여기서 하나씩 받아 적으세요.';

  @override
  String get groupPracticeLocalNote => '이 기기에만 남습니다. 라운드·역할·결과는 다른 멤버와 동기화되지 않으며, 놓친 메시지가 모두에게 도착한다는 보장은 없습니다.';

  @override
  String get groupPracticeAddRound => '연습 추가';

  @override
  String get groupPracticeNoMessages => '최근 기록에 추가할 메시지가 없습니다.';

  @override
  String get groupPracticeNotConnected => '채팅이 연결될 때까지 그룹 기록을 쓸 수 없습니다.';

  @override
  String get groupPracticeRoundOpen => '할 일';

  @override
  String get groupPracticeRoundDone => '완료';

  @override
  String get groupPracticeRoundUnavailable => '사용 불가';

  @override
  String get groupPracticeSourceGone => '연습 메시지가 더 이상 기록에 없습니다.';

  @override
  String get groupPracticeSourceLoading => '메시지를 찾는 중…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '받아쓰기: $accuracy% ($count회)',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => '받아쓰기';

  @override
  String get groupPracticeRemoveRound => '라운드 삭제';

  @override
  String get groupPracticeSummary => '요약';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '$total라운드 중 $done 완료';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '사용할 수 없는 라운드 $count개',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return '받아쓰기 정확도: $accuracy%';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '도움 받은 시도 $count회',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return '공유하려면 결과를 직접 그룹 채팅에 키잉하세요(예: $done/$total $accuracy%). 자동으로 보내지지 않습니다.';
  }

  @override
  String get groupPracticeComplete => '세션 마치기';

  @override
  String get groupPracticeDeleteTitle => '이 세션을 삭제할까요?';

  @override
  String get groupPracticeDeleteBody => '라운드와 이 기기의 결과가 삭제됩니다. 연습 기록과 그룹 메시지는 남습니다.';

  @override
  String get moderationBlock => '차단';

  @override
  String moderationBlockTitle(String name) {
    return '$name님을 차단할까요?';
  }

  @override
  String get moderationBlockFriendBody => '친구에서 삭제되고 대화도 삭제됩니다. 이후 상대의 메시지, 친구 요청, 그룹 초대가 이 기기에 표시되지 않습니다. 상대에게는 알림이 가지 않습니다.';

  @override
  String get moderationBlockMemberBody => '이후 이 그룹에서 상대의 메시지가 이 기기에 표시되지 않습니다. 상대에게는 알림이 가지 않습니다. Tox는 그룹마다 회원에게 다른 키를 쓰므로 이 그룹에만 적용됩니다.';

  @override
  String get moderationBlocked => '차단했습니다';

  @override
  String get moderationUnblock => '차단 해제';

  @override
  String get moderationUnblocked => '차단을 해제했습니다';

  @override
  String get moderationBlockedTitle => '차단한 사용자';

  @override
  String get moderationBlockedSubtitle => '메시지, 요청, 초대를 숨김';

  @override
  String get moderationBlockedEmpty => '차단한 사용자가 없습니다.';

  @override
  String get moderationBlockedNote => '차단은 이 기기에서 적용됩니다. Tox에는 중앙 서버가 없어 상대가 연락을 시도할 수는 있지만, 그 내용은 여기에 표시되지 않습니다.';

  @override
  String get termsGateTitle => '커뮤니티 가이드라인';

  @override
  String get termsGateIntro => 'DitMesh는 중앙 메시지 서버 없이 Tox로 메시지를 직접 보냅니다. 시작하기 전에 다음 규칙에 동의하세요.';

  @override
  String get termsGateRuleZero => '무관용: 괴롭힘, 혐오, 협박, 미성년자 관련 성적 콘텐츠, 스팸 및 모든 불법 행위를 금지합니다.';

  @override
  String get termsGateRuleContacts => '개인 메시지는 수락한 연락처로부터 받습니다. 그룹에 참여하면 모든 구성원이 그곳에 보낸 메시지를 받습니다.';

  @override
  String get termsGateRuleBlock => '대화, 그룹 회원 목록, 친구 요청, 그룹 초대에서 누구든 차단할 수 있습니다.';

  @override
  String get termsGateAgree => '동의하고 계속';

  @override
  String get termsGateReadFull => '이용약관 전문 보기';

  @override
  String get termsGateSaveFailed => '답변을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get aboutPrivacyPolicy => '개인정보 처리방침';

  @override
  String get aboutTermsOfUse => '이용약관';

  @override
  String get aboutSupport => '기술 지원';

  @override
  String get aboutLinkFailed => '링크를 열 수 없어 복사했습니다.';

  @override
  String get errorPeerBlocked => '이 사용자를 차단했습니다. 먼저 내 정보 → 차단한 사용자에서 차단을 해제하세요.';

  @override
  String get offlineClearData => '학습 데이터 지우기';

  @override
  String get offlineClearDataBody => '이 기기의 진도, 계획, 자료를 삭제합니다.';

  @override
  String get offlineCleared => '학습 데이터를 지웠습니다.';

  @override
  String get offlineClearFailed => '학습 데이터를 지우지 못했습니다.';

  @override
  String get learnStorageUnavailable => '이 기기에서 훈련 데이터를 열 수 없습니다. 다시 시도하세요.';

  @override
  String get backendStartupFailedTitle => '채팅 백엔드를 사용할 수 없습니다';

  @override
  String get backendStartupFailedBody => 'DitMesh가 Tox 네트워크 백엔드를 시작하지 못했습니다. 네이티브 라이브러리가 설치되어 있는지 확인한 후 다시 시도하세요.';

  @override
  String get bootstrapTitle => '네트워크 및 부트스트랩';

  @override
  String get bootstrapDescription => '공개 부트스트랩 노드는 기기가 Tox 네트워크에 접속하도록 돕습니다. 사용할 노드를 선택하세요.';

  @override
  String get bootstrapModeAuto => '자동';

  @override
  String get bootstrapModeManual => '수동';

  @override
  String get bootstrapModeLan => 'LAN 호스트';

  @override
  String get bootstrapAutoDescription => '내장 노드로 시작하고 공식 목록을 백그라운드에서 갱신합니다.';

  @override
  String get bootstrapManualDescription => '선택한 노드만 사용합니다. LAN 노드도 입력할 수 있습니다.';

  @override
  String get bootstrapLanDescription => '이 데스크톱에서 다른 LAN 장치용 로컬 UDP/DHT 노드를 실행합니다.';

  @override
  String get bootstrapCurrentNode => '설정된 부트스트랩 노드';

  @override
  String get bootstrapNotTested => '아직 테스트하지 않음';

  @override
  String get bootstrapHost => '호스트 또는 IP 주소';

  @override
  String get bootstrapPort => 'UDP 포트';

  @override
  String get bootstrapPublicKey => 'DHT 공개 키';

  @override
  String get bootstrapTestNode => '노드 테스트';

  @override
  String get bootstrapSaveNode => '테스트한 노드 사용';

  @override
  String get bootstrapChooseNode => '공개 노드 선택';

  @override
  String get bootstrapReachable => 'DHT 응답 수신';

  @override
  String get bootstrapUnreachable => 'DHT 응답 없음';

  @override
  String get bootstrapInvalid => '호스트, 포트 또는 공개 키가 올바르지 않습니다';

  @override
  String get bootstrapUdpUnavailable => '이 장치에서 UDP 검사를 실행할 수 없습니다. TCP 연결은 검사하지 않았습니다.';

  @override
  String get bootstrapProbeUnavailable => '검사를 시작할 수 없습니다. 노드 도달 여부는 알 수 없습니다.';

  @override
  String get bootstrapFallback => '공식 목록을 불러올 수 없어 내장 예비 노드를 표시합니다.';

  @override
  String get bootstrapMaintainer => '관리자';

  @override
  String get bootstrapLocation => '위치';

  @override
  String get bootstrapLastPing => '최근 공개 검사';

  @override
  String get bootstrapSwitchTitle => '부트스트랩 노드 변경';

  @override
  String get bootstrapSwitchQuestion => '이 노드를 사용하시겠습니까?';

  @override
  String get bootstrapNotTestedWarning => '이 장치에서 아직 테스트하지 않은 노드입니다.';

  @override
  String get bootstrapFailedWarning => 'UDP 검사에 응답하지 않았지만 이 노드를 선택할 수 있습니다.';

  @override
  String get bootstrapInconclusiveWarning => '검사 결과가 불확실합니다. TCP 연결은 검사하지 않았습니다.';

  @override
  String get bootstrapSwitchConfirm => '노드 사용';

  @override
  String get bootstrapRefresh => '목록 새로고침';

  @override
  String get bootstrapStartLan => 'LAN 노드 시작';

  @override
  String get bootstrapStopLan => 'LAN 노드 중지';

  @override
  String get bootstrapLanStopped => 'LAN 노드 중지됨';

  @override
  String get bootstrapLanRunning => 'LAN 노드 실행 중';

  @override
  String get bootstrapLanKeyChanges => '노드를 재시작하면 DHT 키가 바뀝니다. 현재 공개 키 전체를 공유하세요.';

  @override
  String get bootstrapLanFirewallHint => '다른 장치가 로컬 방화벽을 통해 이 UDP 포트에 접근할 수 있어야 합니다.';

  @override
  String get bootstrapCopyNode => '노드 정보 복사';

  @override
  String get bootstrapShareNode => '노드 정보 공유';

  @override
  String get bootstrapOperationFailed => '네트워크 설정을 적용하지 못했습니다.';

  @override
  String get bootstrapServiceUnavailable => '이 백엔드에서는 네트워크 설정을 사용할 수 없습니다.';

  @override
  String get bootstrapSource => '공식 공개 노드 목록';

  @override
  String get bootstrapOnline => '온라인';

  @override
  String get bootstrapOffline => '오프라인';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP: $udp · TCP: $tcp';
  }

  @override
  String get errorNotFriend => '이 사람은 더 이상 친구 목록에 없습니다. 메시지를 보내려면 다시 추가하세요.';

  @override
  String get chatAcceptWithPassword => '비밀번호로 수락';

  @override
  String chatGroupPasswordTitle(String name) {
    return '$name 비밀번호';
  }

  @override
  String get chatGroupPasswordField => '그룹 비밀번호';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name 참여가 거부되었습니다. 비밀번호가 틀렸거나 없습니다.';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name 참여가 거부되었습니다. 그룹이 가득 찼습니다.';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name 참여가 거부되었습니다.';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name 재연결이 거부되었습니다. 기록은 유지됩니다. 그룹 비밀번호로 다시 시도하세요.';
  }

  @override
  String get firstChatTitle => '첫 모스 채팅';

  @override
  String get firstChatStart => '시작하기';

  @override
  String get firstChatDismiss => '안내 닫기';

  @override
  String get firstChatKeyTitle => '1. 나에게 CQ 보내기';

  @override
  String get firstChatKeyBody => '전건으로 CQ를 입력하세요. 짧게 누르면 점, 길게 누르면 선입니다. 해독된 초안은 읽기 전용입니다.';

  @override
  String get firstChatSelf => '나와의 채팅에서 시도';

  @override
  String get firstChatListenTitle => '2. 듣고 수정하기';

  @override
  String get firstChatListenBody => '보내기 전에 작은 삼각형으로 초안을 듣고 초안 옆의 ‘삭제’로 고치세요. 보낸 뒤에는 메시지를 재생하세요. 나에게 보낸 메시지는 이 기기에만 저장됩니다.';

  @override
  String get firstChatFriendTitle => '3. 친구와 채팅하기';

  @override
  String get firstChatFriendBody => '연락처에서 QR 코드나 Tox ID로 친구를 추가하고 요청 수락을 기다리세요.';

  @override
  String get firstChatFriend => '친구 추가';

  @override
  String get firstChatOnline => '메시지를 전달하려면 양쪽 앱이 실행 중이고 연결되어 있어야 합니다.';

  @override
  String get pendingMessagesRefresh => '목록 새로 고침';

  @override
  String get pendingMessagesTitle => '대기 및 실패 메시지';

  @override
  String get pendingMessagesExplanation => '대기 메시지는 기기에 저장되며 양쪽 앱이 연결되면 전송됩니다. 대기 메시지를 취소하거나 실패한 메시지를 다시 시도할 수 있습니다.';

  @override
  String get pendingMessagesEmpty => '대기 또는 실패 메시지가 없습니다';

  @override
  String get deliveryDetailsTitle => '전달 상세 정보';

  @override
  String get deliveryLocalTitle => '기기에 저장됨';

  @override
  String get deliveryLocalDetail => '나에게 보낸 메시지가 이 기기에 저장되었습니다.';

  @override
  String get deliverySentDetail => '앱이 메시지를 전송 계층에 넘겼습니다. 상대의 수신 확인을 기다립니다.';

  @override
  String get deliveryPeerTitle => '상대가 수신함';

  @override
  String get deliveryPeerDetail => '상대의 수신이 확인되었습니다. 읽거나 들었다는 의미는 아닙니다.';

  @override
  String get deliveryGroupTitle => '그룹 구성원이 수신함';

  @override
  String get deliveryGroupDetail => '최소 한 명이 수신을 확인했습니다. 다른 구성원은 오프라인일 수 있습니다.';

  @override
  String get deliveryLocalOffline => '이 기기는 아직 연결되지 않았습니다.';

  @override
  String get deliveryPeerOffline => '친구가 오프라인입니다.';

  @override
  String get deliveryGroupWaiting => '그룹 연결을 기다립니다.';

  @override
  String get chatPreviewDraft => '초안 미리 듣기';

  @override
  String get chatStopPreview => '미리 듣기 중지';

  @override
  String get chatMessagePlayback => '메시지 재생';

  @override
  String get chatOriginalRhythm => '원래 송신 리듬';

  @override
  String get chatListenerRhythm => '내 청취 속도';

  @override
  String get chatOriginalAvailable => '실제 키 입력과 간격이 기록되어 있습니다.';

  @override
  String get chatOriginalUnavailable => '원래 리듬이 없어 내 청취 속도로 재생합니다.';

  @override
  String get chatOriginalPlaying => '원래 리듬으로 재생 중';

  @override
  String get chatListenerPlaying => '내 청취 속도로 재생 중';

  @override
  String get chatPause => '일시정지';

  @override
  String get chatResume => '계속';

  @override
  String get chatPreviousWord => '이전 단어';

  @override
  String get chatNextWord => '다음 단어';

  @override
  String chatWordNumber(int number) {
    return '단어 $number';
  }

  @override
  String get chatRangeStart => '시작 단어';

  @override
  String get chatRangeEnd => '마지막 단어';

  @override
  String get chatRepeatRange => '선택한 단어 다시 재생';

  @override
  String get chatLoopRange => '선택한 단어 반복';

  @override
  String get chatPlaybackProgress => '재생 진행률';

  @override
  String chatWordProgress(int current, int total) {
    return '단어 $current / $total';
  }

  @override
  String get chatOriginalPreference => '일치하는 기록이 있으면 원래 송신 리듬을 사용합니다.';

  @override
  String chatConversationActions(String name) {
    return '$name 작업';
  }

  @override
  String get chatDraftSaveFailed => '초안을 저장하지 못했습니다. 이 화면을 열어 두거나 지금 보내세요.';

  @override
  String get chatSearchClearDates => '날짜 범위 지우기';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name 재연결이 거부되었습니다. 기록은 유지됩니다. 다시 시도할 수 있습니다.';
  }

  @override
  String get errorUnsupportedDataVersion => '이 데이터는 더 최신 버전의 DitMesh에서 저장되었습니다. 앱을 업데이트하여 여세요. 원본 파일은 보존되었습니다.';

  @override
  String get desktopCloseToTray => '창을 닫아도 트레이에서 계속 실행';

  @override
  String get desktopCloseToTrayDescription => '끄면 창을 닫을 때 앱이 종료됩니다. 사용 가능한 시스템 트레이가 필요합니다.';

  @override
  String get learnFlashNotice => '작은 표시등이 깜박입니다. 광과민성이 있으면 사용하지 마세요. 동작 줄이기 설정에서는 계속 켜집니다.';

  @override
  String get learnHapticUnavailable => '이 기기에서는 진동을 사용할 수 없습니다.';

  @override
  String get listenMissingCaptureTool => 'Linux에서 마이크를 사용하려면 pulseaudio-utils를 설치하세요.';

  @override
  String get locationServices => '위치';

  @override
  String get nearbyVisible => '주변 사람에게 표시';

  @override
  String get nearbyVisibleDesc => '같은 공개 Tox 그룹의 참가자는 내 표시 이름과 대략적인 위치를 볼 수 있습니다.';

  @override
  String get peopleNearby => '주변 사람';

  @override
  String get locationPermissionDenied => '위치 권한이 거부되었습니다. 위치 기능을 사용하려면 시스템 설정에서 허용하세요.';

  @override
  String get locationServiceDisabled => '이 기기의 위치 서비스가 꺼져 있습니다.';

  @override
  String get locationUnavailable => '지금은 현재 위치를 가져올 수 없습니다.';

  @override
  String get nearbyLocating => '위치를 찾는 중…';

  @override
  String get nearbyJoining => '주변 사람을 찾는 중…';

  @override
  String get nearbyNobody => '아직 주변에 아무도 없습니다. 온라인이 되면 여기에 표시됩니다.';

  @override
  String get nearbyDhtNotReady => '아직 Tox 네트워크에 연결되지 않았습니다.';

  @override
  String get nearbyNoLocation => '위치를 가져올 수 없습니다.';

  @override
  String get nearbyOff => '주변 사람을 보려면 설정에서 \"위치\"와 \"주변 사람에게 표시\"를 켜세요.';

  @override
  String nearbyPeopleCount(int count) {
    return '주변에 $count명';
  }

  @override
  String get nearbySayHi => '인사하기';

  @override
  String get nearbySendRequest => '요청 보내기';

  @override
  String get nearbyRequestMessageHint => '짧은 메시지 추가 (선택)';

  @override
  String get nearbyRequestSent => '요청을 보냈습니다.';

  @override
  String get nearbyRequestLimit => '요청이 너무 많습니다. 나중에 다시 시도하세요.';

  @override
  String get nearbyRequestTooLong => '메시지가 너무 깁니다.';

  @override
  String get nearbyPeerGone => '그 사람은 더 이상 주변에 없습니다.';

  @override
  String get nearbyBlock => '차단';

  @override
  String get nearbyBlocked => '이 세션 동안 차단되었습니다.';

  @override
  String get nearbyConsentTitle => '내 Tox ID를 공유할까요?';

  @override
  String nearbyConsentBody(String name) {
    return '$name님이 친구 요청을 보낼 수 있도록 내 Tox ID를 보냅니다. 다른 사람은 받지 않습니다.';
  }

  @override
  String get nearbyPrivacyTitle => '주변 사람';

  @override
  String get nearbyPrivacyBody => 'DitMesh는 내 표시 이름과 대략적인 위치(약 100 m 단위)를 해당 지역의 공개 Tox 그룹에 공유합니다. 이 그룹에 참여하면 실제 위치와 관계없이 누구나 이 정보를 받을 수 있습니다. Tox ID는 주변 사람 요청을 직접 보내거나 답할 때만 공유됩니다. 이 기능은 앱이 포그라운드에 있을 때만 작동합니다. 주변 사람 화면을 벗어난 후에도 앱이 포그라운드에 있으면 최대 5분간 공유가 계속될 수 있습니다. 주변 사람에게 표시하는 설정을 끄면 공유가 중단됩니다.';

  @override
  String get nearbyPrivacyAccept => '주변 사람에게 표시 켜기';

  @override
  String nearbyReplyBody(String name) {
    return '$name님이 주변에서 보낸 요청에 응답했습니다. 친구로 추가할까요?';
  }

  @override
  String get nearbyUnnamed => '주변의 누군가';

  @override
  String nearbyDistanceMeters(int meters) {
    return '약 $meters m';
  }

  @override
  String nearbyDistanceKm(String km) {
    return '약 $km km';
  }

  @override
  String get nearbyIncomingTitle => '주변에서 온 친구 요청';

  @override
  String nearbyIncomingBody(String name) {
    return '$name님이 나를 추가하고 싶어 합니다. 수락하면 내 공개 키가 포함된 친구 요청을 상대에게 보냅니다.';
  }

  @override
  String get nearbyIncomingAccept => '수락';

  @override
  String get nearbyIncomingDecline => '거절';

  @override
  String get nearbyPaused => '일시 중지됨. 새로고침을 눌러 다시 찾습니다.';

  @override
  String get nearbyCellUnavailable => '현재 지역을 사용할 수 없습니다. 백그라운드에서 다시 시도 중입니다.';

  @override
  String get locationServicesDesc => 'DitMesh는 앱이 열려 있을 때만 위치 정보를 가져와 현재 좌표, 그리드 위치, 선택적인 주변 사람 찾기, 사용자가 직접 보내는 채팅 위치 메시지에 사용합니다. 위치 기능은 기본적으로 꺼져 있습니다.';

  @override
  String get locationUseCurrent => '현재 위치 사용';

  @override
  String get locationCurrent => '현재 위치';

  @override
  String get locationSaveFailed => '위치 설정을 저장하지 못했습니다. 다시 시도하세요.';

  @override
  String get locationSystemSettings => '시스템 설정 열기';

  @override
  String get locationDisabledHint => '설정에서 위치를 켜면 현재 위치를 사용할 수 있습니다.';

  @override
  String get nearbyUnavailable => 'Tox 세션이 열리면 주변 사람을 사용할 수 있습니다.';

  @override
  String get chatLocationLabel => '위치';

  @override
  String get chatSendLocation => '현재 위치 보내기';

  @override
  String get chatViewLocation => '공유된 위치 보기';

  @override
  String get chatLocationShareTitle => '현재 위치를 공유할까요?';

  @override
  String chatLocationShareBody(String name) {
    return '$name에게 이 위치를 보낼까요? 좌표는 이 채팅 기록에 저장됩니다.';
  }

  @override
  String chatLocationSnapshot(String time) {
    return '$time에 공유됨';
  }

  @override
  String get chatLocationInvalid => '이 위치 메시지는 유효하지 않습니다.';

  @override
  String get chatLocationNotShared => '상대방이 이 채팅에서 아직 위치를 공유하지 않았습니다.';

  @override
  String get chatOpenMaps => '지도에서 열기';

  @override
  String get chatCopyCoordinates => '좌표 복사';

  @override
  String get chatOpenMapsFailed => '이 위치의 지도를 열지 못했습니다.';

  @override
  String get chatLocationSent => '위치를 보냈습니다.';

  @override
  String get chatLocationSendFailed => '이 위치를 보내지 못했습니다. 다시 시도하세요.';

  @override
  String get learnSettingsSaveFailed => '훈련 설정을 저장할 수 없습니다. 다시 시도해 주세요.';

  @override
  String get accountSectionPrivacy => '개인정보 및 권한';

  @override
  String get accountPersonalInfoList => '수집하는 개인정보';

  @override
  String get accountThirdPartyShareList => '제3자 제공';

  @override
  String get accountPermissionList => '권한';

  @override
  String get privacyConsentTitle => 'DitMesh에 오신 것을 환영합니다';

  @override
  String get privacyConsentSummary => 'DitMesh는 채팅에 Tox 피어 투 피어 네트워크를 사용합니다. 계속하기 전에 개인정보 처리방침과 이용 약관을 읽고 데이터와 권한이 어떻게 처리되는지 확인하세요.';

  @override
  String get privacyConsentAccept => '동의하고 계속';

  @override
  String get privacyConsentDecline => '동의하지 않고 종료';

  @override
  String get privacyConsentSaving => '저장 중…';

  @override
  String get privacyConsentSaveFailed => '선택을 저장하지 못했습니다. 다시 시도해 주세요.';

  @override
  String get listenMicPurposeTitle => '마이크 접근';

  @override
  String get listenMicPurposeBody => 'DitMesh는 ‘듣기’ 화면에서 모스 부호를 해독하는 데만 마이크를 사용합니다. 오디오는 기기에서 처리되며 업로드되지 않습니다.';

  @override
  String get listenMicPurposeContinue => '계속';

  @override
  String get personalInfoListText => 'DitMesh는 Tox 신원, 연락처, 그룹, 메시지, 초안, 북마크, 학습 데이터 및 설정을 앱 저장 공간에 보관합니다. 개발자는 이 데이터를 받지 않습니다. 위치를 보내면 선택한 상대방의 채팅 기록에 저장됩니다. 선택 사항인 주변 검색은 작동하는 동안 대략적인 위치를 공유합니다.';

  @override
  String get thirdPartyShareText => '메시지와 프로필은 Tox를 통해 대상 상대에게 직접 전송됩니다. 상대방은 IP 주소를 볼 수 있고 공개 부트스트랩 노드는 연결을 확인할 수 있습니다. 자동 노드 목록은 nodes.tox.chat을 사용합니다. 지도 앱에서 위치를 열거나 클라우드 파일 제공업체를 선택하면 해당 서비스가 공유하기로 한 정보를 처리합니다.\n\nAndroid에서는 Google ML Kit로 기기에서 QR 코드를 스캔합니다. Google은 앱 버전, 기기 정보, 스캔 성능 등의 진단 및 사용 지표를 받습니다. 카메라 이미지와 해독한 QR 코드 내용은 기기에서 처리되며 Google로 전송되지 않습니다.';

  @override
  String get permissionListText => '마이크: 기기에서 모스 부호 오디오를 해독합니다.\n카메라: Tox ID QR 코드를 스캔합니다.\n위치: 앱을 사용 중일 때 그리드 로케이터 입력, 위치 전송 또는 선택적인 주변 검색에 사용합니다.\n알림: 기기에서 메시지 알림을 표시합니다.\nApple 기기의 로컬 네트워크: 로컬 노드에 연결합니다.\n파일 선택 및 공유: 선택한 파일을 가져오거나 내보냅니다.';

  @override
  String get technicalSupportText => '연결 문제\n네트워크를 확인한 후 네트워크 설정에서 부트스트랩 노드를 확인하세요. 메시지가 전달되려면 양쪽 모두 통신 가능한 Tox 연결이 필요합니다.\n\n마이크\n듣기를 시작할 수 없다면 시스템 설정에서 DitMesh에 마이크 권한이 있는지, 마이크를 사용할 수 있는지 확인하세요. 해독이 잘 되지 않으면 소리가 나는 곳을 마이크 가까이 옮겨 보세요.\n\n문제 보고\n기기, 운영체제, 앱 버전과 재현 단계를 적으세요. 공개 보고서에 개인 메시지, 신원 파일, 암호 문구 또는 백업을 첨부하지 마세요.';

  @override
  String get legalDocumentUnavailable => '이 문서를 불러올 수 없습니다.';

  @override
  String get firstChatNextTitle => '친구와 실제 교신을 시작할까요?';

  @override
  String get firstChatChooseFriend => '친구 선택';

  @override
  String get firstChatExchangeTitle => '4. CQ 보내고 듣고 답하기';

  @override
  String get firstChatExchangeBody => '친구에게 CQ를 전송하세요. 친구가 듣고 전건으로 답하도록 요청하세요. 답장을 재생하고 메시지 플레이어에서 원래 리듬과 내 속도를 비교하세요.';

  @override
  String get firstChatReceiptBody => '대기 중은 기기에 저장됨, 전송됨은 전송 계층에서 수락됨을 뜻합니다. 전달됨에는 상대의 수신 확인이 필요합니다. 그룹 확인은 최소 한 명의 수신이며 모두가 들었다는 뜻은 아닙니다.';

  @override
  String pendingReviewDismissAllBody(int count) {
    return '복원된 메시지 $count개를 무시할까요? 검토 대기 중인 로컬 사본이 영구적으로 삭제됩니다.';
  }

  @override
  String get pendingReviewDismissed => '복원된 메시지를 무시했습니다.';

  @override
  String get pendingReviewUndo => '실행 취소';

  @override
  String get pendingReviewSaveError => '변경 사항을 저장할 수 없습니다. 메시지 목록은 유지되었습니다.';

  @override
  String get restoreXCurrentIdentity => '이 기기의 현재 ID';

  @override
  String get restoreXLockedIdentity => '잠겨 있습니다. 이름과 지문을 확인할 수 없습니다.';

  @override
  String get restoreXNoCurrentIdentity => '이 기기에 ID가 없습니다.';

  @override
  String get restoreXBackupIdentity => '이 백업의 ID';

  @override
  String get restoreXPassphraseHelp => '이 백업을 만들 때 설정한 암호 문구를 입력하세요.';

  @override
  String get restoreXPendingReviewTitle => '검토할 복원된 메시지';

  @override
  String get groupInviteAcceptanceFailed => '초대를 수락할 수 없습니다';

  @override
  String get groupInviteRetryAccept => '수락 다시 시도';

  @override
  String get chatDraftOfflineQueue => '보내기를 누르면 연락처가 온라인이 될 때까지 이 기기에서 대기합니다.';

  @override
  String get chatDraftQueued => '이 기기의 전송 대기열에 추가했습니다.';

  @override
  String get chatKeyTouchHint => '화면의 키를 길게 누르세요';

  @override
  String get chatPaddleTouchHint => '화면의 패들을 길게 누르세요';

  @override
  String get keysSpace => '스페이스';

  @override
  String get keysLeftControl => '왼쪽 Ctrl';

  @override
  String get keysRightControl => '오른쪽 Ctrl';

  @override
  String get keysBindingUnchanged => '이전 키 할당은 변경되지 않았습니다.';

  @override
  String get backupXGoToPassphrase => '백업 암호 문구 설정';

  @override
  String get restoreXFirstConfirmTitle => '이 백업을 복원하시겠어요?';

  @override
  String get restoreXFirstConfirmBody => '백업에 나열된 신원과 데이터를 복원합니다. 복원을 확인하기 전에 이전 기기에서 이 신원을 사용하는 DitMesh를 종료하세요. 복원 후 이 기기가 연결을 시도합니다.';

  @override
  String get restoreXFirstConfirm => '복원 확인';

  @override
  String get deliveryMessageTime => '메시지 시간';

  @override
  String chatPracticeFromConversation(String name) {
    return '대화 출처: $name';
  }

  @override
  String get chatRefreshMembers => '멤버 새로고침';

  @override
  String get pendingSendingUncancellable => '전송이 시작되면 취소할 수 없습니다.';

  @override
  String get diagWaitForPeer => '상대가 온라인이 될 때까지 기다리거나 대기 중인 메시지를 확인하세요.';

  @override
  String get diagReconnectOwnNote => '이 기기만 다시 연결합니다. 상대방의 연결에는 영향이 없습니다.';

  @override
  String get chatScanQrPermissionHelp => '카메라 접근이 거부되었습니다. 시스템 설정에서 DitMesh의 카메라 사용을 허용하거나 전체 Tox ID를 붙여 넣으세요.';

  @override
  String get groupInviteReconnectHint => '이 기기의 Tox 연결이 끊어졌습니다. 다시 연결된 다음 초대 수락을 재시도하세요.';

  @override
  String restoreXReviewAction(int count) {
    return '메시지 $count개 검토';
  }

  @override
  String get locationEnableHere => '현재 위치를 사용하려면 이 페이지의 위치 스위치를 켜세요.';

  @override
  String chatSearchConversationScope(String name) {
    return '$name 대화에서 검색';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return '백업을 저장했습니다: $name';
  }

  @override
  String get accountBackupCopyLocation => '저장 위치 복사';

  @override
  String get accountNotificationsPermitted => '시스템에서 알림 허용됨';

  @override
  String workbenchDeleteClipTitle(String name) {
    return '‘$name’을(를) 삭제할까요?';
  }

  @override
  String get workbenchDeleteClipAndFile => '저장한 구간과 메모, DitMesh 안의 로컬 녹음이 삭제됩니다. 가져온 원본 파일은 그대로 남습니다.';

  @override
  String get workbenchDeleteClipOnly => '저장한 구간과 메모가 삭제됩니다. 녹음 파일은 그대로 남습니다.';

  @override
  String get workbenchRemovedClipAndFile => '클립과 로컬 녹음을 삭제했습니다.';

  @override
  String get workbenchRemovedClip => '클립을 삭제했습니다. 녹음 파일은 삭제하지 않았습니다.';

  @override
  String get workbenchRemovedClipFileError => '클립은 삭제했지만 DitMesh의 로컬 녹음은 삭제하지 못했습니다.';

  @override
  String get chatRejectRequestTitle => '이 친구 요청을 거절할까요?';

  @override
  String get chatRejectRequestBody => '이 요청과 이 사람의 이후 친구 요청이 숨겨집니다. ‘연락처 → 거절한 요청’에서 다시 허용할 수 있습니다.';

  @override
  String get chatRequestRejected => '요청을 거절했습니다. 이후 요청은 ‘연락처 → 거절한 요청’에서 관리할 수 있습니다.';

  @override
  String get chatRejectedRequests => '거절한 요청';

  @override
  String get chatRejectedRequestsHelp => '이 공개 키의 친구 요청은 이 기기에서 숨겨집니다. 새 요청을 허용해도 연락처 차단이 해제되지는 않습니다.';

  @override
  String get chatRejectedRequestsEmpty => '거절한 발신자가 없습니다.';

  @override
  String get chatAllowFutureRequests => '새 요청 허용';

  @override
  String get chatFutureRequestsAllowed => '요청 필터가 해제되었습니다. 별도로 차단했다면 차단은 유지됩니다.';

  @override
  String get moderationBlockRequestTitle => '이 요청을 보낸 사람을 차단할까요?';

  @override
  String get moderationBlockRequestBody => '현재 요청을 거절하고 이 기기에서 이 사람의 이후 개인 메시지, 친구 요청과 그룹 초대를 차단합니다. 상대에게 알림을 보내지 않습니다.';

  @override
  String get accountBackupShareClosed => '시스템 공유를 닫았습니다. 백업을 다시 공유할 수 있습니다.';

  @override
  String get nearbyHideSession => '이 근처 세션 숨기기';

  @override
  String get nearbySessionHidden => '이번 근처 세션을 숨겼습니다. 이 사람이 새 세션을 시작하면 다시 나타날 수 있습니다.';

  @override
  String get pendingReviewOpenConversation => '원래 대화 열기';

  @override
  String get pendingReviewMissingContact => '이 대화는 지금 사용할 수 없습니다. 다시 보내기 전에 연락처를 복원하거나 추가하세요.';

  @override
  String get pendingReviewMissingGroup => '이 그룹은 지금 사용할 수 없습니다. 다시 보내기 전에 그룹에 다시 가입하세요.';

  @override
  String get pendingReviewIgnoreCopy => '이 사본 무시';

  @override
  String pendingReviewDismissedCount(int count) {
    return '복원된 사본 $count개를 무시했습니다.';
  }

  @override
  String get groupPracticeCompleteTitle => '이 연습을 종료할까요?';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return '완료한 $done/$total 라운드의 결과가 이 기기에 남습니다. 미완료 라운드는 미완료로 유지되며 종료 후에는 변경할 수 없습니다.';
  }

  @override
  String get groupPracticeEnded => '연습이 종료되었습니다. 저장한 라운드와 점수는 읽기 전용입니다.';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return '이 녹음의 길이는 $actual입니다. 저장된 클립에는 최소 $minimum이 필요합니다. 원래 구간을 복원하려면 더 긴 WAV를 선택하세요.';
  }

  @override
  String get deliveryFailedNext => '발신함을 열어 이 메시지의 전송을 다시 시도하세요.';

  @override
  String get chatMemberLocations => '구성원 위치';

  @override
  String chatLocationShareGroup(String name) {
    return '$name에 현재 위치를 보낼까요? 그룹 구성원은 이 위치를 저장하거나 전달할 수 있습니다.';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return '예상 정확도: ${meters}m';
  }

  @override
  String get chatLocationMapsConfirm => '선택한 좌표가 외부 지도 서비스로 전송될 수 있습니다.';

  @override
  String get chatLiveLocationTitle => '실시간 위치';

  @override
  String get chatLiveLocationShare => '실시간 위치 공유';

  @override
  String get chatLiveLocationDetails => '선택한 사람만 위치 업데이트를 받습니다. 앱에서 나가거나 창을 숨기면 공유가 중지됩니다.';

  @override
  String get chatLiveLocationApproximate => '대략적인 위치(약 1km 격자)';

  @override
  String get chatLiveLocationPrecise => '이번 공유에 정확한 위치 허용';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes분';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · $count명 선택됨 · 남은 시간 $remaining';
  }

  @override
  String get chatLiveLocationStart => '공유 시작';

  @override
  String get chatLiveLocationStop => '공유 중지';

  @override
  String get chatLiveLocationUnsupported => '이 채팅에서는 실시간 공유를 사용할 수 없습니다. 현재 위치를 한 번만 보낼 수 있습니다.';

  @override
  String get chatLiveLocationNoPeers => '온라인 상태인 대상 사용자가 없습니다.';

  @override
  String get chatLiveLocationWaiting => '상대방이 실시간 위치를 공유할 때까지 기다리는 중입니다.';

  @override
  String chatLiveLocationReceived(String time) {
    return '실시간 위치 · $time에 받음';
  }

  @override
  String get chatLiveLocationAudienceLimit => '현재 그룹 구성원을 최대 32명까지 선택하세요.';

  @override
  String get chatLiveLocationEnded => '실시간 위치 공유가 종료되었습니다.';

  @override
  String get chatLiveLocationShareOther => '새로 공유하기 전에 현재 공유를 중지하세요.';

  @override
  String get chatLiveLocationUpdateUnavailable => '위치를 업데이트할 수 없습니다.';

  @override
  String get chatLiveLocationGroupAudience => '그룹 구성원은 변경될 수 있습니다. 확인한 사람만 실시간 위치를 받습니다.';

  @override
  String get chatLiveLocationView => '실시간 위치 보기';

  @override
  String get chatLiveLocationUpdateSent => '위치 업데이트를 보냈습니다.';

  @override
  String get chatLiveLocationWaitingForViewer => '받는 사람이 위치 페이지를 열 때까지 기다리는 중입니다.';

  @override
  String get chatLocationMapsAppleProviders => 'Apple 지도에서 먼저 엽니다. 열 수 없으면 OpenStreetMap을 사용합니다.';

  @override
  String get chatLocationMapsSystemProviders => '기본 지도 앱에서 먼저 엽니다. 열 수 없으면 OpenStreetMap을 사용합니다.';

  @override
  String get chatLocationMapsWebProvider => '브라우저에서 OpenStreetMap을 엽니다.';

  @override
  String get chatMemberLocationsOnMap => '지도에서 구성원 위치 보기';

  @override
  String get chatMemberMapView => '지도';

  @override
  String get chatMemberListView => '목록';

  @override
  String get chatMemberMapFit => '모든 위치 표시';

  @override
  String get chatMemberMapAccessibility => '그룹 구성원이 공유한 위치 지도';

  @override
  String get chatMemberMapEmpty => '현재 그룹 구성원 중 위치를 공유한 사람이 없습니다.';

  @override
  String get chatMemberMapZoomIn => '확대';

  @override
  String get chatMemberMapZoomOut => '축소';

  @override
  String get nearbyNotSharing => '현재 대략적인 위치를 공유하지 않음';

  @override
  String get nearbySharingNow => '대략적인 위치 공유 중';

  @override
  String nearbySharingUntil(String time) {
    return '늦어도 $time까지 대략적인 위치 공유';
  }

  @override
  String get chatLocationSnapshotType => '일회성 위치, 실시간으로 업데이트되지 않음';

  @override
  String get chatMemberMapSnapshotLegend => '일회성 핀은 마지막으로 공유된 위치를 표시합니다.';

  @override
  String get chatMemberMapChoosePin => '핀을 탭하면 위치를 공유한 시간을 볼 수 있습니다.';
}
