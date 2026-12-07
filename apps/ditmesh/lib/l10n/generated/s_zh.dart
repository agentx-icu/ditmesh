// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 's.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class SZh extends S {
  SZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => '聊天';

  @override
  String get navGroups => '群组';

  @override
  String get navMe => '我';

  @override
  String get navReference => '参考';

  @override
  String get navChatDescription => '基于 Tox P2P 的无服务器一对一莫尔斯通联。';

  @override
  String get navGroupsDescription => '群组网络 — 多位报务员在同一共享频道上拍发。';

  @override
  String get navReferenceDescription => '字母表、规程符号、Q 简语、缩写，以及双向翻译器。';

  @override
  String get navMeDescription => '你的呼号、Tox 身份、进度与设置。';

  @override
  String get shellOfflineBanner => '离线：未连接到 Tox 网络。消息将在你恢复在线后发送。';

  @override
  String get actionOk => '确定';

  @override
  String get actionCancel => '取消';

  @override
  String get actionSave => '保存';

  @override
  String get actionDelete => '删除';

  @override
  String get actionCopy => '复制';

  @override
  String get actionShare => '分享';

  @override
  String get actionRetry => '重试';

  @override
  String get actionClose => '关闭';

  @override
  String get actionSearch => '搜索';

  @override
  String get actionSettings => '设置';

  @override
  String get connectionConnecting => '连接中…';

  @override
  String get connectionOnline => '在线';

  @override
  String get connectionOffline => '离线';

  @override
  String get messageStatusPending => '已在本机排队';

  @override
  String get messageStatusPendingDetail => '消息已保存在本机，双方应用同时运行且网络可达时会继续发送。';

  @override
  String get messageStatusSending => '发送中';

  @override
  String get messageStatusSent => '已发送';

  @override
  String get messageStatusUnconfirmed => '发送结果未确认。再次发送前请向收件人确认。';

  @override
  String get messageStatusFailed => '发送失败';

  @override
  String get errorWrongPassword => '密码错误，请重试。';

  @override
  String get errorPeerOffline => '该好友离线。消息会在本机排队，等对方可达后发送。';

  @override
  String get errorInvalidToxId => '这不是有效的 Tox ID（应为 76 位十六进制字符）。';

  @override
  String get errorAlreadyFriend => '这个 Tox ID 已在你的好友列表中。';

  @override
  String get errorOwnId => '这是你自己的 Tox ID。';

  @override
  String get errorGroupNotFound => '未找到该群组。';

  @override
  String get errorMessageTooLong => '消息超出单条 Tox 消息的长度上限。';

  @override
  String get errorChatHistoryUnavailable => '聊天记录未能保存。请检查设备存储。';

  @override
  String get errorChatSendHistoryUnconfirmed => '消息可能已经发出，但聊天记录未能保存。请确认后再发。';

  @override
  String get errorUnknown => '出了点问题';

  @override
  String get errorTeardownUnconfirmed => '上一个 Tox 会话尚未完全停止。请稍后重试，或重启应用。';

  @override
  String get errorIdentityDeletionPending => '身份已经移除，本地文件尚待清理。请检查设备存储后重试。';

  @override
  String get errorIdentityRecoveryPending => '上一个身份仍在等待恢复。请重启应用重试，或删除身份数据后重新开始。';

  @override
  String get languageTitle => '语言';

  @override
  String get languageSystemDefault => '跟随系统';

  @override
  String get languageSaveFailed => '无法保存语言设置，请重试。';

  @override
  String learnLessonOf(int lesson, int total) {
    return '第 $lesson 课 / 共 $total 课';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$total 个中抄对 $correct 个';
  }

  @override
  String learnRoundOf(int round) {
    return '第 $round 轮';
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
      other: '已发 $count 个字符',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target 漏抄';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target 听成了 $answered';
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
      other: '$count 个字符',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条',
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
    return '已跳过（无莫尔斯电码）：$chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Koch 序号：$position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return '估计 $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID 已复制到剪贴板';

  @override
  String get accountShowQr => '显示二维码';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => '显示名称';

  @override
  String get accountDisplayNameHint => '你的呼号或昵称';

  @override
  String get accountDisplayNameRequired => '请输入显示名称';

  @override
  String get accountStatusMessage => '状态消息';

  @override
  String get accountPassword => '密码';

  @override
  String get accountPasswordOptional => '密码（可选）';

  @override
  String get accountConfirmPassword => '确认密码';

  @override
  String get accountPasswordsDoNotMatch => '两次输入的密码不一致';

  @override
  String get accountShowPassword => '显示密码';

  @override
  String get accountHidePassword => '隐藏密码';

  @override
  String get accountStrengthWeak => '弱：至少使用 8 个字符';

  @override
  String get accountStrengthFair => '一般：12 个以上字符并混合多种类型更好';

  @override
  String get accountStrengthStrong => '强';

  @override
  String get accountStartupInspecting => '正在检查你的身份…';

  @override
  String get accountStartupOpening => '正在打开你的身份…';

  @override
  String get accountStartupFailedTitle => '无法启动';

  @override
  String get accountStartupFailedBody => 'DitMesh 无法读取你的身份。没有做任何更改；你可以重试。';

  @override
  String get accountConnectionTapToReconnect => '点按重新连接';

  @override
  String get accountWelcomeTitle => '你的身份只保存在这台设备上';

  @override
  String get accountWelcomeIntro => 'DitMesh 使用 Tox 点对点网络，无需注册账号。你的身份是一对保存在本机的密钥。';

  @override
  String get accountWelcomePointNoServer => '无需中心消息服务器、手机号或电子邮件。报务员之间直接用莫尔斯电码通联。';

  @override
  String get accountWelcomePointTraining => '使用直键或双桨键拍发莫尔斯电码，进行单聊和群聊。';

  @override
  String get accountWelcomePointBackup => '没有人能为你找回身份。创建后请立即备份，否则设备丢失时身份也会一起丢失。';

  @override
  String get accountCreateIdentity => '创建身份';

  @override
  String get accountRestoreFromBackup => '从备份恢复';

  @override
  String get accountCreateTitle => '创建你的身份';

  @override
  String get accountCreateBody => '取一个别人能看到的名字。密码用于加密本机上的身份文件；如果你希望不输密码就能打开应用，可以留空。';

  @override
  String get accountCreateButton => '创建';

  @override
  String get accountCreating => '创建中…';

  @override
  String get accountBackupTitle => '现在就备份你的身份';

  @override
  String get accountBackupBody => '如果本机数据丢失且没有可用备份，就无法找回此身份。请妥善保管备份文件和备份口令。';

  @override
  String get accountBackupWhatIsInside => '备份文件包含用密码加密的身份密钥和你的训练进度。请把它保存在本机以外的安全位置。';

  @override
  String get accountBackupWhatIsInsidePlain => '备份文件包含未加密的身份密钥和你的训练进度。拿到这个文件的人都能使用你的身份：如需加密密钥，请先设置密码，并把文件保存在安全位置。';

  @override
  String get accountPasswordScope => '密码用于加密你的身份密钥。消息记录在磁盘上仍未加密，可借助设备加密来保护。';

  @override
  String get accountSectionNotifications => '通知';

  @override
  String get accountNotificationsSystemManaged => '通知权限由系统管理。';

  @override
  String get accountNotificationsEnable => '显示通知';

  @override
  String get accountNotificationsEnableSubtitle => '新消息、好友请求和群组邀请';

  @override
  String get accountNotificationsContent => '显示消息内容';

  @override
  String get accountNotificationsContentSubtitle => '关闭后，消息通知隐藏会话名、发言人、正文和电码。锁屏是否显示通知由系统设置决定。';

  @override
  String get accountNotificationsAllow => '允许通知';

  @override
  String get accountNotificationsAllowSubtitle => '向系统请求通知权限';

  @override
  String get accountNotificationsBlocked => '已在系统设置中屏蔽';

  @override
  String get accountNotificationsBlockedSubtitle => '在 Android 中打开“设置 → 应用 → DitMesh → 通知”，然后开启消息通知。';

  @override
  String get accountNotificationsDenied => 'DitMesh 的通知已在系统设置中关闭。';

  @override
  String get accountBackupSaveFile => '保存备份文件';

  @override
  String get accountBackupShareFile => '分享备份文件';

  @override
  String get accountBackupSaved => '备份已保存。请在所选位置查找 .mcqbackup 备份文件。';

  @override
  String get accountBackupNotSaved => '已取消本次保存。你可以再次导出备份。';

  @override
  String get accountBackupShareReturned => '已打开系统分享。请在所选文件夹或接收应用中查找 .mcqbackup 备份文件。';

  @override
  String get accountBackupFailed => '无法写入备份';

  @override
  String get accountBackupAcknowledge => '我了解如果设备数据丢失且没有备份，我将无法找回身份。';

  @override
  String get accountBackupContinue => '进入 DitMesh';

  @override
  String get accountBackupShowQrHint => '朋友通过你的 Tox ID 添加你。可以以文本或二维码的形式分享。';

  @override
  String get accountRestoreTitle => '从备份恢复';

  @override
  String get accountRestoreBody => '选择一个由 DitMesh 导出的备份文件。如果该身份设置了密码，这里需要输入。';

  @override
  String get accountRestoreChooseFile => '选择备份文件';

  @override
  String get accountRestoreNoFile => '请先选择备份文件';

  @override
  String get accountRestoreButton => '恢复';

  @override
  String get accountRestoring => '恢复中…';

  @override
  String get accountRestoreInvalidFile => '这个文件不是 DitMesh 备份。';

  @override
  String get accountRestoreReplacesWarning => '恢复将替换当前设备上的身份。';

  @override
  String get accountUnlockTitle => '解锁你的身份';

  @override
  String get accountUnlockBody => '你的身份文件已加密。请输入密码继续。';

  @override
  String get accountUnlockButton => '解锁';

  @override
  String get accountUnlocking => '解锁中…';

  @override
  String get accountUnlockRestoreInstead => '改为从备份恢复';

  @override
  String get accountMeNoIdentity => '未加载身份';

  @override
  String get accountSectionAccount => '账户';

  @override
  String get accountSectionTraining => '训练';

  @override
  String get accountSectionAbout => '关于';

  @override
  String get meNoteBackgroundTitle => '在手机上接收消息';

  @override
  String get meNoteBackgroundBody => 'DitMesh 是点对点应用，没有推送服务器，要接收消息请保持它打开。切到后台后手机很快会暂停 DitMesh：期间发给你的消息在对方那里可能已显示为已发送，等你重新打开 DitMesh 后才会送达。';

  @override
  String get meNoteScreenReaderTitle => '读屏软件与发报';

  @override
  String get meNoteScreenReaderBody => '使用读屏软件时无法按住直键、靠按压时长发出点和划。在聊天中请改用直键的“点”“划”操作，每激活一次双桨发一个码元，或用实体键盘发报。';

  @override
  String get accountSectionDanger => '危险操作';

  @override
  String get accountEditProfile => '编辑资料';

  @override
  String get accountEditProfileBody => '会显示给 Tox 网络上的好友。';

  @override
  String get accountSetPassword => '设置密码';

  @override
  String get accountChangePassword => '修改密码';

  @override
  String get accountRemovePassword => '移除密码';

  @override
  String get accountCurrentPassword => '当前密码';

  @override
  String get accountNewPassword => '新密码';

  @override
  String get accountPasswordUpdated => '密码已更新';

  @override
  String get accountPasswordRemoved => '密码已移除';

  @override
  String get accountProfileUpdated => '资料已更新';

  @override
  String get accountExportBackup => '导出备份';

  @override
  String get accountExportBackupSubtitle => '把你的身份和训练进度保存到文件';

  @override
  String get accountTrainingDefaults => '播放与训练默认值';

  @override
  String get accountTrainingDefaultsSubtitle => '速度、音调、Farnsworth 间距';

  @override
  String get accountAboutLicence => '许可证';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => '源代码';

  @override
  String get accountAboutSourceCopied => '源代码链接已复制';

  @override
  String get accountAboutBackend => '后端';

  @override
  String get screenshotDemoBackend => '演示会话，网络状态为模拟数据';

  @override
  String get accountDeleteIdentity => '删除身份';

  @override
  String get accountDeleteIdentitySubtitle => '从本机抹除这个身份、聊天记录和训练进度';

  @override
  String get accountDeleteDialogTitle => '删除这个身份？';

  @override
  String get accountDeleteDialogBody => '这会从本机删除你的身份、聊天记录和训练进度。没有备份将无法找回。输入 DELETE 以确认。';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => '输入 DELETE';

  @override
  String get accountDeleteButton => '删除';

  @override
  String get accountRecoveryPendingDiscard => '丢弃等待恢复的身份并重新开始';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return '已选择备份文件（$bytes 字节）';
  }

  @override
  String get chatSearchConversations => '搜索会话';

  @override
  String get chatNoConversations => '还没有会话';

  @override
  String get chatNoSearchResults => '没有匹配的会话';

  @override
  String get chatPin => '置顶';

  @override
  String get chatUnpin => '取消置顶';

  @override
  String get chatMarkRead => '标为已读';

  @override
  String get chatDelete => '删除';

  @override
  String get chatDeleteConversationTitle => '删除会话？';

  @override
  String get chatDeleteConversationBody => '将删除本机上这个会话的历史记录。Tox 不保留副本。';

  @override
  String get chatDraftPrefix => '草稿：';

  @override
  String get chatSelectConversation => '选择一个会话';

  @override
  String get chatContacts => '联系人';

  @override
  String get chatNoMessages => '还没有消息 — 呼叫 CQ 开始通联。';

  @override
  String get chatTrainingMode => '训练模式';

  @override
  String get chatTrainingModeOn => '训练模式已开：隐藏文本';

  @override
  String get chatTrainingModeOff => '训练模式已关';

  @override
  String get chatAutoPlay => '自动播放收到的电码';

  @override
  String get chatAutoPlayOn => '自动播放已开：新消息到达即播放';

  @override
  String get chatAutoPlayOff => '自动播放已关';

  @override
  String get chatReveal => '显示';

  @override
  String get chatHiddenText => '先听，再显示';

  @override
  String get chatPlay => '播放莫尔斯';

  @override
  String get chatStop => '停止';

  @override
  String get chatPlaybackSettings => '播放设置';

  @override
  String get chatCharacterSpeed => '字符速度';

  @override
  String get chatFarnsworthSpeed => 'Farnsworth 速度';

  @override
  String get chatTone => '音调';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => '成员';

  @override
  String get chatLeaveGroup => '退出群组';

  @override
  String get chatLeaveGroupTitle => '退出这个群组？';

  @override
  String get chatLeaveGroupBody => '你将不再收到消息。之后可凭 群聊 ID 重新加入。';

  @override
  String get chatLeave => '退出';

  @override
  String get chatConferenceNote => '旧式会议群：此处无法使用莫尔斯键控元数据（v2）。文本仍然可用。';

  @override
  String get chatClearHistory => '清空历史记录';

  @override
  String get chatModeStraightKey => '直键';

  @override
  String get chatModePaddles => '双桨';

  @override
  String get chatKeyMessage => '用电键拍发消息';

  @override
  String get chatSend => '发送';

  @override
  String get chatTooLong => '超出单条 Tox 消息的长度上限';

  @override
  String get chatKeyHint => '在电键区按键，或按空格';

  @override
  String get chatPaddleHint => '点按双桨，或按住 Ctrl（左 点，右 划）';

  @override
  String get chatDeleteLast => '删除最后一个字符';

  @override
  String get chatNoFriends => '还没有好友。用对方的 Tox ID 添加一位。';

  @override
  String get chatNoRequests => '没有待处理的请求';

  @override
  String get chatAddFriend => '添加好友';

  @override
  String get chatMyToxId => '我的 Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID（76 位十六进制字符）';

  @override
  String get chatRequestPublicKey => '申请者公钥（64 个十六进制字符）';

  @override
  String get chatToxIdInvalid => 'Tox ID 必须正好是 76 位十六进制字符';

  @override
  String get chatToxIdOwn => '这是你自己的 Tox ID';

  @override
  String get chatToxIdAlreadyFriend => '已在你的好友列表中';

  @override
  String get chatRequestMessage => '附言';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => '发送请求';

  @override
  String get chatRequestSent => '好友请求已发送';

  @override
  String get chatScanQr => '扫描二维码';

  @override
  String get chatScanQrDesktopHint => '当前平台不支持摄像头扫码，请粘贴 Tox ID。';

  @override
  String get chatScanQrManualHint => '相机不可用。请粘贴完整 Tox ID，或重新尝试扫码。';

  @override
  String get chatScanQrTitle => '扫描 Tox ID';

  @override
  String get chatScanQrNotToxId => '这个二维码不是 Tox ID';

  @override
  String get chatAccept => '接受';

  @override
  String get chatReject => '拒绝';

  @override
  String get chatCopied => '已复制到剪贴板';

  @override
  String get chatNoIdentity => '未加载身份';

  @override
  String get chatRemoveFriend => '删除好友';

  @override
  String get chatRemoveFriendTitle => '删除这位好友？';

  @override
  String get chatRemoveFriendBody => '对方将无法再给你发消息。';

  @override
  String get chatRemove => '删除';

  @override
  String get chatNoGroups => '还没有群组。创建一个，或凭 群聊 ID 加入。';

  @override
  String get chatCreateGroup => '创建群组';

  @override
  String get chatJoinGroup => '加入群组';

  @override
  String get chatGroupName => '群组名称';

  @override
  String get chatGroupNameRequired => '请给群组取个名字';

  @override
  String get chatAdvanced => '高级';

  @override
  String get chatLegacyConference => '旧式会议群（兼容旧客户端）';

  @override
  String get chatLegacyConferenceHint => '不推荐：没有固定 群聊 ID，也没有莫尔斯元数据。';

  @override
  String get chatCreate => '创建';

  @override
  String get chatChatIdLabel => '群聊 ID（64 位十六进制字符）';

  @override
  String get chatChatIdInvalid => '群聊 ID 必须正好是 64 位十六进制字符';

  @override
  String get chatPassword => '密码（可选）';

  @override
  String get chatJoin => '加入';

  @override
  String get chatJoinRequested => '加入中 — 找到一位成员后群组就会出现。';

  @override
  String get chatConferenceBadge => '会议群';

  @override
  String get chatCopyChatId => '复制 群聊 ID';

  @override
  String get learnContinueLesson => '继续课程';

  @override
  String get learnSettings => '训练设置';

  @override
  String get learnIdentityRequired => '创建或解锁身份后即可开始训练。进度随身份保存，会一同进入备份。';

  @override
  String get learnProgressSaveFailed => '无法保存进度。在 DitMesh 关闭前，本次成绩仍然有效。';

  @override
  String get toolsTitle => '无线电工具';

  @override
  String get toolsGridTitle => '网格定位';

  @override
  String get toolsGridHint => '坐标换算网格、两地距离与天线方位';

  @override
  String get toolsBandsTitle => '频段与天线';

  @override
  String get toolsBandsHint => '频率所在频段、波长与偶极天线长度';

  @override
  String get toolsSpeedTitle => '报速换算';

  @override
  String get toolsSpeedHint => 'WPM 换算点长、间隔与每分钟字符数';

  @override
  String get toolsRstTitle => 'RST 信号报告';

  @override
  String get toolsRstHint => '组合信号报告并查看每一位的含义';

  @override
  String get toolsClockTitle => 'UTC 时钟';

  @override
  String get toolsClockHint => '日志使用的 UTC 时间与本地时间';

  @override
  String get toolsGridFromCoordinates => '由坐标求网格';

  @override
  String get toolsGridLatitude => '纬度';

  @override
  String get toolsGridLongitude => '经度';

  @override
  String get toolsGridCoordinatesHelp => '十进制度数；南纬、西经为负';

  @override
  String get toolsGridInvalidCoordinates => '纬度 -90 至 90，经度 -180 至 180';

  @override
  String get toolsGridLocator => '网格';

  @override
  String get toolsGridDistanceSection => '距离与方位';

  @override
  String get toolsGridMine => '我的网格';

  @override
  String get toolsGridTheirs => '对方网格';

  @override
  String get toolsGridInvalidLocator => '需 2、4、6 或 8 位，如 OM89ex';

  @override
  String get toolsGridCenter => '网格中心';

  @override
  String get toolsGridDistance => '距离';

  @override
  String get toolsGridShortPath => '短程方位';

  @override
  String get toolsGridLongPath => '长程方位';

  @override
  String get toolsBandsFrequency => '频率（MHz）';

  @override
  String get toolsBandsInvalidFrequency => '请输入大于 0 的频率';

  @override
  String toolsBandsRegionLabel(int number) {
    return '$number 区';
  }

  @override
  String get toolsBandsRegionHelp => '1 区：欧洲、非洲、中东 · 2 区：美洲 · 3 区：亚太（含中国）';

  @override
  String toolsBandsInBand(String band) {
    return '位于 $band 业余频段';
  }

  @override
  String get toolsBandsOutOfBand => '不在业余频段内';

  @override
  String get toolsBandsWavelength => '波长';

  @override
  String get toolsBandsDipole => '半波偶极天线（全长）';

  @override
  String get toolsBandsQuarterWave => '四分之一波长垂直天线';

  @override
  String get toolsBandsAntennaNote => '长度已乘 0.95 缩短系数，实际需修剪至谐振。';

  @override
  String get toolsBandsTable => '频段边界';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => '以上为 ITU 划分，请以你的执照与本国频率规划为准（通常更窄）。';

  @override
  String get toolsSpeedCharacter => '字符速度';

  @override
  String get toolsSpeedFarnsworth => 'Farnsworth 间隔';

  @override
  String get toolsSpeedOverall => '整体速度';

  @override
  String get toolsSpeedDit => '点';

  @override
  String get toolsSpeedDah => '划';

  @override
  String get toolsSpeedCharGap => '字符间隔';

  @override
  String get toolsSpeedWordGap => '单词间隔';

  @override
  String get toolsSpeedCpm => '每分钟字符数';

  @override
  String get toolsSpeedParis => '一个 PARIS 单词';

  @override
  String get toolsRstReadability => '可读度 (R)';

  @override
  String get toolsRstStrength => '信号强度 (S)';

  @override
  String get toolsRstTone => '音调 (T)';

  @override
  String get toolsRstReport => '报告';

  @override
  String get toolsRstCut => '竞赛简写';

  @override
  String get toolsRstPhone => '话音（无音调）';

  @override
  String get toolsRstR1 => '无法辨认';

  @override
  String get toolsRstR2 => '勉强可辨，偶尔听出个别字';

  @override
  String get toolsRstR3 => '相当困难才能辨认';

  @override
  String get toolsRstR4 => '基本没有困难';

  @override
  String get toolsRstR5 => '完全清晰';

  @override
  String get toolsRstS1 => '微弱，几乎察觉不到';

  @override
  String get toolsRstS2 => '很弱';

  @override
  String get toolsRstS3 => '弱';

  @override
  String get toolsRstS4 => '尚可';

  @override
  String get toolsRstS5 => '较好';

  @override
  String get toolsRstS6 => '好';

  @override
  String get toolsRstS7 => '较强';

  @override
  String get toolsRstS8 => '强';

  @override
  String get toolsRstS9 => '极强';

  @override
  String get toolsRstT1 => '极粗糙、很宽，像未整流交流';

  @override
  String get toolsRstT2 => '很粗糙的交流音，刺耳且宽';

  @override
  String get toolsRstT3 => '粗糙，已整流未滤波';

  @override
  String get toolsRstT4 => '粗糙，略有滤波痕迹';

  @override
  String get toolsRstT5 => '已滤波，但纹波调制很重';

  @override
  String get toolsRstT6 => '已滤波，有明显纹波';

  @override
  String get toolsRstT7 => '接近纯音，略有纹波';

  @override
  String get toolsRstT8 => '近乎完美，仅有轻微调制';

  @override
  String get toolsRstT9 => '纯净音调，毫无纹波';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => '本地时间';

  @override
  String get toolsClockNote => '通联日志与 QSL 卡片统一使用 UTC。';

  @override
  String get toolsPowerTitle => '功率与分贝';

  @override
  String get toolsPowerHint => '瓦与 dBm 互换、dB 换算倍数、对应的 S 表读数';

  @override
  String get toolsPowerSection => '功率电平';

  @override
  String get toolsPowerValue => '功率';

  @override
  String get toolsPowerInvalid => '请输入大于 0 的功率';

  @override
  String get toolsPowerLevel => '电平';

  @override
  String get toolsPowerSMeterHf => 'S 表读数（30 MHz 以下）';

  @override
  String get toolsPowerSMeterVhf => 'S 表读数（30 MHz 以上）';

  @override
  String get toolsPowerSMeterNote => 'IARU 1 区标准：短波 S9 为 -73 dBm，超短波 S9 为 -93 dBm，每个 S 单位 6 dB。';

  @override
  String get toolsPowerRatioSection => '分贝换算倍数';

  @override
  String get toolsPowerDb => '增益或损耗（dB）';

  @override
  String get toolsPowerRatio => '功率倍数';

  @override
  String get toolsPowerVoltageRatio => '电压倍数';

  @override
  String get toolsPowerSUnits => 'S 单位';

  @override
  String get toolsPowerDbNote => '功率翻倍增加 3 dB，十倍增加 10 dB。一个 S 单位是 6 dB，所以功率提高 10 dB 在对方那里还不到两个 S 单位。';

  @override
  String get toolsSwrTitle => '驻波比';

  @override
  String get toolsSwrHint => '由功率读数或阻抗求驻波比与回波损耗';

  @override
  String get toolsSwrFromPower => '由正向与反向功率';

  @override
  String get toolsSwrForward => '正向功率（W）';

  @override
  String get toolsSwrReflected => '反向功率（W）';

  @override
  String get toolsSwrInvalidPower => '正向功率需大于 0，反向功率需在 0 与正向功率之间';

  @override
  String get toolsSwrRatio => '驻波比';

  @override
  String get toolsSwrReturnLoss => '回波损耗';

  @override
  String get toolsSwrReflectedShare => '反射功率占比';

  @override
  String get toolsSwrMismatchLoss => '失配损耗';

  @override
  String get toolsSwrCoefficient => '反射系数';

  @override
  String get toolsSwrFromImpedance => '由负载阻抗';

  @override
  String get toolsSwrResistance => '电阻 R（Ω）';

  @override
  String get toolsSwrReactance => '电抗 X（Ω）';

  @override
  String get toolsSwrReference => '馈线阻抗 Z₀（Ω）';

  @override
  String get toolsSwrInvalidImpedance => '电阻需不小于 0，馈线阻抗需大于 0';

  @override
  String get toolsSwrNote => '1.5:1 以下很好，2:1 对多数电台没有问题；许多电台在 3:1 以上会自动降低功率。';

  @override
  String get toolsSunTitle => '日出与灰线';

  @override
  String get toolsSunHint => '你与对方网格今天的日出、正午与日落（UTC）';

  @override
  String get toolsSunDate => '今天（UTC）';

  @override
  String get toolsSunSunrise => '日出';

  @override
  String get toolsSunNoon => '太阳正午';

  @override
  String get toolsSunSunset => '日落';

  @override
  String get toolsSunDayLength => '白昼长度';

  @override
  String get toolsSunPolarDay => '极昼：太阳整天不落';

  @override
  String get toolsSunPolarNight => '极夜：太阳整天不升';

  @override
  String get toolsSunNote => '灰线：日出与日落前后约半小时，低频段沿昼夜分界线开放。请对照通联双方的时间。';

  @override
  String get toolsBeaconsTitle => 'NCDXF 信标';

  @override
  String get toolsBeaconsHint => '此刻 20 至 10 米各频率上是哪座 IARU 信标，以及它的位置';

  @override
  String get toolsBeaconsOnAir => '正在发射';

  @override
  String get toolsBeaconsSlotRemaining => '本时隙剩余';

  @override
  String get toolsBeaconsLocatorHelp => '输入你的网格即可看到到各信标的方位与距离。';

  @override
  String get toolsBeaconsSchedule => '全部信标';

  @override
  String get toolsBeaconsOnAirNow => '发射中';

  @override
  String toolsBeaconsNextIn(String time) {
    return '$time 后在 20 米发射';
  }

  @override
  String get toolsBeaconsNote => '每座信标以 22 WPM 的 CW 发送呼号，再以 100 W、10 W、1 W、0.1 W 各发一秒长划，每 10 秒升一个频段，3 分钟一个周期。时序依据本机时钟。';

  @override
  String get toolsBeaconsPlace4u1un => '联合国，纽约';

  @override
  String get toolsBeaconsPlaceVe8at => '伊努维克，加拿大西北地区';

  @override
  String get toolsBeaconsPlaceW6wx => '乌门亨山，加利福尼亚';

  @override
  String get toolsBeaconsPlaceKh6rs => '毛伊岛，夏威夷';

  @override
  String get toolsBeaconsPlaceZl6b => '马斯特顿，新西兰';

  @override
  String get toolsBeaconsPlaceVk6rbp => '罗利斯通，西澳大利亚';

  @override
  String get toolsBeaconsPlaceJa2igy => '朝熊山，日本';

  @override
  String get toolsBeaconsPlaceRr9o => '新西伯利亚，俄罗斯';

  @override
  String get toolsBeaconsPlaceVr2b => '香港';

  @override
  String get toolsBeaconsPlace4s7b => '科伦坡，斯里兰卡';

  @override
  String get toolsBeaconsPlaceZs6dn => '比勒陀利亚，南非';

  @override
  String get toolsBeaconsPlace5z4b => '基库尤，肯尼亚';

  @override
  String get toolsBeaconsPlace4x6tu => '特拉维夫，以色列';

  @override
  String get toolsBeaconsPlaceOh2b => '洛赫亚，芬兰';

  @override
  String get toolsBeaconsPlaceCs3b => '马德拉，葡萄牙';

  @override
  String get toolsBeaconsPlaceLu4aa => '布宜诺斯艾利斯，阿根廷';

  @override
  String get toolsBeaconsPlaceOa4b => '利马，秘鲁';

  @override
  String get toolsBeaconsPlaceYv5b => '加拉加斯，委内瑞拉';

  @override
  String get toolsFeedlineTitle => '馈线损耗';

  @override
  String get toolsFeedlineHint => '一段同轴线的损耗、电台端的驻波比、λ/4 与 λ/2 线段长度';

  @override
  String get toolsFeedlineCable => '线缆';

  @override
  String get toolsFeedlineLength => '长度（m）';

  @override
  String get toolsFeedlineFrequency => '频率（MHz）';

  @override
  String get toolsFeedlineSwr => '天线端驻波比';

  @override
  String get toolsFeedlinePower => '送入馈线的功率（W）';

  @override
  String get toolsFeedlineInvalid => '长度须 ≥ 0，频率与功率须 > 0，驻波比须 ≥ 1';

  @override
  String get toolsFeedlineMatchedLoss => '匹配时的损耗';

  @override
  String get toolsFeedlineTotalLoss => '该驻波比下的损耗';

  @override
  String get toolsFeedlineSwrAtRadio => '电台端看到的驻波比';

  @override
  String get toolsFeedlinePowerAtAntenna => '到达天线的功率';

  @override
  String get toolsFeedlineElectricalLength => '电长度';

  @override
  String get toolsFeedlineSections => '该频率下的线段长度';

  @override
  String get toolsFeedlineImpedance => '阻抗';

  @override
  String get toolsFeedlineVelocityFactor => '速度因数';

  @override
  String get toolsFeedlineQuarterWave => '四分之一波长（λ/4）';

  @override
  String get toolsFeedlineHalfWave => '半波长（λ/2）';

  @override
  String get toolsFeedlineNote => '衰减为标称值，实际线缆、接头与老化都会再增加损耗。含驻波比的损耗计入了反射功率在线上多次往返的消耗。';

  @override
  String get toolsLinkTitle => '链路预算';

  @override
  String get toolsLinkHint => '无线电视距、自由空间损耗与对方收到的信号';

  @override
  String get toolsLinkHorizonSection => '无线电视距';

  @override
  String get toolsLinkHeightA => '你的天线高度（m）';

  @override
  String get toolsLinkHeightB => '对方天线高度（m）';

  @override
  String get toolsLinkInvalidHeight => '高度须 ≥ 0';

  @override
  String get toolsLinkHorizonA => '你的视距';

  @override
  String get toolsLinkHorizonB => '对方的视距';

  @override
  String get toolsLinkLineOfSight => '视距通联距离';

  @override
  String get toolsLinkPathSection => '路径';

  @override
  String get toolsLinkPower => '发射功率（W）';

  @override
  String get toolsLinkTxLoss => '馈线损耗（dB）';

  @override
  String get toolsLinkTxGain => '你的天线增益（dBi）';

  @override
  String get toolsLinkRxGain => '对方天线增益（dBi）';

  @override
  String get toolsLinkFrequency => '频率（MHz）';

  @override
  String get toolsLinkDistance => '距离（km）';

  @override
  String get toolsLinkInvalid => '功率、频率与距离须 > 0，馈线损耗须 ≥ 0，增益须为数字';

  @override
  String get toolsLinkEirp => 'EIRP';

  @override
  String get toolsLinkErp => 'ERP';

  @override
  String get toolsLinkPathLoss => '自由空间损耗';

  @override
  String get toolsLinkReceived => '对方收到的信号';

  @override
  String get toolsLinkReceivedVoltage => '对方端电压（50 Ω）';

  @override
  String get toolsLinkSMeter => 'S 表';

  @override
  String get toolsLinkBeyondHorizon => '超出了这两个天线高度的无线电视距';

  @override
  String get toolsLinkNote => '均为自由空间数值；地形、建筑、树木与地面都会增加损耗，请当作最好情况。ERP 相对于偶极子，EIRP 相对于全向点源，二者相差 2.15 dB。';

  @override
  String get toolsCircuitTitle => '射频电路';

  @override
  String get toolsCircuitHint => 'LC 谐振与电抗、衰减器、阻抗匹配衰减网络';

  @override
  String get toolsCircuitResonanceSection => '谐振回路';

  @override
  String get toolsCircuitFrequency => '频率（MHz）';

  @override
  String get toolsCircuitInductance => '电感（µH）';

  @override
  String get toolsCircuitCapacitance => '电容（pF）';

  @override
  String get toolsCircuitInductanceResult => '电感';

  @override
  String get toolsCircuitCapacitanceResult => '电容';

  @override
  String get toolsCircuitResonanceHelp => '任填两项，自动算出第三项。';

  @override
  String get toolsCircuitInvalid => '数值须 > 0';

  @override
  String get toolsCircuitResonantFrequency => '谐振频率';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return '$frequency 下的感抗';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return '$frequency 下的容抗';
  }

  @override
  String get toolsCircuitAttenuatorSection => '衰减器';

  @override
  String get toolsCircuitAttenuation => '衰减量（dB）';

  @override
  String get toolsCircuitImpedance => '阻抗（Ω）';

  @override
  String get toolsCircuitPiSeries => 'π 型：串联电阻';

  @override
  String get toolsCircuitPiShunt => 'π 型：两端对地电阻';

  @override
  String get toolsCircuitTeeSeries => 'T 型：两端串联电阻';

  @override
  String get toolsCircuitTeeShunt => 'T 型：对地电阻';

  @override
  String get toolsCircuitPadSection => '最小损耗匹配网络';

  @override
  String get toolsCircuitPadHigh => '较高阻抗（Ω）';

  @override
  String get toolsCircuitPadLow => '较低阻抗（Ω）';

  @override
  String get toolsCircuitPadInvalid => '两个阻抗须 > 0 且不相等';

  @override
  String get toolsCircuitPadSeries => '串联电阻（高阻抗侧）';

  @override
  String get toolsCircuitPadShunt => '并联电阻（低阻抗侧）';

  @override
  String get toolsCircuitPadLoss => '损耗';

  @override
  String get toolsCircuitNote => '电阻值为精确计算值，请选最接近的标称值并用表测量。该网络是纯电阻匹配两种阻抗时损耗最小的方案，75 Ω 到 50 Ω 为 5.7 dB。';

  @override
  String get toolsMatchTitle => 'L 型匹配网络';

  @override
  String get toolsMatchHint => '把天线匹配到馈线所需的电感与电容值';

  @override
  String get toolsMatchFrequency => '频率（MHz）';

  @override
  String get toolsMatchResistance => '天线电阻 R（Ω）';

  @override
  String get toolsMatchReactance => '天线电抗 X（Ω）';

  @override
  String get toolsMatchReference => '馈线阻抗 Z₀（Ω）';

  @override
  String get toolsMatchInvalid => '频率、电阻与馈线阻抗须 > 0，电抗须为数字';

  @override
  String get toolsMatchSwrBefore => '匹配前驻波比';

  @override
  String get toolsMatchAlreadyMatched => '已匹配，无需网络。';

  @override
  String toolsMatchSolution(int index, String kind) {
    return '方案 $index · $kind';
  }

  @override
  String get toolsMatchLowPass => '低通';

  @override
  String get toolsMatchHighPass => '高通';

  @override
  String get toolsMatchSeriesAtAntenna => '与天线串联';

  @override
  String get toolsMatchSeriesAtRadio => '与电台串联';

  @override
  String get toolsMatchShuntAcrossAntenna => '并联在天线端';

  @override
  String get toolsMatchShuntAcrossRadio => '并联在电台端';

  @override
  String get toolsMatchQ => '有载 Q 值';

  @override
  String get toolsMatchNoElement => '此处无需元件';

  @override
  String get toolsMatchNote => '假定元件无损耗。“串联”接在两侧之间，“并联”接在线与地之间。低通形式还能抑制谐波，高通形式元件往往更小。';

  @override
  String get learnReceiveTitle => '听抄';

  @override
  String get learnListen => '正在播放';

  @override
  String get learnReady => '就绪';

  @override
  String get learnReplay => '重放';

  @override
  String get learnAnswerHint => '输入你听到的内容';

  @override
  String get learnSubmit => '核对';

  @override
  String get learnNext => '下一个';

  @override
  String get learnFinish => '结束';

  @override
  String get learnDone => '完成';

  @override
  String get learnBackspace => '删除';

  @override
  String get learnSpace => '空格';

  @override
  String get learnSent => '发出';

  @override
  String get learnYourCopy => '你的抄收';

  @override
  String get learnRoundPerfect => '全部抄对！';

  @override
  String get learnSessionSummary => '练习小结';

  @override
  String get learnLessonPassed => '本课通过';

  @override
  String get learnLessonNotPassed => '继续加油：正确率达 90% 即可解锁下一个字符';

  @override
  String get learnWeakChars => '需要加强';

  @override
  String get learnConfusions => '易混淆';

  @override
  String get learnNoFeedbackWarning => '声音、闪光和振动都已关闭 - 将改用屏幕闪烁提示。';

  @override
  String get learnStraightKeyLabel => '电键';

  @override
  String get learnDitLabel => '点';

  @override
  String get learnDahLabel => '划';

  @override
  String get learnSettingsTitle => '训练设置';

  @override
  String get learnCharacterSpeed => '字符速度';

  @override
  String get learnFarnsworth => 'Farnsworth 间距';

  @override
  String get learnFarnsworthHelp => '字符保持高速；字符之间的间隔拉长到这个速度。';

  @override
  String get learnEffectiveSpeed => '有效速度';

  @override
  String get learnTone => '音调';

  @override
  String get learnPlaySample => '播放示例';

  @override
  String get learnSessionLength => '练习长度';

  @override
  String get learnFeedback => '反馈';

  @override
  String get learnSound => '声音';

  @override
  String get learnFlash => '屏幕闪光';

  @override
  String get learnHaptic => '振动';

  @override
  String get referenceReferenceTitle => '莫尔斯电码手册';

  @override
  String get referenceTranslatorTitle => '翻译器';

  @override
  String get referencePlay => '播放';

  @override
  String get referenceStop => '停止';

  @override
  String get referenceClear => '清空';

  @override
  String get referenceClose => '关闭';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => '搜索字符、规程符号、Q 简语…';

  @override
  String get referenceClearSearch => '清除搜索';

  @override
  String get referenceNoResults => '没有匹配的结果。';

  @override
  String get referenceCategories => '全部分类';

  @override
  String get referenceSectionAlphabet => '字母与数字';

  @override
  String get referenceSectionPunctuation => '标点';

  @override
  String get referenceSectionProsigns => '规程符号（Prosign）';

  @override
  String get referenceSectionQCodes => 'Q 简语';

  @override
  String get referenceSectionAbbreviations => 'CW 缩写';

  @override
  String get referenceSectionKoch => 'Koch 顺序';

  @override
  String get referenceAlphabetHint => '选择卡片即可试听字符并查看可用的记忆口诀。';

  @override
  String get referenceKochHint => 'Koch 法引入字符的顺序（LCWO 序列）。从 K 和 M 开始；抄收正确率达 90% 时再加一个字符。';

  @override
  String get referenceMnemonicTitle => '记忆口诀';

  @override
  String get referenceMeaningLabel => '含义';

  @override
  String get referencePlaybackSettings => '播放设置';

  @override
  String get referenceCharacterSpeed => '字符速度';

  @override
  String get referenceFarnsworth => 'Farnsworth 间距';

  @override
  String get referenceFarnsworthHelp => '字符保持全速；间隔拉长到有效速度。';

  @override
  String get referenceEffectiveSpeed => '有效速度';

  @override
  String get referenceTone => '音调';

  @override
  String get referenceModeTextToMorse => '文本 → 莫尔斯';

  @override
  String get referenceModeMorseToText => '莫尔斯 → 文本';

  @override
  String get referenceModeKey => '拍发';

  @override
  String get referenceTextInputLabel => '文本';

  @override
  String get referenceTextInputHint => '输入要编码的文本…';

  @override
  String get referencePatternOutputLabel => '莫尔斯';

  @override
  String get referenceCopyPattern => '复制电码';

  @override
  String get referencePatternCopied => '电码已复制';

  @override
  String get referencePatternInputLabel => '莫尔斯';

  @override
  String get referencePatternInputHint => '输入 . 和 -，字母间用空格，单词间用 /';

  @override
  String get referenceTextOutputLabel => '文本';

  @override
  String get referenceCopyText => '复制文本';

  @override
  String get referenceTextCopied => '文本已复制';

  @override
  String get referenceUnknownPatternHelp => '没有对应字符的电码显示为 <电码>。';

  @override
  String get referenceKeypadDit => '点';

  @override
  String get referenceKeypadDah => '划';

  @override
  String get referenceKeypadCharGap => '字母间隔';

  @override
  String get referenceKeypadWordGap => '单词间隔';

  @override
  String get referenceKeypadBackspace => '退格';

  @override
  String get referenceKeyHint => '按住电键发送。使用键盘时按住空格。';

  @override
  String get referenceKeyLabel => '电键';

  @override
  String get referenceKeyDecodedLabel => '译码';

  @override
  String get referenceKeyPendingLabel => '键控中';

  @override
  String get listenTitle => '收听';

  @override
  String get listenStart => '开始';

  @override
  String get listenStop => '停止';

  @override
  String get listenStarting => '正在启动麦克风…';

  @override
  String get listenClear => '清空文本';

  @override
  String get listenCopy => '复制文本';

  @override
  String get listenCopied => '已复制解码文本';

  @override
  String get listenSettings => '收听设置';

  @override
  String get listenDecoded => '实时解码';

  @override
  String get listenEmptyHint => '把麦克风对准莫尔斯电码音，解码文本会显示在这里。';

  @override
  String get listenIdleHint => '点击「开始」以收听莫尔斯电码音。';

  @override
  String get listenNotListening => '未在收听';

  @override
  String get listenPending => '接收中';

  @override
  String get listenSpeed => '速度';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => '信号';

  @override
  String get listenToneOn => '有音';

  @override
  String get listenTone => '音调频率';

  @override
  String get listenToneLocked => '已锁定音调';

  @override
  String get listenToneSearching => '搜索中';

  @override
  String get listenToneManual => '手动';

  @override
  String get listenAutoTune => '自动调谐';

  @override
  String get listenAutoTuneHelp => '跟踪 400–1000 Hz 之间最强的音调；拖动滑块可改为手动调谐。';

  @override
  String get listenRetune => '自动';

  @override
  String get listenBlockSize => '分析块长';

  @override
  String get listenBlockSizeHelp => '块越小，点划边沿定位越精确，但更容易受噪声影响。256 采样（5.3 ms）适合 5–40 WPM。';

  @override
  String get listenMinElement => '最短元素';

  @override
  String get listenMinElementHelp => '短于此时长的音与间隔将被视为杂音或断续而忽略。';

  @override
  String get listenPermissionDenied => '麦克风权限被拒绝。请在系统设置中允许后重试。';

  @override
  String get listenPermissionRetry => '重试';

  @override
  String get listenStartFailed => '无法启动麦克风。';

  @override
  String get listenNoInput => '未找到麦克风。请连接后重试。';

  @override
  String get listenStreamFailed => '麦克风意外中断，请重试。';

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
    return '$samples 采样（$ms ms）';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => '应用进入后台，已停止收听。';

  @override
  String get notificationOpen => '打开';

  @override
  String get notificationChannelMessages => '消息';

  @override
  String get notificationChannelMessagesDescription => '来自好友和群组的新莫尔斯电码消息';

  @override
  String get notificationChannelFriendRequests => '好友请求';

  @override
  String get notificationChannelFriendRequestsDescription => '有人想添加你为好友';

  @override
  String get notificationChannelGroupInvites => '群组邀请';

  @override
  String get notificationChannelGroupInvitesDescription => '好友邀请你加入群组';

  @override
  String get notificationNewMessage => '新消息';

  @override
  String get notificationFriendRequestTitle => '新的好友请求';

  @override
  String get accountNewPasswordRequired => '请输入新密码';

  @override
  String get accountToxIdQrSemantics => 'Tox ID 二维码';

  @override
  String get accountBackupSaveDialogTitle => '保存 DitMesh 备份';

  @override
  String get accountBackupShareSubject => 'DitMesh 身份备份';

  @override
  String get accountBackupChooseDialogTitle => '选择 DitMesh 备份';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条新消息',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return '来自 $name 的好友请求';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name：$message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return '邀请加入 $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name 邀请你加入';
  }

  @override
  String desktopTrayShow(String app) {
    return '显示 $app';
  }

  @override
  String desktopTrayHide(String app) {
    return '隐藏 $app';
  }

  @override
  String get desktopTraySoundOn => '声音已开';

  @override
  String get desktopTraySoundOff => '声音已关';

  @override
  String desktopTrayQuit(String app) {
    return '退出 $app';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条未读',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => '开';

  @override
  String get listenStateOff => '关';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩余 $count 字节',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位成员',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return '好友（$count）';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return '好友请求（$count）';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return '群组邀请（$count）';
  }

  @override
  String chatMembersTitleCount(int count) {
    return '成员 · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return '邀请人：$name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name（你）';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label：$value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return '中文电码：$codes';
  }

  @override
  String get referenceTelegraphMainland => '大陆（1983）';

  @override
  String get referenceTelegraphTaiwan => '台湾 / 香港';

  @override
  String get referenceTelegraphNone => '本电码本无此字';

  @override
  String get appearanceTitle => '外观';

  @override
  String get appearanceStyles => '界面风格';

  @override
  String get appearanceChoose => '选择风格，预览后应用';

  @override
  String get appearanceMode => '明暗模式';

  @override
  String get appearancePreview => '效果预览';

  @override
  String get appearanceApply => '应用风格';

  @override
  String get appearanceRestore => '恢复默认';

  @override
  String get appearanceApplied => '外观已保存';

  @override
  String get appearanceSaveFailed => '无法保存外观，请重试。';

  @override
  String get appearanceClassic => '黄铜手册';

  @override
  String get appearanceWhite => '纯白简约';

  @override
  String get appearanceRadio => '夜航电台';

  @override
  String get appearanceCartoon => '清新卡通';

  @override
  String get appearanceLight => '浅色';

  @override
  String get appearanceDark => '深色';

  @override
  String get appearanceSubtitle => '五种风格，支持浅色与深色';

  @override
  String get chatHistoryConversationHideFailed => '本机历史已清空，但无法隐藏该会话。';

  @override
  String get chatHistorySendPending => '请等待当前操作完成，或取消待发送的消息，然后重试。';

  @override
  String get chatClearHistoryBody => '删除当前会话在本机保存的历史记录？其他设备上的副本不受影响。此操作无法撤销。';

  @override
  String get chatLoadEarlier => '加载更早消息';

  @override
  String get chatHistoryLoadFailed => '更早消息加载失败，点击重试。';

  @override
  String get chatRetryHistory => '重试';

  @override
  String chatNewMessages(int count) {
    return '$count 条新消息';
  }

  @override
  String get chatSelfMe => '我';

  @override
  String get chatSelfLocalOnly => '仅保存在本机';

  @override
  String get chatSelfContactSubtitle => '草稿、练习与备忘 · 不会发送';

  @override
  String get learnLeaveDrillTitle => '退出本次练习？';

  @override
  String get learnLeaveDrillBody => '本次练习已完成的轮次不会被保存。';

  @override
  String get learnLeaveDrillConfirm => '退出';

  @override
  String get chatScanQrPermissionDenied => 'DitMesh 需要相机权限才能扫描二维码，请在系统设置中允许。';

  @override
  String get chatScanQrCameraUnavailable => '此设备的相机不可用。';

  @override
  String get learnReplayAssistedNote => '已重播：本次练习计入练习量，但不会解锁课程或更新复习。';

  @override
  String get messageStatusCancelled => '已取消——未发送';

  @override
  String get chatMessageLearnActions => '消息操作';

  @override
  String get chatPracticeMessage => '练习抄收这条消息';

  @override
  String get chatListenOnly => '纯听训练';

  @override
  String get chatListenOnlyHidden => '纯听模式：点播放收听';

  @override
  String get chatPracticeTitle => '抄收练习';

  @override
  String chatPracticeUnsupported(String chars) {
    return '这条消息包含无法用莫尔斯码拍发的字符：$chars。练习时会略过它们。';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return '可练习 $count 个字符。';
  }

  @override
  String get chatPracticeNothingTrainable => '这条消息中没有可用莫尔斯码练习的内容。';

  @override
  String get chatPracticeConfirm => '练习其余部分';

  @override
  String get chatPracticeHint => '提示';

  @override
  String chatPracticeHintShown(String symbols) {
    return '提示：$symbols …';
  }

  @override
  String get chatPracticeAssisted => '已使用辅助：计入练习量，但不用于复习或速度建议。';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '$wrong 个错误 · $missed 个遗漏 · $extra 个多余';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return '练习出错字符：$symbols';
  }

  @override
  String get chatSearchMessages => '搜索消息';

  @override
  String get chatSearchHint => '在此会话中搜索';

  @override
  String get chatSearchAnyone => '全部发言人';

  @override
  String get chatSearchMe => '我';

  @override
  String get chatSearchThem => '对方';

  @override
  String get chatSearchAnyDate => '任何日期';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => '已收藏';

  @override
  String get chatSearchNoResults => '没有匹配的消息。';

  @override
  String get chatSearchMore => '加载更多';

  @override
  String get chatAddBookmark => '收藏';

  @override
  String get chatRemoveBookmark => '取消收藏';

  @override
  String get chatBookmarked => '已收藏';

  @override
  String get chatBookmarkFailed => '无法保存收藏。';

  @override
  String get chatRetrySend => '重新发送';

  @override
  String get chatCancelSend => '取消发送';

  @override
  String get chatRetryQueued => '已重新排队，联系人上线后发送。';

  @override
  String get chatSendCancelled => '已取消，消息未发送。';

  @override
  String get chatRetryNotNeeded => '这条消息已不再是失败状态，无需重试。';

  @override
  String get chatCancelTooLate => '无法取消：消息已交给网络，可能会送达。';

  @override
  String get chatSendControlUnavailable => '此消息不支持该操作。';

  @override
  String get chatSendControlFailed => '操作未完成，消息保持原状态，请重试。';

  @override
  String get workbenchTitle => '录音工作台';

  @override
  String get workbenchOpen => '录音';

  @override
  String get workbenchImport => '导入录音';

  @override
  String get workbenchEmpty => '导入 WAV 录音，即可循环播放、解码并自己抄收。无需麦克风。';

  @override
  String get workbenchFormats => 'WAV，16 位 PCM，单声道或立体声，8/16/44.1/48 kHz；最大 50 MB、20 分钟。';

  @override
  String get workbenchBackupNote => '录音保存在本设备上，除非导出备份时选择包含，否则不会进入身份备份。已保存选段的标题、备注和位置始终会备份。';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => '单声道';

  @override
  String get workbenchStereo => '立体声';

  @override
  String get workbenchTruncated => '文件提前结束，只使用已有的音频。';

  @override
  String get workbenchErrorNotWav => '这不是 WAV 文件。';

  @override
  String get workbenchErrorFormat => '目前只支持 16 位 PCM WAV（不支持 MP3、AAC 或浮点 WAV）。';

  @override
  String get workbenchErrorChannels => '只支持单声道或立体声录音。';

  @override
  String get workbenchErrorRate => '不支持该采样率。请使用 8、16、44.1 或 48 kHz。';

  @override
  String get workbenchErrorDamaged => '文件已损坏或不完整。';

  @override
  String get workbenchErrorTooLarge => '文件超过 50 MB。';

  @override
  String get workbenchErrorTooLong => '录音超过 20 分钟。';

  @override
  String get workbenchErrorIo => '无法读取该文件。';

  @override
  String get workbenchErrorMissing => '录音文件不见了。';

  @override
  String get workbenchStart => '开始（秒）';

  @override
  String get workbenchEnd => '结束（秒）';

  @override
  String get workbenchSelectAll => '全选';

  @override
  String get workbenchPlay => '播放所选片段';

  @override
  String get workbenchStop => '停止';

  @override
  String get workbenchLoop => '循环';

  @override
  String get workbenchPlayLimit => '较长的片段只播放前 5 分钟。';

  @override
  String get workbenchAutoTune => '自动寻找音调';

  @override
  String workbenchManualTone(int hz) {
    return '音调：$hz Hz';
  }

  @override
  String get workbenchDecode => '解码所选片段';

  @override
  String get workbenchCancel => '取消';

  @override
  String workbenchDecoding(int percent) {
    return '正在解码……$percent%';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return '音调 $hz Hz · 约 $wpm WPM';
  }

  @override
  String get workbenchToneNotLocked => '没有找到稳定的音调，请尝试手动调谐。';

  @override
  String get workbenchNoText => '该片段没有解出内容。';

  @override
  String workbenchUnknown(String patterns) {
    return '无法识别的码型：$patterns';
  }

  @override
  String get workbenchEdgeCut => '片段边缘的字符被截断，可能不准确。';

  @override
  String get workbenchToneNote => '锁定音调不代表结果可信，请用耳朵核对文本。';

  @override
  String get workbenchModeDecoder => '解码器';

  @override
  String get workbenchModeCopy => '我自己抄收';

  @override
  String get workbenchDecoderHidden => '抄收时解码文本会隐藏。';

  @override
  String get workbenchShowDecoder => '显示解码文本';

  @override
  String get workbenchReference => '参考答案（可选）';

  @override
  String get workbenchReferenceHelp => '粘贴实际发送的文本；否则会与解码结果比较。';

  @override
  String get workbenchAgainstDecoder => '已与解码结果比较，而解码结果本身也可能有误。';

  @override
  String get workbenchSave => '保存片段';

  @override
  String get workbenchSaveTitle => '标题';

  @override
  String get workbenchSaveNote => '备注';

  @override
  String get workbenchSaved => '片段已保存';

  @override
  String get workbenchSaveFailed => '无法保存片段。';

  @override
  String get workbenchLibrary => '已保存的片段';

  @override
  String get workbenchLibraryEmpty => '还没有保存的片段。';

  @override
  String get workbenchMissing => '录音文件不见了——请重新选择文件或删除此项。';

  @override
  String get workbenchRelink => '重新选择文件';

  @override
  String get workbenchDelete => '删除';

  @override
  String get guestTryLearning => '先试试学习';

  @override
  String get guestBanner => '访客学习：进度保存在本设备。聊天需要身份。';

  @override
  String get guestGetIdentity => '设置身份';

  @override
  String get guestIdentityTitle => '需要身份';

  @override
  String get guestIdentityBody => '通过 Tox 聊天需要你自己的身份。可以新建、从备份恢复，或解锁本设备上的身份。新建身份时，访客学习进度会自动转移过去。';

  @override
  String get guestClearData => '清除访客学习数据';

  @override
  String get guestClearDataBody => '删除你在本设备以访客身份产生的进度、计划和素材。不影响任何身份。';

  @override
  String get guestClearConfirm => '清除';

  @override
  String get guestCleared => '已清除访客学习数据。';

  @override
  String get guestClearFailed => '无法清除访客数据。';

  @override
  String get guestMigrationFailed => '身份已就绪，但访客学习进度尚未转移，数据仍安全保存在本设备。';

  @override
  String get guestChoiceBody => '你还有访客学习进度。当前使用的是恢复身份的进度，没有合并任何内容。';

  @override
  String get guestChoiceKeep => '保留恢复的进度';

  @override
  String get guestChoiceUseGuest => '改用访客进度';

  @override
  String get chatJumpToLatest => '最新消息';

  @override
  String get chatMessageGone => '该消息已不在此会话中。';

  @override
  String get chatListenOnlyPreview => '新消息——请收听抄收';

  @override
  String get accountBackupMediaTitle => '包含已保存的录音吗？';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '已保存 $count 段录音（$size MB）。标题、备注和位置始终在备份中；音频仅在你选择包含时才会加入。';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return '已保存的录音（$size MB）太大，无法放入备份；只会包含标题、备注和位置。';
  }

  @override
  String get accountBackupMediaInclude => '包含录音';

  @override
  String get accountBackupMediaSkip => '不含录音';

  @override
  String get diagTitle => '连接诊断';

  @override
  String get diagScopeIdentity => '当前身份的所有会话';

  @override
  String get diagScopeConversation => '仅当前会话';

  @override
  String get diagOpenSubtitle => '消息为何在等待，以及如何重新连接';

  @override
  String get diagBannerDetails => '详情';

  @override
  String get diagSummaryNoIdentity => '尚未打开身份，没有可检查的连接。';

  @override
  String get diagSummaryOnlinePeerOnline => '你已连接到 Tox 网络，且该联系人在线。消息会直接送达对方。';

  @override
  String get diagSummaryOnlinePeerOffline => '你已连接，但该联系人离线。消息会留在本机的待发队列中，对方上线后自动发送。';

  @override
  String get diagSummaryOnline => '你已连接到 Tox 网络。';

  @override
  String get diagSummaryConnecting => '正在连接 Tox 网络。应用启动或网络切换后可能需要一分钟左右。';

  @override
  String get diagSummaryOffline => '你未连接到 Tox 网络。连接恢复前无法收发任何消息。';

  @override
  String get diagLocalLabel => '本机连接';

  @override
  String diagSinceChanged(String time) {
    return '自 $time 起';
  }

  @override
  String diagSinceFirst(String time) {
    return '自 $time 起观察到';
  }

  @override
  String diagSinceResumed(String time) {
    return '自 $time 回到应用后观察到';
  }

  @override
  String get diagLastOnlineLabel => '最近一次观察到的连接';

  @override
  String get diagLastOnlineNow => '当前已连接';

  @override
  String get diagLastOnlineNone => '尚未观察到连接。';

  @override
  String get diagLastOnlineHint => '这是本机最后一次观察到自身连接的时间，并非消息送达对方的时间。';

  @override
  String get diagPeerLabel => '联系人';

  @override
  String get diagUnknown => '未知';

  @override
  String get diagPeerUnknownHint => '只有在你已连接时才能看到联系人是否在线。';

  @override
  String get diagPeerGroupHint => '群成员是否在线请查看成员列表。';

  @override
  String get diagPendingLabel => '待发送';

  @override
  String get diagPendingNone => '没有待发消息';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条消息',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return '最早一条排队于 $time';
  }

  @override
  String get diagPendingUnknown => '聊天连接后才能得知';

  @override
  String get diagPendingHint => '排队的消息保存在本机，对方可达时会自动发送。诊断页面不会丢弃或重发它们。';

  @override
  String get diagReconnect => '重新连接本机';

  @override
  String get diagReconnecting => '正在重新连接…';

  @override
  String diagReconnectFailed(String reason) {
    return '重新连接失败：$reason';
  }

  @override
  String get diagReconnectNote => '重新连接会重新发起连接尝试。上线仍可能需要一段时间，届时本页会自动更新。';

  @override
  String get diagAboutTitle => 'DitMesh 如何连接';

  @override
  String get diagAboutBody => '设备通过 Tox 点对点传输消息，无中心消息服务器。公共引导节点帮助设备加入 Tox 网络。消息送达需要双方在线。手机可能暂停后台应用，回到 DitMesh 时会重新连接。';

  @override
  String get diagDetailsTitle => '技术详情';

  @override
  String get diagDetailIdentity => '身份';

  @override
  String get diagDetailStatus => '状态';

  @override
  String get diagDetailObserved => '观察时间';

  @override
  String get diagDetailQueued => '队列条目';

  @override
  String get diagDetailError => '最近错误代码';

  @override
  String get backupXTitle => '加密备份';

  @override
  String get backupXIntro => '选择要带到其他设备的内容。整个文件都会用你在此设置的口令加密。';

  @override
  String get backupXCategoryIdentity => '身份与 Tox 配置文件';

  @override
  String get backupXCategoryTraining => '训练进度与素材';

  @override
  String get backupXCategoryChat => '聊天记录（含给自己的笔记）';

  @override
  String get backupXCategoryMeta => '草稿、置顶与书签';

  @override
  String get backupXCategoryPrefs => '应用偏好设置';

  @override
  String get backupXPrefsHint => '播放、通知、外观与语言。不含窗口位置和按键绑定。';

  @override
  String get backupXCategoryMedia => '已保存的录音';

  @override
  String get backupXMediaHint => '默认不包含：录音可能很大。不包含时只带走标题和备注。';

  @override
  String get backupXCategoryPending => '未发送的消息';

  @override
  String get backupXPendingHint => '恢复后仅供查看，绝不会自动发送。';

  @override
  String get backupXRequired => '必选';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项',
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
    return '太大，无法包含（$size）';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return '聊天记录备份不包含仍在队列中且送达状态未确认的消息（$count 条）。';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个等待离线好友的群邀请不会被带走。',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => '请同时保管好原身份密码。恢复此身份时，需要输入原身份密码和备份口令。';

  @override
  String backupXTotal(String size) {
    return '总计约 $size';
  }

  @override
  String get backupXPassphrase => '备份口令';

  @override
  String get backupXPassphraseConfirm => '再次输入口令';

  @override
  String get backupXPassphraseHint => '至少 8 个字符。它与身份密码相互独立，且无法找回。';

  @override
  String get backupXPassphraseTooShort => '请至少使用 8 个字符';

  @override
  String get backupXPassphraseMismatch => '两次输入的口令不一致';

  @override
  String get backupXExport => '创建加密备份';

  @override
  String get backupXExporting => '正在创建备份…';

  @override
  String get backupXMigrationNote => '换设备时，请先在旧设备上关闭正在使用此身份的 DitMesh，再在新设备上点击「确认恢复」或「替换并恢复」。恢复成功后，新设备会尝试连接。';

  @override
  String get backupXBusy => '备份过程中数据持续变化，请重试。';

  @override
  String get backupXTooLarge => '备份太大。请去掉录音后重试。';

  @override
  String get restoreXWrongPassphrase => '口令错误，或文件已被修改、不完整。';

  @override
  String get restoreXUnsupported => '此备份由更新版本的 DitMesh 创建。';

  @override
  String get restoreXCheck => '打开备份';

  @override
  String get restoreXPreviewTitle => '备份内容';

  @override
  String restoreXCreated(String date) {
    return '创建于 $date';
  }

  @override
  String get restoreXIncluded => '包含';

  @override
  String get restoreXExcluded => '不在此备份中';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条未发送的消息将恢复供你查看，不会自动发送。',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '制作此备份时有 $count 条消息待发，但这些记录不在本备份中。',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => '身份密码';

  @override
  String get restoreXIdentityPasswordNote => '此备份中的身份另设有密码，请一并输入。';

  @override
  String get restoreXConfirmTitle => '替换本机上的身份？';

  @override
  String get restoreXConfirmBody => '备份将替换本机身份及数据。点击「替换并恢复」前，请先关闭旧设备上正在使用此身份的 DitMesh。恢复成功后，本机会尝试连接。';

  @override
  String get restoreXConfirm => '替换并恢复';

  @override
  String get restoreXReportTitle => '恢复完成';

  @override
  String get restoreXReportRestored => '已恢复';

  @override
  String get restoreXReportNotIncluded => '未恢复';

  @override
  String get restoreXReportPrefsFailed => '偏好设置未能应用，已保留原有设置。';

  @override
  String restoreXReportPendingReview(int count) {
    return '已从备份带回 $count 条未发送消息。请打开下方复核入口查看。';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '制作此备份时有 $count 条消息待发，但备份未包含这些记录。重新拍发前，请先在旧设备上确认是否已经发出。',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个排队中的群邀请未重新发送。',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => '如果旧设备上的 DitMesh 仍在使用此身份，请立即关闭旧设备上的 DitMesh。';

  @override
  String get restoreXReportDone => '完成';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '来自旧设备的 $count 条未发送消息',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => '未发送的消息';

  @override
  String get pendingReviewBody => '制作备份时，这些消息仍在旧设备上排队。本机只恢复供核对的副本，不会自动发送。重新拍发前，请确认旧设备是否已经发出。';

  @override
  String pendingReviewQueuedAt(String time) {
    return '于 $time 在旧设备上排队';
  }

  @override
  String get pendingReviewDismiss => '忽略';

  @override
  String get pendingReviewDismissAll => '全部忽略';

  @override
  String get pendingReviewEmpty => '没有需要查看的内容了。';

  @override
  String get backupXWizardInside => '整份备份用你设置的口令加密。身份始终包含，训练和其他数据按所选类别导出。请把文件和口令保存在本机以外的安全位置。';

  @override
  String get backupXMeSubtitle => '加密备份身份，可按需加入聊天记录与训练进度。';

  @override
  String get keysTitle => '按键与外接电键';

  @override
  String get keysMeSubtitle => '按键绑定、双桨与 USB 电键适配器';

  @override
  String get keysIntro => '可绑定发送系统键盘按键的设备，包括以键盘方式工作的 USB 或蓝牙适配器。DitMesh 只接收按键事件，方案保存的是一组键位。';

  @override
  String get keysStandardProfile => '标准';

  @override
  String get keysUnnamed => '未命名方案';

  @override
  String get keysEdit => '编辑';

  @override
  String get keysNewProfile => '新建方案';

  @override
  String get keysLimitations => '不直接连接专用蓝牙电键协议、MIDI 或串口，也不支持设置适配器固件和控制电台。文档列出了已测试的适配器。';

  @override
  String get keysEditTitle => '按键方案';

  @override
  String get keysName => '方案名称';

  @override
  String get keysActionStraight => '手键';

  @override
  String get keysActionDit => '点桨';

  @override
  String get keysActionDah => '划桨';

  @override
  String get keysPressKey => '请按一个键…';

  @override
  String get keysNone => '未设置';

  @override
  String get keysSet => '设置';

  @override
  String keysReserved(String key) {
    return '$key 已被系统或应用占用，请换一个键。';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key 已用于“$action”。';
  }

  @override
  String keysConflictSave(String keys) {
    return '每个键只能有一种用途：$keys 被重复绑定。';
  }

  @override
  String get keysMissing => '请设置此电键模式需要的键（自动键需同时设置两只桨）。';

  @override
  String get keysSwapPaddles => '交换双桨（左手）';

  @override
  String get keysKeyerMode => '电键模式';

  @override
  String get keysIambicA => '自动键 A';

  @override
  String get keysIambicB => '自动键 B';

  @override
  String get keysAdapterKeyer => '适配器自行生成点划';

  @override
  String get keysAdapterKeyerHint => '适用于自带电键逻辑的适配器：直接使用它计时好的按下和松开，应用不会再生成一遍自动键序列。';

  @override
  String get keysAppSidetone => '拍发时的应用侧音';

  @override
  String get keysAppSidetoneHint => '适配器自带侧音时请关闭。不影响解码。';

  @override
  String get keysTestTitle => '测试';

  @override
  String get keysTestNote => '仅用于测试：不会发送，也不计入训练。';

  @override
  String get keysTestRelease => '释放按键';

  @override
  String get keysAdapterActive => '正在使用适配器自带的电键逻辑：桨对应的键按手键处理。';

  @override
  String keysHintCustom(String keys) {
    return '按键：$keys';
  }

  @override
  String get telegraphCodebook => '码本';

  @override
  String get telegraphCodebookMainland => '大陆';

  @override
  String get telegraphCodebookTaiwan => '台湾';

  @override
  String get telegraphInterpretAction => '按中文电码解读';

  @override
  String get telegraphInterpretTitle => '电码解读';

  @override
  String get telegraphInterpretNote => '仅在此显示：不会修改原消息，也不会发送任何内容。';

  @override
  String get telegraphUnresolved => '无法解读：没有字对应此码';

  @override
  String get telegraphMalformed => '不是四位数字组';

  @override
  String get telegraphNotCode => '文字，保持原样';

  @override
  String get telegraphAmbiguous => '多个字共用此码';

  @override
  String get groupPracticeTitle => '群组带练';

  @override
  String get groupPracticeIntro => '带练者照常在群聊中拍发练习内容。每位成员在此选择练习消息，按自己的速度抄收。答案和成绩只保存在本机，不会发送到群里。';

  @override
  String get groupPracticeNew => '新建练习';

  @override
  String get groupPracticeTitleField => '标题';

  @override
  String get groupPracticeCreate => '创建';

  @override
  String get groupPracticeInstructor => '带练者';

  @override
  String get groupPracticeParticipant => '参与者';

  @override
  String get groupPracticeInstructorHint => '在群聊中拍发每道练习，在此添加为一轮并勾选完成；轮次请在群聊里通知。';

  @override
  String get groupPracticeParticipantHint => '把带练者的练习消息添加为轮次，并在此逐一抄收。';

  @override
  String get groupPracticeLocalNote => '仅限本机：轮次、角色和成绩不会与其他成员同步，错过的消息也不一定能送达所有人。';

  @override
  String get groupPracticeAddRound => '添加练习';

  @override
  String get groupPracticeNoMessages => '最近记录中没有可添加的消息。';

  @override
  String get groupPracticeNotConnected => '聊天连接后才能读取群记录。';

  @override
  String get groupPracticeRoundOpen => '待完成';

  @override
  String get groupPracticeRoundDone => '已完成';

  @override
  String get groupPracticeRoundUnavailable => '不可用';

  @override
  String get groupPracticeSourceGone => '该练习消息已不在记录中。';

  @override
  String get groupPracticeSourceLoading => '正在查找消息…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '抄收：$accuracy%（$count 次）',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => '抄收';

  @override
  String get groupPracticeRemoveRound => '移除本轮';

  @override
  String get groupPracticeSummary => '小结';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '已完成 $done/$total 轮';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 轮不可用',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return '抄收正确率：$accuracy%';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次使用了提示',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return '如需分享，请自行在群聊中拍发成绩，例如 $done/$total $accuracy%。不会自动发送。';
  }

  @override
  String get groupPracticeComplete => '结束练习';

  @override
  String get groupPracticeDeleteTitle => '删除这次练习？';

  @override
  String get groupPracticeDeleteBody => '本机上的轮次和成绩将被删除；训练记录和群消息保留。';

  @override
  String get moderationBlock => '屏蔽';

  @override
  String moderationBlockTitle(String name) {
    return '屏蔽 $name？';
  }

  @override
  String get moderationBlockFriendBody => '对方将被移出好友，与其的会话也会被删除。此后其消息、好友请求和群组邀请都不会再出现在此设备上。对方不会收到通知。';

  @override
  String get moderationBlockMemberBody => '此后其在本群组的消息都不会再出现在此设备上。对方不会收到通知。Tox 为每位群成员在每个群组中使用不同的密钥，因此仅对本群组生效。';

  @override
  String get moderationBlocked => '已屏蔽';

  @override
  String get moderationUnblock => '解除屏蔽';

  @override
  String get moderationUnblocked => '已解除屏蔽';

  @override
  String get moderationBlockedTitle => '已屏蔽的人';

  @override
  String get moderationBlockedSubtitle => '隐藏其消息、请求和邀请';

  @override
  String get moderationBlockedEmpty => '你还没有屏蔽任何人。';

  @override
  String get moderationBlockedNote => '屏蔽在此设备上生效：Tox 没有中心服务器，被屏蔽的人仍可能尝试联系你，但他们的任何内容都不会在这里显示。';

  @override
  String get termsGateTitle => '社区准则';

  @override
  String get termsGateIntro => 'DitMesh 通过 Tox 直接传送消息，无中心消息服务器。开始之前，请同意以下规则：';

  @override
  String get termsGateRuleZero => '零容忍：禁止骚扰、仇恨、威胁、涉及未成年人的性内容、垃圾信息以及任何违法内容。';

  @override
  String get termsGateRuleContacts => '单聊只接收已接受的好友发来的消息。加入群组后，你会收到该群成员发在群里的消息，其中也可能有你尚未添加的好友。';

  @override
  String get termsGateRuleBlock => '可以在会话、群成员列表、好友请求或群组邀请中屏蔽任何人。';

  @override
  String get termsGateAgree => '同意并继续';

  @override
  String get termsGateReadFull => '阅读完整使用条款';

  @override
  String get termsGateSaveFailed => '无法保存你的选择，请重试。';

  @override
  String get aboutPrivacyPolicy => '隐私政策';

  @override
  String get aboutTermsOfUse => '使用条款';

  @override
  String get aboutSupport => '技术支持';

  @override
  String get aboutLinkFailed => '无法打开链接，已复制链接。';

  @override
  String get errorPeerBlocked => '你已屏蔽此人。请先在“我 → 已屏蔽的人”中解除屏蔽。';

  @override
  String get offlineClearData => '清除学习数据';

  @override
  String get offlineClearDataBody => '删除此设备上的学习进度、计划和材料。';

  @override
  String get offlineCleared => '学习数据已清除。';

  @override
  String get offlineClearFailed => '无法清除学习数据。';

  @override
  String get learnStorageUnavailable => '无法在此设备上打开你的训练数据，请重试。';

  @override
  String get backendStartupFailedTitle => '聊天后端不可用';

  @override
  String get backendStartupFailedBody => 'DitMesh 无法启动 Tox 网络后端。请确认原生库已安装，然后重试。';

  @override
  String get bootstrapTitle => '网络与引导节点';

  @override
  String get bootstrapDescription => '公共引导节点帮助本机加入 Tox 网络。你可以在此选择使用的节点。';

  @override
  String get bootstrapModeAuto => '自动';

  @override
  String get bootstrapModeManual => '手动';

  @override
  String get bootstrapModeLan => 'LAN 托管';

  @override
  String get bootstrapAutoDescription => '先使用内置节点，再在后台刷新官方列表。';

  @override
  String get bootstrapManualDescription => '只使用你选择的节点，也可在此填写局域网节点。';

  @override
  String get bootstrapLanDescription => '在此桌面设备上运行本地 UDP/DHT 节点，供其他局域网设备使用。';

  @override
  String get bootstrapCurrentNode => '已配置的引导节点';

  @override
  String get bootstrapNotTested => '尚未测试';

  @override
  String get bootstrapHost => '主机名或 IP 地址';

  @override
  String get bootstrapPort => 'UDP 端口';

  @override
  String get bootstrapPublicKey => 'DHT 公钥';

  @override
  String get bootstrapTestNode => '测试节点';

  @override
  String get bootstrapSaveNode => '使用已测试节点';

  @override
  String get bootstrapChooseNode => '选择公共节点';

  @override
  String get bootstrapReachable => '已收到 DHT 响应';

  @override
  String get bootstrapUnreachable => '未收到 DHT 响应';

  @override
  String get bootstrapInvalid => '主机、端口或公钥无效';

  @override
  String get bootstrapUdpUnavailable => '此设备无法进行 UDP 探测，未测试 TCP 连通性。';

  @override
  String get bootstrapProbeUnavailable => '探测无法启动，这不能说明节点是否可达。';

  @override
  String get bootstrapFallback => '无法加载官方列表，正在显示内置备用节点。';

  @override
  String get bootstrapMaintainer => '维护者';

  @override
  String get bootstrapLocation => '位置';

  @override
  String get bootstrapLastPing => '最近公共检查';

  @override
  String get bootstrapSwitchTitle => '切换引导节点';

  @override
  String get bootstrapSwitchQuestion => '使用此节点？';

  @override
  String get bootstrapNotTestedWarning => '此节点尚未在你的设备上测试。';

  @override
  String get bootstrapFailedWarning => '此节点未响应 UDP 探测，你仍然可以选择它。';

  @override
  String get bootstrapInconclusiveWarning => '探测没有明确结论，未测试 TCP 连通性。';

  @override
  String get bootstrapSwitchConfirm => '使用节点';

  @override
  String get bootstrapRefresh => '刷新列表';

  @override
  String get bootstrapStartLan => '启动 LAN 节点';

  @override
  String get bootstrapStopLan => '停止 LAN 节点';

  @override
  String get bootstrapLanStopped => 'LAN 节点已停止';

  @override
  String get bootstrapLanRunning => 'LAN 节点正在运行';

  @override
  String get bootstrapLanKeyChanges => '节点重启后 DHT 公钥会变化，请分享当前完整公钥。';

  @override
  String get bootstrapLanFirewallHint => '其他设备需要通过本地防火墙访问此 UDP 端口。';

  @override
  String get bootstrapCopyNode => '复制节点信息';

  @override
  String get bootstrapShareNode => '分享节点信息';

  @override
  String get bootstrapOperationFailed => '无法应用此网络设置。';

  @override
  String get bootstrapServiceUnavailable => '此后端无法使用网络设置。';

  @override
  String get bootstrapSource => '官方公共节点列表';

  @override
  String get bootstrapOnline => '在线';

  @override
  String get bootstrapOffline => '离线';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP：$udp · TCP：$tcp';
  }

  @override
  String get errorNotFriend => '对方已不在你的好友列表中。重新添加后才能发送消息。';

  @override
  String get chatAcceptWithPassword => '使用密码接受';

  @override
  String chatGroupPasswordTitle(String name) {
    return '$name 的密码';
  }

  @override
  String get chatGroupPasswordField => '群组密码';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name 拒绝了加入：密码错误或未填写。';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name 拒绝了加入：群组已满。';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name 拒绝了加入。';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name 拒绝了重新连接。历史记录已保留；请使用群组密码重试。';
  }

  @override
  String get firstChatTitle => '第一次电码聊天';

  @override
  String get firstChatStart => '开始体验';

  @override
  String get firstChatDismiss => '收起引导';

  @override
  String get firstChatKeyTitle => '1. 给自己拍发 CQ';

  @override
  String get firstChatKeyBody => '用电键拍发 CQ：短按是点，长按是划。解码后的草稿保持只读。';

  @override
  String get firstChatSelf => '在发给自己中试一试';

  @override
  String get firstChatListenTitle => '2. 试听与纠错';

  @override
  String get firstChatListenBody => '发送前，点小三角图标「试听草稿」，用草稿旁的「删除」纠错。发送后，点消息上的播放按钮。发给自己的消息只保存在本机。';

  @override
  String get firstChatFriendTitle => '3. 与好友聊天';

  @override
  String get firstChatFriendBody => '打开联系人，通过二维码或 Tox ID 添加好友，等待对方接受申请。';

  @override
  String get firstChatFriend => '添加好友';

  @override
  String get firstChatOnline => '双方应用都保持运行且网络可达时，消息才能送到好友。';

  @override
  String get pendingMessagesRefresh => '刷新列表';

  @override
  String get pendingMessagesTitle => '待发送与失败消息';

  @override
  String get pendingMessagesExplanation => '排队消息保存在本机，双方应用连接后继续发送。你可以取消排队消息，或重试已确认失败的消息。';

  @override
  String get pendingMessagesEmpty => '没有待发送或失败消息';

  @override
  String get deliveryDetailsTitle => '投递详情';

  @override
  String get deliveryLocalTitle => '已保存到本机';

  @override
  String get deliveryLocalDetail => '这条发给自己的消息已保存在本机。';

  @override
  String get deliverySentDetail => '本机已把消息交给传输层，正在等待对端确认接收。';

  @override
  String get deliveryPeerTitle => '对端已接收';

  @override
  String get deliveryPeerDetail => '对端已确认接收；这不代表对方已经阅读或收听。';

  @override
  String get deliveryGroupTitle => '群成员已接收';

  @override
  String get deliveryGroupDetail => '至少一名群成员已确认接收，其他成员仍可能离线。';

  @override
  String get deliveryLocalOffline => '本机尚未连接到网络。';

  @override
  String get deliveryPeerOffline => '好友目前离线。';

  @override
  String get deliveryGroupWaiting => '正在等待连接到群组。';

  @override
  String get chatPreviewDraft => '试听草稿';

  @override
  String get chatStopPreview => '停止试听';

  @override
  String get chatMessagePlayback => '消息播放器';

  @override
  String get chatOriginalRhythm => '原始拍发节奏';

  @override
  String get chatListenerRhythm => '我的收听速度';

  @override
  String get chatOriginalAvailable => '已保存实际按键与间隔时长。';

  @override
  String get chatOriginalUnavailable => '无可用原始节奏，将按你的收听速度播放。';

  @override
  String get chatOriginalPlaying => '正在播放原始节奏';

  @override
  String get chatListenerPlaying => '正在按你的收听速度播放';

  @override
  String get chatPause => '暂停';

  @override
  String get chatResume => '继续';

  @override
  String get chatPreviousWord => '上一词';

  @override
  String get chatNextWord => '下一词';

  @override
  String chatWordNumber(int number) {
    return '第 $number 词';
  }

  @override
  String get chatRangeStart => '起始词';

  @override
  String get chatRangeEnd => '结束词';

  @override
  String get chatRepeatRange => '重播选定词段';

  @override
  String get chatLoopRange => '循环选定词段';

  @override
  String get chatPlaybackProgress => '播放进度';

  @override
  String chatWordProgress(int current, int total) {
    return '第 $current / $total 词';
  }

  @override
  String get chatOriginalPreference => '有匹配的录音时使用原始拍发节奏。';

  @override
  String chatConversationActions(String name) {
    return '$name 的操作';
  }

  @override
  String get chatDraftSaveFailed => '草稿未能保存。请保持此页面打开，或立即发送。';

  @override
  String get chatSearchClearDates => '清除日期范围';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name 拒绝了重新连接。历史记录已保留；可以重试。';
  }

  @override
  String get errorUnsupportedDataVersion => '此数据由较新版本的 DitMesh 保存。请更新应用后打开，原文件已保留。';

  @override
  String get desktopCloseToTray => '关闭窗口后继续在托盘运行';

  @override
  String get desktopCloseToTrayDescription => '关闭此项时，关闭窗口将退出应用。需要可用的系统托盘。';

  @override
  String get learnFlashNotice => '使用小范围闪光指示灯。光敏感用户请勿开启；减少动态效果时指示灯保持常亮。';

  @override
  String get learnHapticUnavailable => '此设备不支持振动。';

  @override
  String get listenMissingCaptureTool => '请安装 pulseaudio-utils 以在 Linux 上使用麦克风。';

  @override
  String get locationServices => '位置';

  @override
  String get nearbyVisible => '对附近的人可见';

  @override
  String get nearbyVisibleDesc => '加入同一公开 Tox 群组的参与者可以看到你的显示名和大致位置。';

  @override
  String get peopleNearby => '附近的人';

  @override
  String get locationPermissionDenied => '位置权限已被拒绝。请在系统设置中允许后再使用位置功能。';

  @override
  String get locationServiceDisabled => '本设备的定位服务已关闭。';

  @override
  String get locationUnavailable => '暂时无法获取你的当前位置。';

  @override
  String get nearbyLocating => '正在定位…';

  @override
  String get nearbyJoining => '正在寻找附近的人…';

  @override
  String get nearbyNobody => '附近还没有人。有人上线后会显示在这里。';

  @override
  String get nearbyDhtNotReady => '尚未连接到 Tox 网络。';

  @override
  String get nearbyNoLocation => '无法获取你的位置。';

  @override
  String get nearbyOff => '请在设置中开启“位置”和“对附近的人可见”以查看周围的人。';

  @override
  String nearbyPeopleCount(int count) {
    return '附近有 $count 人';
  }

  @override
  String get nearbySayHi => '打招呼';

  @override
  String get nearbySendRequest => '发送请求';

  @override
  String get nearbyRequestMessageHint => '附上一句话（可选）';

  @override
  String get nearbyRequestSent => '请求已发送。';

  @override
  String get nearbyRequestLimit => '请求过于频繁，请稍后再试。';

  @override
  String get nearbyRequestTooLong => '消息太长了。';

  @override
  String get nearbyPeerGone => '对方已不在附近。';

  @override
  String get nearbyBlock => '屏蔽';

  @override
  String get nearbyBlocked => '本次会话内已屏蔽。';

  @override
  String get nearbyConsentTitle => '分享你的 Tox ID？';

  @override
  String nearbyConsentBody(String name) {
    return '你的 Tox ID 将发送给 $name，以便对方向你发送好友请求。其他人不会收到。';
  }

  @override
  String get nearbyPrivacyTitle => '附近的人';

  @override
  String get nearbyPrivacyBody => 'DitMesh 会在你所在区域的公开 Tox 群组中分享你的显示名和大致位置（约 100 米精度）。任何加入这些群组的人都可以收到这些信息，无需验证实际位置。只有你主动发送或回应附近请求时才会分享 Tox ID。此功能仅在应用处于前台时运行。 离开附近的人页面后，如果应用仍在前台，分享可能继续最多 5 分钟。关闭“对附近的人可见”即可停止分享。';

  @override
  String get nearbyPrivacyAccept => '开启附近可见性';

  @override
  String nearbyReplyBody(String name) {
    return '$name 回应了你在附近发出的请求。要添加为好友吗？';
  }

  @override
  String get nearbyUnnamed => '附近的某人';

  @override
  String nearbyDistanceMeters(int meters) {
    return '约 $meters 米';
  }

  @override
  String nearbyDistanceKm(String km) {
    return '约 $km 公里';
  }

  @override
  String get nearbyIncomingTitle => '来自附近的好友请求';

  @override
  String nearbyIncomingBody(String name) {
    return '$name 想添加你为好友。接受后将向对方发送好友请求，并分享你的公钥。';
  }

  @override
  String get nearbyIncomingAccept => '接受';

  @override
  String get nearbyIncomingDecline => '拒绝';

  @override
  String get nearbyPaused => '已暂停，点击刷新重新查找。';

  @override
  String get nearbyCellUnavailable => '当前区域暂不可用，正在后台重试。';

  @override
  String get locationServicesDesc => 'DitMesh 仅在应用打开时读取位置，用于当前坐标、网格定位、可选的附近的人功能和你主动发送的聊天位置消息。定位默认关闭。';

  @override
  String get locationUseCurrent => '使用当前位置';

  @override
  String get locationCurrent => '当前位置';

  @override
  String get locationSaveFailed => '无法保存定位设置，请重试。';

  @override
  String get locationSystemSettings => '打开系统设置';

  @override
  String get locationDisabledHint => '请在设置中开启定位以使用当前位置。';

  @override
  String get nearbyUnavailable => 'Tox 会话建立后即可使用附近的人。';

  @override
  String get chatLocationLabel => '位置';

  @override
  String get chatSendLocation => '发送当前位置';

  @override
  String get chatViewLocation => '查看分享的位置';

  @override
  String get chatLocationShareTitle => '分享当前位置？';

  @override
  String chatLocationShareBody(String name) {
    return '将这个位置发送给 $name？坐标会保存在此聊天记录中。';
  }

  @override
  String chatLocationSnapshot(String time) {
    return '$time 分享';
  }

  @override
  String get chatLocationInvalid => '这条位置消息无效。';

  @override
  String get chatLocationNotShared => '对方尚未在此聊天中分享位置。';

  @override
  String get chatOpenMaps => '在地图中打开';

  @override
  String get chatCopyCoordinates => '复制坐标';

  @override
  String get chatOpenMapsFailed => '无法打开此位置的地图。';

  @override
  String get chatLocationSent => '位置已发送。';

  @override
  String get chatLocationSendFailed => '无法发送此位置，请重试。';

  @override
  String get learnSettingsSaveFailed => '无法保存训练设置，请重试。';

  @override
  String get accountSectionPrivacy => '隐私与权限';

  @override
  String get accountPersonalInfoList => '个人信息收集清单';

  @override
  String get accountThirdPartyShareList => '第三方共享清单';

  @override
  String get accountPermissionList => '权限说明';

  @override
  String get privacyConsentTitle => '欢迎使用 DitMesh';

  @override
  String get privacyConsentSummary => 'DitMesh 使用 Tox 点对点网络进行聊天。继续前，请阅读隐私政策和使用条款，了解应用如何处理数据和权限。';

  @override
  String get privacyConsentAccept => '同意并继续';

  @override
  String get privacyConsentDecline => '不同意并退出';

  @override
  String get privacyConsentSaving => '正在保存…';

  @override
  String get privacyConsentSaveFailed => '无法保存你的选择，请重试。';

  @override
  String get listenMicPurposeTitle => '麦克风权限';

  @override
  String get listenMicPurposeBody => 'DitMesh 仅使用麦克风在“收听”页解码摩斯电码。音频在本设备上处理，不会上传。';

  @override
  String get listenMicPurposeContinue => '继续';

  @override
  String get personalInfoListText => 'DitMesh 在应用存储中保存 Tox 身份、联系人、群组、消息、草稿、书签、学习数据和偏好。开发者不会接收这些数据。主动发送位置时，所选接收者会收到位置并将其保存在聊天历史中。可选的附近发现会在运行期间分享近似位置。';

  @override
  String get thirdPartyShareText => '消息和资料通过 Tox 直接发送给目标联系人或群组。对等节点可以看到你的 IP 地址，公开引导节点可以看到连接。自动节点列表使用 nodes.tox.chat。主动在地图中打开位置或选择云文件提供方时，相应服务会处理你选择分享的信息。\n\nAndroid 版使用 Google ML Kit 在设备上扫描二维码。Google 会收到应用版本、设备信息和扫描性能等诊断及使用指标。摄像头图像和解码后的二维码内容均在本机处理，不会发送给 Google。';

  @override
  String get permissionListText => '麦克风：在本机解码摩斯音频。\n摄像头：扫描 Tox ID 二维码。\n定位：仅在前台用于网格定位、主动发送位置或可选的附近发现。\n通知：提供本地消息提醒。\nApple 设备的局域网权限：连接局域网节点。\n文件选择和分享：导入或导出所选文件。';

  @override
  String get technicalSupportText => '连接问题\n请先检查网络，再到网络设置检查引导节点。消息送达时，通信双方都需要可用的 Tox 连接。\n\n麦克风\n如果无法开始收听，请在系统设置中检查 DitMesh 的麦克风权限，并确认麦克风可用。如果解码不稳定，请将声源靠近麦克风。\n\n报告问题\n请记下设备型号、操作系统、应用版本和复现步骤。请勿在公开报告中附上私密消息、身份文件、口令或备份。';

  @override
  String get legalDocumentUnavailable => '无法加载此文档。';

  @override
  String get firstChatNextTitle => '准备好与好友通联了吗？';

  @override
  String get firstChatChooseFriend => '选择好友';

  @override
  String get firstChatExchangeTitle => '4. 发出 CQ，收听并回复';

  @override
  String get firstChatExchangeBody => '向好友拍发 CQ，请对方播放后拍发回复。播放收到的回复，在消息播放器中比较原始节奏与自己的速度。';

  @override
  String get firstChatReceiptBody => '已排队表示保存在本机，已发送表示传输层接受，已送达需要对端回执。群回执只确认至少一名成员收到，不代表所有人都已收听。';

  @override
  String pendingReviewDismissAllBody(int count) {
    return '要忽略 $count 条已恢复消息吗？这会永久删除本机待复核的副本。';
  }

  @override
  String get pendingReviewDismissed => '已忽略这条已恢复消息。';

  @override
  String get pendingReviewUndo => '撤销';

  @override
  String get pendingReviewSaveError => '无法保存更改，消息列表已保留。';

  @override
  String get restoreXCurrentIdentity => '本机当前身份';

  @override
  String get restoreXLockedIdentity => '身份已锁定，暂时无法读取名称和指纹。';

  @override
  String get restoreXNoCurrentIdentity => '本机没有身份。';

  @override
  String get restoreXBackupIdentity => '将恢复的备份身份';

  @override
  String get restoreXPassphraseHelp => '输入创建这份备份时设置的口令。';

  @override
  String get restoreXPendingReviewTitle => '待人工复核的已恢复消息';

  @override
  String get groupInviteAcceptanceFailed => '接受邀请失败';

  @override
  String get groupInviteRetryAccept => '重试接受';

  @override
  String get chatDraftOfflineQueue => '发送后先保存在本机，联系人在线后继续发送。';

  @override
  String get chatDraftQueued => '已在本机排队。';

  @override
  String get chatKeyTouchHint => '按住屏幕上的电键';

  @override
  String get chatPaddleTouchHint => '按住屏幕上的点桨或划桨';

  @override
  String get keysSpace => '空格';

  @override
  String get keysLeftControl => '左 Ctrl';

  @override
  String get keysRightControl => '右 Ctrl';

  @override
  String get keysBindingUnchanged => '原有键位未更改。';

  @override
  String get backupXGoToPassphrase => '设置备份口令';

  @override
  String get restoreXFirstConfirmTitle => '恢复此备份？';

  @override
  String get restoreXFirstConfirmBody => '将恢复备份所列的身份和数据。点击「确认恢复」前，请先关闭旧设备上正在使用此身份的 DitMesh。恢复成功后，本机会尝试连接。';

  @override
  String get restoreXFirstConfirm => '确认恢复';

  @override
  String get deliveryMessageTime => '消息时间';

  @override
  String chatPracticeFromConversation(String name) {
    return '来自会话：$name';
  }

  @override
  String get chatRefreshMembers => '刷新成员';

  @override
  String get pendingSendingUncancellable => '开始发送后无法取消。';

  @override
  String get diagWaitForPeer => '请等待对方上线，或查看待发消息。';

  @override
  String get diagReconnectOwnNote => '只重新连接本机，无法让对方上线。';

  @override
  String get chatScanQrPermissionHelp => '相机权限已被拒绝。请在系统设置中允许 DitMesh 访问相机后再扫码，也可以粘贴完整 Tox ID。';

  @override
  String get groupInviteReconnectHint => '本机与 Tox 网络的连接已中断。请等本机重新连接，再重试接受邀请。';

  @override
  String restoreXReviewAction(int count) {
    return '查看 $count 条待复核消息';
  }

  @override
  String get locationEnableHere => '打开本页的「位置」开关即可使用当前位置。';

  @override
  String chatSearchConversationScope(String name) {
    return '在「$name」会话中搜索';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return '备份已保存：$name';
  }

  @override
  String get accountBackupCopyLocation => '复制保存位置';

  @override
  String get accountNotificationsPermitted => '系统已允许通知';

  @override
  String workbenchDeleteClipTitle(String name) {
    return '删除「$name」？';
  }

  @override
  String get workbenchDeleteClipAndFile => '这会移除保存的选区及备注，并删除 DitMesh 内这份本机录音。原先导入的文件仍保留在原位置。';

  @override
  String get workbenchDeleteClipOnly => '这会移除保存的选区及备注，并保留录音文件。';

  @override
  String get workbenchRemovedClipAndFile => '已删除片段和 DitMesh 内的本机录音。';

  @override
  String get workbenchRemovedClip => '已删除片段。录音文件未删除。';

  @override
  String get workbenchRemovedClipFileError => '片段已删除，但未能删除 DitMesh 内的本机录音。';

  @override
  String get chatRejectRequestTitle => '拒绝这条好友申请？';

  @override
  String get chatRejectRequestBody => '这条申请及此人的后续好友申请会在本机隐藏。你可以在「联系人 → 已拒绝的申请」中重新允许。';

  @override
  String get chatRequestRejected => '已拒绝申请。可在「联系人 → 已拒绝的申请」中管理后续申请。';

  @override
  String get chatRejectedRequests => '已拒绝的申请';

  @override
  String get chatRejectedRequestsHelp => '来自这些公钥的好友申请已在本机隐藏。允许新的申请不会解除联系人屏蔽。';

  @override
  String get chatRejectedRequestsEmpty => '暂无被拒绝的申请人。';

  @override
  String get chatAllowFutureRequests => '允许新的申请';

  @override
  String get chatFutureRequestsAllowed => '已移除申请过滤。若另有联系人屏蔽，该屏蔽仍有效。';

  @override
  String get moderationBlockRequestTitle => '屏蔽此申请者？';

  @override
  String get moderationBlockRequestBody => '这会拒绝当前申请，并在本机屏蔽此人之后的私聊、好友申请和群组邀请。对方不会收到通知。';

  @override
  String get accountBackupShareClosed => '已关闭系统分享。你可以再次分享备份。';

  @override
  String get nearbyHideSession => '隐藏此次附近会话';

  @override
  String get nearbySessionHidden => '已隐藏对方此次附近会话。对方开始新的附近会话后可能再次出现。';

  @override
  String get pendingReviewOpenConversation => '打开原会话';

  @override
  String get pendingReviewMissingContact => '此会话当前不可用。请先恢复或添加对应联系人，再重新拍发。';

  @override
  String get pendingReviewMissingGroup => '此群组当前不可用。请先重新加入原群组，再重新拍发。';

  @override
  String get pendingReviewIgnoreCopy => '忽略此副本';

  @override
  String pendingReviewDismissedCount(int count) {
    return '已忽略 $count 份恢复副本。';
  }

  @override
  String get groupPracticeCompleteTitle => '结束这次练习？';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return '本机会保留已完成的 $done/$total 轮成绩。尚未完成的轮次保留原状态。结束后不能修改轮次和成绩。';
  }

  @override
  String get groupPracticeEnded => '本机练习已结束。轮次和成绩已保留，可查看。';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return '所选录音只有 $actual。保存的片段需要至少 $minimum。请选择更长的 WAV 以保留原选区。';
  }

  @override
  String get deliveryFailedNext => '可在「待发送与失败消息」中重试这条消息。';

  @override
  String get chatMemberLocations => '群成员位置';

  @override
  String chatLocationShareGroup(String name) {
    return '向群聊「$name」发送当前位置？群成员可以保存或转发此位置。';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return '系统估计精度：$meters 米';
  }

  @override
  String get chatLocationMapsConfirm => '所选坐标可能发送到外部地图服务。';

  @override
  String get chatLiveLocationTitle => '实时位置';

  @override
  String get chatLiveLocationShare => '共享实时位置';

  @override
  String get chatLiveLocationDetails => '只有你选中的成员可以收到位置更新。应用切到后台或隐藏窗口时会停止共享。';

  @override
  String get chatLiveLocationApproximate => '大致位置（约 1 公里网格）';

  @override
  String get chatLiveLocationPrecise => '允许本次共享精确位置';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · 已选 $count 人 · 剩余 $remaining';
  }

  @override
  String get chatLiveLocationStart => '开始共享';

  @override
  String get chatLiveLocationStop => '停止共享';

  @override
  String get chatLiveLocationUnsupported => '此聊天暂不支持实时共享。你仍可发送一次当前位置。';

  @override
  String get chatLiveLocationNoPeers => '没有符合条件的在线接收人。';

  @override
  String get chatLiveLocationWaiting => '等待对方开始共享实时位置。';

  @override
  String chatLiveLocationReceived(String time) {
    return '实时位置 · 收到于 $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => '最多选择 32 位当前群成员。';

  @override
  String get chatLiveLocationEnded => '实时位置已结束。';

  @override
  String get chatLiveLocationShareOther => '请先停止当前实时共享。';

  @override
  String get chatLiveLocationUpdateUnavailable => '暂时无法更新位置';

  @override
  String get chatLiveLocationGroupAudience => '群成员可能变化，只有本次确认的成员可以收到实时位置。';

  @override
  String get chatLiveLocationView => '查看实时位置';

  @override
  String get chatLiveLocationUpdateSent => '已发送位置更新。';

  @override
  String get chatLiveLocationWaitingForViewer => '等待接收人打开位置页。';

  @override
  String get chatLocationMapsAppleProviders => '先打开 Apple 地图，也可以回退到 OpenStreetMap。';

  @override
  String get chatLocationMapsSystemProviders => '先打开默认地图应用，也可以回退到 OpenStreetMap。';

  @override
  String get chatLocationMapsWebProvider => '将在浏览器中打开 OpenStreetMap。';

  @override
  String get chatMemberLocationsOnMap => '在地图上查看群成员位置';

  @override
  String get chatMemberMapView => '地图';

  @override
  String get chatMemberListView => '列表';

  @override
  String get chatMemberMapFit => '显示所有位置';

  @override
  String get chatMemberMapAccessibility => '群成员分享的位置地图';

  @override
  String get chatMemberMapEmpty => '当前群成员尚未分享位置。';

  @override
  String get chatMemberMapZoomIn => '放大地图';

  @override
  String get chatMemberMapZoomOut => '缩小地图';

  @override
  String get nearbyNotSharing => '当前未共享大致位置';

  @override
  String get nearbySharingNow => '正在共享大致位置';

  @override
  String nearbySharingUntil(String time) {
    return '正在共享大致位置，最迟 $time 停止';
  }

  @override
  String get chatLocationSnapshotType => '单次位置，不会实时更新';

  @override
  String get chatMemberMapSnapshotLegend => '单次位置图钉显示成员上次分享的位置。';

  @override
  String get chatMemberMapChoosePin => '点按图钉可查看分享时间。';
}

/// The translations for Chinese, using the Han script (`zh_Hant`).
class SZhHant extends SZh {
  SZhHant(): super('zh_Hant');

  @override
  String get appName => 'DitMesh';

  @override
  String get navChat => '聊天';

  @override
  String get navGroups => '群組';

  @override
  String get navMe => '我';

  @override
  String get navReference => '參考';

  @override
  String get navChatDescription => '基於 Tox P2P 的無伺服器一對一摩斯通聯。';

  @override
  String get navGroupsDescription => '群組網路 — 多位報務員在同一共享頻道上拍發。';

  @override
  String get navReferenceDescription => '字母表、規程符號、Q 簡語、縮寫，以及雙向翻譯器。';

  @override
  String get navMeDescription => '你的呼號、Tox 身分、進度與設定。';

  @override
  String get shellOfflineBanner => '離線：未連線至 Tox 網路。重新上線後便會傳送訊息。';

  @override
  String get actionOk => '確定';

  @override
  String get actionCancel => '取消';

  @override
  String get actionSave => '儲存';

  @override
  String get actionDelete => '刪除';

  @override
  String get actionCopy => '複製';

  @override
  String get actionShare => '分享';

  @override
  String get actionRetry => '重試';

  @override
  String get actionClose => '關閉';

  @override
  String get actionSearch => '搜尋';

  @override
  String get actionSettings => '設定';

  @override
  String get connectionConnecting => '連線中…';

  @override
  String get connectionOnline => '上線';

  @override
  String get connectionOffline => '離線';

  @override
  String get messageStatusPending => '已在本機排隊';

  @override
  String get messageStatusPendingDetail => '訊息已儲存在本機，雙方應用程式同時執行且網路可達時會繼續傳送。';

  @override
  String get messageStatusSending => '傳送中';

  @override
  String get messageStatusSent => '已傳送';

  @override
  String get messageStatusUnconfirmed => '傳送結果未確認。再次傳送前請向收件人確認。';

  @override
  String get messageStatusFailed => '傳送失敗';

  @override
  String get errorWrongPassword => '密碼錯誤，請重試。';

  @override
  String get errorPeerOffline => '此聯絡人已離線。訊息會留在本機排隊，等對方可連線後傳送。';

  @override
  String get errorInvalidToxId => '這不是有效的 Tox ID（應為 76 位十六進位字元）。';

  @override
  String get errorAlreadyFriend => '這個 Tox ID 已在你的好友列表中。';

  @override
  String get errorOwnId => '這是你自己的 Tox ID。';

  @override
  String get errorGroupNotFound => '未找到該群組。';

  @override
  String get errorMessageTooLong => '訊息超出單條 Tox 訊息的長度上限。';

  @override
  String get errorChatHistoryUnavailable => '聊天記錄未能儲存。請檢查裝置儲存空間。';

  @override
  String get errorChatSendHistoryUnconfirmed => '訊息可能已經送出，但聊天記錄未能儲存。請確認後再傳。';

  @override
  String get errorUnknown => '出了點問題';

  @override
  String get errorTeardownUnconfirmed => '上一個 Tox 工作階段尚未完全停止。請稍後重試，或重新啟動應用程式。';

  @override
  String get errorIdentityDeletionPending => '身分已移除，本機檔案仍待清理。請檢查裝置儲存空間後重試。';

  @override
  String get errorIdentityRecoveryPending => '上一個身分仍在等待復原。請重新啟動應用程式重試，或刪除身分資料後重新開始。';

  @override
  String get languageTitle => '語言';

  @override
  String get languageSystemDefault => '跟隨系統';

  @override
  String get languageSaveFailed => '無法儲存語言設定，請重試。';

  @override
  String learnLessonOf(int lesson, int total) {
    return '第 $lesson 課 / 共 $total 課';
  }

  @override
  String learnRoundScore(int correct, int total) {
    return '$total 個中抄對 $correct 個';
  }

  @override
  String learnRoundOf(int round) {
    return '第 $round 輪';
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
      other: '已發 $count 個字元',
    );
    return '$_temp0';
  }

  @override
  String learnConfusedMissed(String target) {
    return '$target 漏抄';
  }

  @override
  String learnConfusedAs(String target, String answered) {
    return '$target 聽成了 $answered';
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
      other: '$count 個字元',
    );
    return '$_temp0';
  }

  @override
  String referenceEntryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 條',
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
    return '已跳過（無摩斯電碼）：$chars';
  }

  @override
  String referenceKochPositionValue(int position) {
    return 'Koch 序號：$position';
  }

  @override
  String referenceEstimatedSpeed(String wpm) {
    return '估計 $wpm WPM';
  }

  @override
  String get accountCopied => 'Tox ID 已複製到剪貼簿';

  @override
  String get accountShowQr => '顯示QR 碼';

  @override
  String get accountToxId => 'Tox ID';

  @override
  String get accountDisplayName => '顯示名稱';

  @override
  String get accountDisplayNameHint => '你的呼號或暱稱';

  @override
  String get accountDisplayNameRequired => '請輸入顯示名稱';

  @override
  String get accountStatusMessage => '狀態訊息';

  @override
  String get accountPassword => '密碼';

  @override
  String get accountPasswordOptional => '密碼（可選）';

  @override
  String get accountConfirmPassword => '確認密碼';

  @override
  String get accountPasswordsDoNotMatch => '兩次輸入的密碼不一致';

  @override
  String get accountShowPassword => '顯示密碼';

  @override
  String get accountHidePassword => '隱藏密碼';

  @override
  String get accountStrengthWeak => '弱：至少使用 8 個字元';

  @override
  String get accountStrengthFair => '一般：12 個以上字元並混合多種類型更好';

  @override
  String get accountStrengthStrong => '強';

  @override
  String get accountStartupInspecting => '正在檢查你的身分…';

  @override
  String get accountStartupOpening => '正在開啟你的身分…';

  @override
  String get accountStartupFailedTitle => '無法啟動';

  @override
  String get accountStartupFailedBody => 'DitMesh 無法讀取你的身分。沒有做任何更改；你可以重試。';

  @override
  String get accountConnectionTapToReconnect => '點按重新連線';

  @override
  String get accountWelcomeTitle => '你的身分只儲存在這台裝置上';

  @override
  String get accountWelcomeIntro => 'DitMesh 使用 Tox 點對點網路，無需註冊帳號。你的身分是一對儲存在本機的金鑰。';

  @override
  String get accountWelcomePointNoServer => '不需中央訊息伺服器、電話號碼或電子郵件。報務員之間直接以摩斯電碼通聯。';

  @override
  String get accountWelcomePointTraining => '使用直鍵或雙槳鍵拍發摩斯電碼，進行單聊和群聊。';

  @override
  String get accountWelcomePointBackup => '沒有人能為你找回身分。建立後請立即備份，以免裝置遺失時連同身分一起遺失。';

  @override
  String get accountCreateIdentity => '建立身分';

  @override
  String get accountRestoreFromBackup => '從備份還原';

  @override
  String get accountCreateTitle => '建立你的身分';

  @override
  String get accountCreateBody => '取一個別人能看到的名字。密碼用於加密本機上的身分檔案；如果你希望不輸密碼就能開啟應用程式，可以留空。';

  @override
  String get accountCreateButton => '建立';

  @override
  String get accountCreating => '建立中…';

  @override
  String get accountBackupTitle => '現在就備份你的身分';

  @override
  String get accountBackupBody => '如果本機資料遺失且沒有可用的備份，就無法找回此身分。請妥善保管備份檔和備份密語。';

  @override
  String get accountBackupWhatIsInside => '備份檔案包含以密碼加密的身分金鑰和你的訓練進度。請把它儲存在本機以外的安全位置。';

  @override
  String get accountBackupWhatIsInsidePlain => '備份檔案包含未加密的身分金鑰和你的訓練進度。取得這個檔案的人都能使用你的身分：如需加密金鑰，請先設定密碼，並把檔案儲存在安全位置。';

  @override
  String get accountPasswordScope => '密碼用於加密你的身分金鑰。訊息記錄在磁碟上仍未加密，可藉由裝置加密來保護。';

  @override
  String get accountSectionNotifications => '通知';

  @override
  String get accountNotificationsSystemManaged => '通知權限由系統管理。';

  @override
  String get accountNotificationsEnable => '顯示通知';

  @override
  String get accountNotificationsEnableSubtitle => '新訊息、好友請求和群組邀請';

  @override
  String get accountNotificationsContent => '顯示訊息內容';

  @override
  String get accountNotificationsContentSubtitle => '關閉後，訊息通知會隱藏會話名稱、發言人、正文和電碼。鎖定螢幕是否顯示通知由系統設定決定。';

  @override
  String get accountNotificationsAllow => '允許通知';

  @override
  String get accountNotificationsAllowSubtitle => '向系統請求通知權限';

  @override
  String get accountNotificationsBlocked => '已在系統設定中封鎖';

  @override
  String get accountNotificationsBlockedSubtitle => '在 Android 中開啟「設定 → 應用程式 → DitMesh → 通知」，然後開啟訊息通知。';

  @override
  String get accountNotificationsDenied => 'DitMesh 的通知已在系統設定中關閉。';

  @override
  String get accountBackupSaveFile => '儲存備份檔案';

  @override
  String get accountBackupShareFile => '分享備份檔案';

  @override
  String get accountBackupSaved => '備份已儲存。請在所選位置查找 .mcqbackup 備份檔案。';

  @override
  String get accountBackupNotSaved => '已取消本次儲存。你可以再次匯出備份。';

  @override
  String get accountBackupShareReturned => '已開啟系統分享。請在所選資料夾或接收的 App 中尋找 .mcqbackup 備份檔案。';

  @override
  String get accountBackupFailed => '無法寫入備份';

  @override
  String get accountBackupAcknowledge => '我了解如果裝置資料遺失且沒有備份，我將無法找回身分。';

  @override
  String get accountBackupContinue => '進入 DitMesh';

  @override
  String get accountBackupShowQrHint => '朋友通過你的 Tox ID 新增你。可以以文字或QR 碼的形式分享。';

  @override
  String get accountRestoreTitle => '從備份還原';

  @override
  String get accountRestoreBody => '選擇一個由 DitMesh 匯出的備份檔案。如果該身分設定了密碼，這裡需要輸入。';

  @override
  String get accountRestoreChooseFile => '選擇備份檔案';

  @override
  String get accountRestoreNoFile => '請先選擇備份檔案';

  @override
  String get accountRestoreButton => '還原';

  @override
  String get accountRestoring => '還原中…';

  @override
  String get accountRestoreInvalidFile => '這個檔案不是 DitMesh 備份。';

  @override
  String get accountRestoreReplacesWarning => '還原將替換當前裝置上的身分。';

  @override
  String get accountUnlockTitle => '解鎖你的身分';

  @override
  String get accountUnlockBody => '你的身分檔案已加密。請輸入密碼繼續。';

  @override
  String get accountUnlockButton => '解鎖';

  @override
  String get accountUnlocking => '解鎖中…';

  @override
  String get accountUnlockRestoreInstead => '改為從備份還原';

  @override
  String get accountMeNoIdentity => '未載入身分';

  @override
  String get accountSectionAccount => '帳戶';

  @override
  String get accountSectionTraining => '訓練';

  @override
  String get accountSectionAbout => '關於';

  @override
  String get meNoteBackgroundTitle => '在手機上接收訊息';

  @override
  String get meNoteBackgroundBody => 'DitMesh 是點對點應用程式，沒有推播伺服器，要接收訊息請保持它開啟。切到背景後手機很快會暫停 DitMesh：期間傳給你的訊息在對方那裡可能已顯示為已傳送，等你重新開啟 DitMesh 後才會送達。';

  @override
  String get meNoteScreenReaderTitle => '螢幕閱讀器與發報';

  @override
  String get meNoteScreenReaderBody => '使用螢幕閱讀器時無法按住直鍵、靠按壓時長發出點和劃。在聊天中請改用直鍵的「點」「劃」動作，每啟動一次雙槳發一個碼元，或用實體鍵盤發報。';

  @override
  String get accountSectionDanger => '危險操作';

  @override
  String get accountEditProfile => '編輯資料';

  @override
  String get accountEditProfileBody => '會顯示給 Tox 網路上的聯絡人。';

  @override
  String get accountSetPassword => '設定密碼';

  @override
  String get accountChangePassword => '修改密碼';

  @override
  String get accountRemovePassword => '移除密碼';

  @override
  String get accountCurrentPassword => '當前密碼';

  @override
  String get accountNewPassword => '新密碼';

  @override
  String get accountPasswordUpdated => '密碼已更新';

  @override
  String get accountPasswordRemoved => '密碼已移除';

  @override
  String get accountProfileUpdated => '資料已更新';

  @override
  String get accountExportBackup => '匯出備份';

  @override
  String get accountExportBackupSubtitle => '把你的身分和訓練進度儲存到檔案';

  @override
  String get accountTrainingDefaults => '播放與訓練預設值';

  @override
  String get accountTrainingDefaultsSubtitle => '速度、音調、Farnsworth 間距';

  @override
  String get accountAboutLicence => '授權條款';

  @override
  String get accountAboutLicenceValue => 'GPL-3.0';

  @override
  String get accountAboutSource => '原始碼';

  @override
  String get accountAboutSourceCopied => '原始碼連結已複製';

  @override
  String get accountAboutBackend => '後端';

  @override
  String get screenshotDemoBackend => '示範工作階段，網路狀態為模擬資料';

  @override
  String get accountDeleteIdentity => '刪除身分';

  @override
  String get accountDeleteIdentitySubtitle => '從本機抹除這個身分、聊天紀錄和訓練進度';

  @override
  String get accountDeleteDialogTitle => '刪除這個身分？';

  @override
  String get accountDeleteDialogBody => '這會從本機刪除你的身分、聊天紀錄和訓練進度。沒有備份將無法找回。輸入 DELETE 以確認。';

  @override
  String get accountDeleteConfirmWord => 'DELETE';

  @override
  String get accountDeleteConfirmHint => '輸入 DELETE';

  @override
  String get accountDeleteButton => '刪除';

  @override
  String get accountRecoveryPendingDiscard => '捨棄等待復原的身分並重新開始';

  @override
  String accountRestoreFileChosenSize(int bytes) {
    return '已選擇備份檔案（$bytes 位元組）';
  }

  @override
  String get chatSearchConversations => '搜尋對話';

  @override
  String get chatNoConversations => '還沒有對話';

  @override
  String get chatNoSearchResults => '沒有匹配的對話';

  @override
  String get chatPin => '置頂';

  @override
  String get chatUnpin => '取消置頂';

  @override
  String get chatMarkRead => '標為已讀';

  @override
  String get chatDelete => '刪除';

  @override
  String get chatDeleteConversationTitle => '刪除對話？';

  @override
  String get chatDeleteConversationBody => '將刪除本機上這個對話的歷史紀錄。Tox 不保留副本。';

  @override
  String get chatDraftPrefix => '草稿：';

  @override
  String get chatSelectConversation => '選擇一個對話';

  @override
  String get chatContacts => '聯絡人';

  @override
  String get chatNoMessages => '還沒有訊息 — 呼叫 CQ 開始通聯。';

  @override
  String get chatTrainingMode => '訓練模式';

  @override
  String get chatTrainingModeOn => '訓練模式已開：隱藏文字';

  @override
  String get chatTrainingModeOff => '訓練模式已關';

  @override
  String get chatAutoPlay => '自動播放收到的電碼';

  @override
  String get chatAutoPlayOn => '自動播放已開啟：新訊息到達即播放';

  @override
  String get chatAutoPlayOff => '自動播放已關閉';

  @override
  String get chatReveal => '顯示';

  @override
  String get chatHiddenText => '先聽，再顯示';

  @override
  String get chatPlay => '播放摩斯';

  @override
  String get chatStop => '停止';

  @override
  String get chatPlaybackSettings => '播放設定';

  @override
  String get chatCharacterSpeed => '字元速度';

  @override
  String get chatFarnsworthSpeed => 'Farnsworth 速度';

  @override
  String get chatTone => '音調';

  @override
  String get chatWpm => 'WPM';

  @override
  String get chatHz => 'Hz';

  @override
  String get chatMembers => '成員';

  @override
  String get chatLeaveGroup => '離開群組';

  @override
  String get chatLeaveGroupTitle => '離開這個群組？';

  @override
  String get chatLeaveGroupBody => '你將不再收到訊息。之後可憑 群聊 ID 重新加入。';

  @override
  String get chatLeave => '離開';

  @override
  String get chatConferenceNote => '舊式會議群：此處無法使用摩斯鍵控中繼資料（v2）。文字仍然可用。';

  @override
  String get chatClearHistory => '清空歷史紀錄';

  @override
  String get chatModeStraightKey => '直鍵';

  @override
  String get chatModePaddles => '雙槳';

  @override
  String get chatKeyMessage => '用電鍵拍發訊息';

  @override
  String get chatSend => '傳送';

  @override
  String get chatTooLong => '超出單條 Tox 訊息的長度上限';

  @override
  String get chatKeyHint => '在電鍵區按鍵，或按空格';

  @override
  String get chatPaddleHint => '點按雙槳，或按住 Ctrl（左 點，右 劃）';

  @override
  String get chatDeleteLast => '刪除最後一個字元';

  @override
  String get chatNoFriends => '還沒有好友。用對方的 Tox ID 新增一位。';

  @override
  String get chatNoRequests => '沒有待處理的請求';

  @override
  String get chatAddFriend => '新增好友';

  @override
  String get chatMyToxId => '我的 Tox ID';

  @override
  String get chatToxIdLabel => 'Tox ID（76 位十六進位字元）';

  @override
  String get chatRequestPublicKey => '申請者公鑰（64 個十六進位字元）';

  @override
  String get chatToxIdInvalid => 'Tox ID 必須正好是 76 位十六進位字元';

  @override
  String get chatToxIdOwn => '這是你自己的 Tox ID';

  @override
  String get chatToxIdAlreadyFriend => '已在你的好友列表中';

  @override
  String get chatRequestMessage => '附言';

  @override
  String get chatDefaultRequestMessage => 'DitMesh CQ';

  @override
  String get chatSendRequest => '傳送請求';

  @override
  String get chatRequestSent => '好友請求已傳送';

  @override
  String get chatScanQr => '掃描QR 碼';

  @override
  String get chatScanQrDesktopHint => '目前的平台不支援相機掃碼，請貼上 Tox ID。';

  @override
  String get chatScanQrManualHint => '相機無法使用。請貼上完整的 Tox ID，或重新嘗試掃描。';

  @override
  String get chatScanQrTitle => '掃描 Tox ID';

  @override
  String get chatScanQrNotToxId => '這個QR 碼不是 Tox ID';

  @override
  String get chatAccept => '接受';

  @override
  String get chatReject => '拒絕';

  @override
  String get chatCopied => '已複製到剪貼簿';

  @override
  String get chatNoIdentity => '未載入身分';

  @override
  String get chatRemoveFriend => '刪除好友';

  @override
  String get chatRemoveFriendTitle => '刪除這位好友？';

  @override
  String get chatRemoveFriendBody => '對方將無法再給你發訊息。';

  @override
  String get chatRemove => '刪除';

  @override
  String get chatNoGroups => '還沒有群組。建立一個，或憑 群聊 ID 加入。';

  @override
  String get chatCreateGroup => '建立群組';

  @override
  String get chatJoinGroup => '加入群組';

  @override
  String get chatGroupName => '群組名稱';

  @override
  String get chatGroupNameRequired => '請給群組取個名字';

  @override
  String get chatAdvanced => '進階';

  @override
  String get chatLegacyConference => '舊式會議群（相容舊客戶端）';

  @override
  String get chatLegacyConferenceHint => '不推薦：沒有固定 群聊 ID，也沒有摩斯中繼資料。';

  @override
  String get chatCreate => '建立';

  @override
  String get chatChatIdLabel => '群聊 ID（64 位十六進位字元）';

  @override
  String get chatChatIdInvalid => '群聊 ID 必須正好是 64 位十六進位字元';

  @override
  String get chatPassword => '密碼（可選）';

  @override
  String get chatJoin => '加入';

  @override
  String get chatJoinRequested => '加入中 — 找到一位成員後群組就會出現。';

  @override
  String get chatConferenceBadge => '會議群';

  @override
  String get chatCopyChatId => '複製 群聊 ID';

  @override
  String get learnContinueLesson => '繼續課程';

  @override
  String get learnSettings => '訓練設定';

  @override
  String get learnIdentityRequired => '建立或解鎖身分後即可開始訓練。進度隨身分儲存，會一同進入備份。';

  @override
  String get learnProgressSaveFailed => '無法儲存進度。在 DitMesh 關閉前，本次成績仍然有效。';

  @override
  String get toolsTitle => '無線電工具';

  @override
  String get toolsGridTitle => '網格定位';

  @override
  String get toolsGridHint => '座標換算網格、兩地距離與天線方位';

  @override
  String get toolsBandsTitle => '頻段與天線';

  @override
  String get toolsBandsHint => '頻率所在頻段、波長與偶極天線長度';

  @override
  String get toolsSpeedTitle => '報速換算';

  @override
  String get toolsSpeedHint => 'WPM 換算點長、間隔與每分鐘字元數';

  @override
  String get toolsRstTitle => 'RST 訊號報告';

  @override
  String get toolsRstHint => '組合訊號報告並查看每一位的含義';

  @override
  String get toolsClockTitle => 'UTC 時鐘';

  @override
  String get toolsClockHint => '日誌使用的 UTC 時間與本地時間';

  @override
  String get toolsGridFromCoordinates => '由座標求網格';

  @override
  String get toolsGridLatitude => '緯度';

  @override
  String get toolsGridLongitude => '經度';

  @override
  String get toolsGridCoordinatesHelp => '十進位度數；南緯、西經為負';

  @override
  String get toolsGridInvalidCoordinates => '緯度 -90 至 90，經度 -180 至 180';

  @override
  String get toolsGridLocator => '網格';

  @override
  String get toolsGridDistanceSection => '距離與方位';

  @override
  String get toolsGridMine => '我的網格';

  @override
  String get toolsGridTheirs => '對方網格';

  @override
  String get toolsGridInvalidLocator => '需 2、4、6 或 8 位，如 OM89ex';

  @override
  String get toolsGridCenter => '網格中心';

  @override
  String get toolsGridDistance => '距離';

  @override
  String get toolsGridShortPath => '短程方位';

  @override
  String get toolsGridLongPath => '長程方位';

  @override
  String get toolsBandsFrequency => '頻率（MHz）';

  @override
  String get toolsBandsInvalidFrequency => '請輸入大於 0 的頻率';

  @override
  String toolsBandsRegionLabel(int number) {
    return '$number 區';
  }

  @override
  String get toolsBandsRegionHelp => '1 區：歐洲、非洲、中東 · 2 區：美洲 · 3 區：亞太';

  @override
  String toolsBandsInBand(String band) {
    return '位於 $band 業餘頻段';
  }

  @override
  String get toolsBandsOutOfBand => '不在業餘頻段內';

  @override
  String get toolsBandsWavelength => '波長';

  @override
  String get toolsBandsDipole => '半波偶極天線（全長）';

  @override
  String get toolsBandsQuarterWave => '四分之一波長垂直天線';

  @override
  String get toolsBandsAntennaNote => '長度已乘 0.95 縮短係數，實際需修剪至諧振。';

  @override
  String get toolsBandsTable => '頻段邊界';

  @override
  String toolsBandsQrp(String frequency) {
    return 'QRP CW $frequency';
  }

  @override
  String get toolsBandsDisclaimer => '以上為 ITU 劃分，請以你的執照與本國頻率規劃為準（可能更窄）。';

  @override
  String get toolsSpeedCharacter => '字元速度';

  @override
  String get toolsSpeedFarnsworth => 'Farnsworth 間隔';

  @override
  String get toolsSpeedOverall => '整體速度';

  @override
  String get toolsSpeedDit => '點';

  @override
  String get toolsSpeedDah => '劃';

  @override
  String get toolsSpeedCharGap => '字元間隔';

  @override
  String get toolsSpeedWordGap => '單字間隔';

  @override
  String get toolsSpeedCpm => '每分鐘字元數';

  @override
  String get toolsSpeedParis => '一個 PARIS 單字';

  @override
  String get toolsRstReadability => '可讀度 (R)';

  @override
  String get toolsRstStrength => '訊號強度 (S)';

  @override
  String get toolsRstTone => '音調 (T)';

  @override
  String get toolsRstReport => '報告';

  @override
  String get toolsRstCut => '競賽簡寫';

  @override
  String get toolsRstPhone => '話音（無音調）';

  @override
  String get toolsRstR1 => '無法辨認';

  @override
  String get toolsRstR2 => '勉強可辨，偶爾聽出個別字';

  @override
  String get toolsRstR3 => '相當困難才能辨認';

  @override
  String get toolsRstR4 => '基本沒有困難';

  @override
  String get toolsRstR5 => '完全清晰';

  @override
  String get toolsRstS1 => '微弱，幾乎察覺不到';

  @override
  String get toolsRstS2 => '很弱';

  @override
  String get toolsRstS3 => '弱';

  @override
  String get toolsRstS4 => '尚可';

  @override
  String get toolsRstS5 => '較好';

  @override
  String get toolsRstS6 => '好';

  @override
  String get toolsRstS7 => '較強';

  @override
  String get toolsRstS8 => '強';

  @override
  String get toolsRstS9 => '極強';

  @override
  String get toolsRstT1 => '極粗糙、很寬，像未整流交流';

  @override
  String get toolsRstT2 => '很粗糙的交流音，刺耳且寬';

  @override
  String get toolsRstT3 => '粗糙，已整流未濾波';

  @override
  String get toolsRstT4 => '粗糙，略有濾波痕跡';

  @override
  String get toolsRstT5 => '已濾波，但漣波調變很重';

  @override
  String get toolsRstT6 => '已濾波，有明顯漣波';

  @override
  String get toolsRstT7 => '接近純音，略有漣波';

  @override
  String get toolsRstT8 => '近乎完美，僅有輕微調變';

  @override
  String get toolsRstT9 => '純淨音調，毫無漣波';

  @override
  String get toolsClockUtc => 'UTC';

  @override
  String get toolsClockLocal => '本地時間';

  @override
  String get toolsClockNote => '通聯日誌與 QSL 卡片統一使用 UTC。';

  @override
  String get toolsPowerTitle => '功率與分貝';

  @override
  String get toolsPowerHint => '瓦與 dBm 互換、dB 換算倍數、對應的 S 表讀數';

  @override
  String get toolsPowerSection => '功率電平';

  @override
  String get toolsPowerValue => '功率';

  @override
  String get toolsPowerInvalid => '請輸入大於 0 的功率';

  @override
  String get toolsPowerLevel => '電平';

  @override
  String get toolsPowerSMeterHf => 'S 表讀數（30 MHz 以下）';

  @override
  String get toolsPowerSMeterVhf => 'S 表讀數（30 MHz 以上）';

  @override
  String get toolsPowerSMeterNote => 'IARU 第 1 區標準：短波 S9 為 -73 dBm，超短波 S9 為 -93 dBm，每個 S 單位 6 dB。';

  @override
  String get toolsPowerRatioSection => '分貝換算倍數';

  @override
  String get toolsPowerDb => '增益或損耗（dB）';

  @override
  String get toolsPowerRatio => '功率倍數';

  @override
  String get toolsPowerVoltageRatio => '電壓倍數';

  @override
  String get toolsPowerSUnits => 'S 單位';

  @override
  String get toolsPowerDbNote => '功率加倍增加 3 dB，十倍增加 10 dB。一個 S 單位是 6 dB，所以功率提高 10 dB 在對方那裡還不到兩個 S 單位。';

  @override
  String get toolsSwrTitle => '駐波比';

  @override
  String get toolsSwrHint => '由功率讀數或阻抗求駐波比與回波損耗';

  @override
  String get toolsSwrFromPower => '由正向與反向功率';

  @override
  String get toolsSwrForward => '正向功率（W）';

  @override
  String get toolsSwrReflected => '反向功率（W）';

  @override
  String get toolsSwrInvalidPower => '正向功率需大於 0，反向功率需在 0 與正向功率之間';

  @override
  String get toolsSwrRatio => '駐波比';

  @override
  String get toolsSwrReturnLoss => '回波損耗';

  @override
  String get toolsSwrReflectedShare => '反射功率佔比';

  @override
  String get toolsSwrMismatchLoss => '失配損耗';

  @override
  String get toolsSwrCoefficient => '反射係數';

  @override
  String get toolsSwrFromImpedance => '由負載阻抗';

  @override
  String get toolsSwrResistance => '電阻 R（Ω）';

  @override
  String get toolsSwrReactance => '電抗 X（Ω）';

  @override
  String get toolsSwrReference => '饋線阻抗 Z₀（Ω）';

  @override
  String get toolsSwrInvalidImpedance => '電阻需不小於 0，饋線阻抗需大於 0';

  @override
  String get toolsSwrNote => '1.5:1 以下很好，2:1 對多數電台沒有問題；許多電台在 3:1 以上會自動降低功率。';

  @override
  String get toolsSunTitle => '日出與灰線';

  @override
  String get toolsSunHint => '你與對方網格今天的日出、正午與日落（UTC）';

  @override
  String get toolsSunDate => '今天（UTC）';

  @override
  String get toolsSunSunrise => '日出';

  @override
  String get toolsSunNoon => '太陽正午';

  @override
  String get toolsSunSunset => '日落';

  @override
  String get toolsSunDayLength => '白晝長度';

  @override
  String get toolsSunPolarDay => '極晝：太陽整天不落';

  @override
  String get toolsSunPolarNight => '極夜：太陽整天不升';

  @override
  String get toolsSunNote => '灰線：日出與日落前後約半小時，低頻段沿晝夜分界線開放。請對照通聯雙方的時間。';

  @override
  String get toolsBeaconsTitle => 'NCDXF 信標';

  @override
  String get toolsBeaconsHint => '此刻 20 至 10 米各頻率上是哪座 IARU 信標，以及它的位置';

  @override
  String get toolsBeaconsOnAir => '正在發射';

  @override
  String get toolsBeaconsSlotRemaining => '本時隙剩餘';

  @override
  String get toolsBeaconsLocatorHelp => '輸入你的網格即可看到到各信標的方位與距離。';

  @override
  String get toolsBeaconsSchedule => '全部信標';

  @override
  String get toolsBeaconsOnAirNow => '發射中';

  @override
  String toolsBeaconsNextIn(String time) {
    return '$time 後在 20 米發射';
  }

  @override
  String get toolsBeaconsNote => '每座信標以 22 WPM 的 CW 發送呼號，再以 100 W、10 W、1 W、0.1 W 各發一秒長劃，每 10 秒升一個頻段，3 分鐘一個週期。時序依據本機時鐘。';

  @override
  String get toolsBeaconsPlace4u1un => '聯合國，紐約';

  @override
  String get toolsBeaconsPlaceVe8at => '伊努維克，加拿大西北地區';

  @override
  String get toolsBeaconsPlaceW6wx => '烏門亨山，加利福尼亞';

  @override
  String get toolsBeaconsPlaceKh6rs => '茂宜島，夏威夷';

  @override
  String get toolsBeaconsPlaceZl6b => '馬斯特頓，紐西蘭';

  @override
  String get toolsBeaconsPlaceVk6rbp => '羅利斯通，西澳';

  @override
  String get toolsBeaconsPlaceJa2igy => '朝熊山，日本';

  @override
  String get toolsBeaconsPlaceRr9o => '新西伯利亞，俄羅斯';

  @override
  String get toolsBeaconsPlaceVr2b => '香港';

  @override
  String get toolsBeaconsPlace4s7b => '可倫坡，斯里蘭卡';

  @override
  String get toolsBeaconsPlaceZs6dn => '普利托利亞，南非';

  @override
  String get toolsBeaconsPlace5z4b => '基庫尤，肯亞';

  @override
  String get toolsBeaconsPlace4x6tu => '特拉維夫，以色列';

  @override
  String get toolsBeaconsPlaceOh2b => '洛赫亞，芬蘭';

  @override
  String get toolsBeaconsPlaceCs3b => '馬德拉，葡萄牙';

  @override
  String get toolsBeaconsPlaceLu4aa => '布宜諾斯艾利斯，阿根廷';

  @override
  String get toolsBeaconsPlaceOa4b => '利馬，秘魯';

  @override
  String get toolsBeaconsPlaceYv5b => '卡拉卡斯，委內瑞拉';

  @override
  String get toolsFeedlineTitle => '饋線損耗';

  @override
  String get toolsFeedlineHint => '一段同軸線的損耗、電台端的駐波比、λ/4 與 λ/2 線段長度';

  @override
  String get toolsFeedlineCable => '線纜';

  @override
  String get toolsFeedlineLength => '長度（m）';

  @override
  String get toolsFeedlineFrequency => '頻率（MHz）';

  @override
  String get toolsFeedlineSwr => '天線端駐波比';

  @override
  String get toolsFeedlinePower => '送入饋線的功率（W）';

  @override
  String get toolsFeedlineInvalid => '長度須 ≥ 0，頻率與功率須 > 0，駐波比須 ≥ 1';

  @override
  String get toolsFeedlineMatchedLoss => '匹配時的損耗';

  @override
  String get toolsFeedlineTotalLoss => '該駐波比下的損耗';

  @override
  String get toolsFeedlineSwrAtRadio => '電台端看到的駐波比';

  @override
  String get toolsFeedlinePowerAtAntenna => '到達天線的功率';

  @override
  String get toolsFeedlineElectricalLength => '電長度';

  @override
  String get toolsFeedlineSections => '該頻率下的線段長度';

  @override
  String get toolsFeedlineImpedance => '阻抗';

  @override
  String get toolsFeedlineVelocityFactor => '速度因數';

  @override
  String get toolsFeedlineQuarterWave => '四分之一波長（λ/4）';

  @override
  String get toolsFeedlineHalfWave => '半波長（λ/2）';

  @override
  String get toolsFeedlineNote => '衰減為標稱值，實際線纜、接頭與老化都會再增加損耗。含駐波比的損耗計入了反射功率在線上多次往返的消耗。';

  @override
  String get toolsLinkTitle => '鏈路預算';

  @override
  String get toolsLinkHint => '無線電視距、自由空間損耗與對方收到的信號';

  @override
  String get toolsLinkHorizonSection => '無線電視距';

  @override
  String get toolsLinkHeightA => '你的天線高度（m）';

  @override
  String get toolsLinkHeightB => '對方天線高度（m）';

  @override
  String get toolsLinkInvalidHeight => '高度須 ≥ 0';

  @override
  String get toolsLinkHorizonA => '你的視距';

  @override
  String get toolsLinkHorizonB => '對方的視距';

  @override
  String get toolsLinkLineOfSight => '視距通聯距離';

  @override
  String get toolsLinkPathSection => '路徑';

  @override
  String get toolsLinkPower => '發射功率（W）';

  @override
  String get toolsLinkTxLoss => '饋線損耗（dB）';

  @override
  String get toolsLinkTxGain => '你的天線增益（dBi）';

  @override
  String get toolsLinkRxGain => '對方天線增益（dBi）';

  @override
  String get toolsLinkFrequency => '頻率（MHz）';

  @override
  String get toolsLinkDistance => '距離（km）';

  @override
  String get toolsLinkInvalid => '功率、頻率與距離須 > 0，饋線損耗須 ≥ 0，增益須為數字';

  @override
  String get toolsLinkEirp => 'EIRP';

  @override
  String get toolsLinkErp => 'ERP';

  @override
  String get toolsLinkPathLoss => '自由空間損耗';

  @override
  String get toolsLinkReceived => '對方收到的信號';

  @override
  String get toolsLinkReceivedVoltage => '對方端電壓（50 Ω）';

  @override
  String get toolsLinkSMeter => 'S 表';

  @override
  String get toolsLinkBeyondHorizon => '超出了這兩個天線高度的無線電視距';

  @override
  String get toolsLinkNote => '均為自由空間數值；地形、建築、樹木與地面都會增加損耗，請當作最好情況。ERP 相對於偶極天線，EIRP 相對於全向點源，二者相差 2.15 dB。';

  @override
  String get toolsCircuitTitle => '射頻電路';

  @override
  String get toolsCircuitHint => 'LC 諧振與電抗、衰減器、阻抗匹配衰減網路';

  @override
  String get toolsCircuitResonanceSection => '諧振迴路';

  @override
  String get toolsCircuitFrequency => '頻率（MHz）';

  @override
  String get toolsCircuitInductance => '電感（µH）';

  @override
  String get toolsCircuitCapacitance => '電容（pF）';

  @override
  String get toolsCircuitInductanceResult => '電感';

  @override
  String get toolsCircuitCapacitanceResult => '電容';

  @override
  String get toolsCircuitResonanceHelp => '任填兩項，自動算出第三項。';

  @override
  String get toolsCircuitInvalid => '數值須 > 0';

  @override
  String get toolsCircuitResonantFrequency => '諧振頻率';

  @override
  String toolsCircuitInductiveReactanceAt(String frequency) {
    return '$frequency 下的感抗';
  }

  @override
  String toolsCircuitCapacitiveReactanceAt(String frequency) {
    return '$frequency 下的容抗';
  }

  @override
  String get toolsCircuitAttenuatorSection => '衰減器';

  @override
  String get toolsCircuitAttenuation => '衰減量（dB）';

  @override
  String get toolsCircuitImpedance => '阻抗（Ω）';

  @override
  String get toolsCircuitPiSeries => 'π 型：串聯電阻';

  @override
  String get toolsCircuitPiShunt => 'π 型：兩端對地電阻';

  @override
  String get toolsCircuitTeeSeries => 'T 型：兩端串聯電阻';

  @override
  String get toolsCircuitTeeShunt => 'T 型：對地電阻';

  @override
  String get toolsCircuitPadSection => '最小損耗匹配網路';

  @override
  String get toolsCircuitPadHigh => '較高阻抗（Ω）';

  @override
  String get toolsCircuitPadLow => '較低阻抗（Ω）';

  @override
  String get toolsCircuitPadInvalid => '兩個阻抗須 > 0 且不相等';

  @override
  String get toolsCircuitPadSeries => '串聯電阻（高阻抗側）';

  @override
  String get toolsCircuitPadShunt => '並聯電阻（低阻抗側）';

  @override
  String get toolsCircuitPadLoss => '損耗';

  @override
  String get toolsCircuitNote => '電阻值為精確計算值，請選最接近的標稱值並用錶測量。該網路是純電阻匹配兩種阻抗時損耗最小的方案，75 Ω 到 50 Ω 為 5.7 dB。';

  @override
  String get toolsMatchTitle => 'L 型匹配網路';

  @override
  String get toolsMatchHint => '把天線匹配到饋線所需的電感與電容值';

  @override
  String get toolsMatchFrequency => '頻率（MHz）';

  @override
  String get toolsMatchResistance => '天線電阻 R（Ω）';

  @override
  String get toolsMatchReactance => '天線電抗 X（Ω）';

  @override
  String get toolsMatchReference => '饋線阻抗 Z₀（Ω）';

  @override
  String get toolsMatchInvalid => '頻率、電阻與饋線阻抗須 > 0，電抗須為數字';

  @override
  String get toolsMatchSwrBefore => '匹配前駐波比';

  @override
  String get toolsMatchAlreadyMatched => '已匹配，無需網路。';

  @override
  String toolsMatchSolution(int index, String kind) {
    return '方案 $index · $kind';
  }

  @override
  String get toolsMatchLowPass => '低通';

  @override
  String get toolsMatchHighPass => '高通';

  @override
  String get toolsMatchSeriesAtAntenna => '與天線串聯';

  @override
  String get toolsMatchSeriesAtRadio => '與電台串聯';

  @override
  String get toolsMatchShuntAcrossAntenna => '並聯在天線端';

  @override
  String get toolsMatchShuntAcrossRadio => '並聯在電台端';

  @override
  String get toolsMatchQ => '有載 Q 值';

  @override
  String get toolsMatchNoElement => '此處無需元件';

  @override
  String get toolsMatchNote => '假定元件無損耗。「串聯」接在兩側之間，「並聯」接在線與地之間。低通形式還能抑制諧波，高通形式元件往往更小。';

  @override
  String get learnReceiveTitle => '聽抄';

  @override
  String get learnListen => '正在播放';

  @override
  String get learnReady => '就緒';

  @override
  String get learnReplay => '重放';

  @override
  String get learnAnswerHint => '輸入你聽到的內容';

  @override
  String get learnSubmit => '核對';

  @override
  String get learnNext => '下一個';

  @override
  String get learnFinish => '結束';

  @override
  String get learnDone => '完成';

  @override
  String get learnBackspace => '刪除';

  @override
  String get learnSpace => '空格';

  @override
  String get learnSent => '發出';

  @override
  String get learnYourCopy => '你的抄收';

  @override
  String get learnRoundPerfect => '全部抄對！';

  @override
  String get learnSessionSummary => '練習小結';

  @override
  String get learnLessonPassed => '本課通過';

  @override
  String get learnLessonNotPassed => '繼續加油：正確率達 90% 即可解鎖下一個字元';

  @override
  String get learnWeakChars => '需要加強';

  @override
  String get learnConfusions => '易混淆';

  @override
  String get learnNoFeedbackWarning => '聲音、閃光和振動都已關閉 - 將改用螢幕閃爍提示。';

  @override
  String get learnStraightKeyLabel => '電鍵';

  @override
  String get learnDitLabel => '點';

  @override
  String get learnDahLabel => '劃';

  @override
  String get learnSettingsTitle => '訓練設定';

  @override
  String get learnCharacterSpeed => '字元速度';

  @override
  String get learnFarnsworth => 'Farnsworth 間距';

  @override
  String get learnFarnsworthHelp => '字元保持高速；字元之間的間隔拉長到這個速度。';

  @override
  String get learnEffectiveSpeed => '有效速度';

  @override
  String get learnTone => '音調';

  @override
  String get learnPlaySample => '播放示例';

  @override
  String get learnSessionLength => '練習長度';

  @override
  String get learnFeedback => '回饋';

  @override
  String get learnSound => '聲音';

  @override
  String get learnFlash => '螢幕閃光';

  @override
  String get learnHaptic => '振動';

  @override
  String get referenceReferenceTitle => '摩斯電碼手冊';

  @override
  String get referenceTranslatorTitle => '翻譯器';

  @override
  String get referencePlay => '播放';

  @override
  String get referenceStop => '停止';

  @override
  String get referenceClear => '清空';

  @override
  String get referenceClose => '關閉';

  @override
  String get referenceEmptyOutput => '—';

  @override
  String get referenceSearchHint => '搜尋字元、規程符號、Q 簡語…';

  @override
  String get referenceClearSearch => '清除搜尋';

  @override
  String get referenceNoResults => '沒有匹配的結果。';

  @override
  String get referenceCategories => '全部分類';

  @override
  String get referenceSectionAlphabet => '字母與數字';

  @override
  String get referenceSectionPunctuation => '標點';

  @override
  String get referenceSectionProsigns => '規程符號（Prosign）';

  @override
  String get referenceSectionQCodes => 'Q 簡語';

  @override
  String get referenceSectionAbbreviations => 'CW 縮寫';

  @override
  String get referenceSectionKoch => 'Koch 順序';

  @override
  String get referenceAlphabetHint => '選取卡片即可試聽字元並查看可用的記憶口訣。';

  @override
  String get referenceKochHint => 'Koch 法引入字元的順序（LCWO 序列）。從 K 和 M 開始；抄收正確率達 90% 時再加一個字元。';

  @override
  String get referenceMnemonicTitle => '記憶口訣';

  @override
  String get referenceMeaningLabel => '含義';

  @override
  String get referencePlaybackSettings => '播放設定';

  @override
  String get referenceCharacterSpeed => '字元速度';

  @override
  String get referenceFarnsworth => 'Farnsworth 間距';

  @override
  String get referenceFarnsworthHelp => '字元保持全速；間隔拉長到有效速度。';

  @override
  String get referenceEffectiveSpeed => '有效速度';

  @override
  String get referenceTone => '音調';

  @override
  String get referenceModeTextToMorse => '文字 → 摩斯';

  @override
  String get referenceModeMorseToText => '摩斯 → 文字';

  @override
  String get referenceModeKey => '拍發';

  @override
  String get referenceTextInputLabel => '文字';

  @override
  String get referenceTextInputHint => '輸入要編碼的文字…';

  @override
  String get referencePatternOutputLabel => '摩斯';

  @override
  String get referenceCopyPattern => '複製電碼';

  @override
  String get referencePatternCopied => '電碼已複製';

  @override
  String get referencePatternInputLabel => '摩斯';

  @override
  String get referencePatternInputHint => '輸入 . 和 -，字母間用空格，單字間用 /';

  @override
  String get referenceTextOutputLabel => '文字';

  @override
  String get referenceCopyText => '複製文字';

  @override
  String get referenceTextCopied => '文字已複製';

  @override
  String get referenceUnknownPatternHelp => '沒有對應字元的電碼顯示為 <電碼>。';

  @override
  String get referenceKeypadDit => '點';

  @override
  String get referenceKeypadDah => '劃';

  @override
  String get referenceKeypadCharGap => '字母間隔';

  @override
  String get referenceKeypadWordGap => '單字間隔';

  @override
  String get referenceKeypadBackspace => '退格';

  @override
  String get referenceKeyHint => '按住電鍵傳送。使用鍵盤時按住空格。';

  @override
  String get referenceKeyLabel => '電鍵';

  @override
  String get referenceKeyDecodedLabel => '譯碼';

  @override
  String get referenceKeyPendingLabel => '鍵控中';

  @override
  String get listenTitle => '收聽';

  @override
  String get listenStart => '開始';

  @override
  String get listenStop => '停止';

  @override
  String get listenStarting => '正在啟動麥克風…';

  @override
  String get listenClear => '清空文字';

  @override
  String get listenCopy => '複製文字';

  @override
  String get listenCopied => '已複製解碼文字';

  @override
  String get listenSettings => '收聽設定';

  @override
  String get listenDecoded => '即時解碼';

  @override
  String get listenEmptyHint => '把麥克風對準摩斯電碼音，解碼文字會顯示在這裡。';

  @override
  String get listenIdleHint => '點選「開始」以收聽摩斯電碼音。';

  @override
  String get listenNotListening => '未在收聽';

  @override
  String get listenPending => '接收中';

  @override
  String get listenSpeed => '速度';

  @override
  String get listenSpeedUnknown => '-- WPM';

  @override
  String get listenLevel => '信號';

  @override
  String get listenToneOn => '有音';

  @override
  String get listenTone => '音調頻率';

  @override
  String get listenToneLocked => '已鎖定音調';

  @override
  String get listenToneSearching => '搜尋中';

  @override
  String get listenToneManual => '手動';

  @override
  String get listenAutoTune => '自動調諧';

  @override
  String get listenAutoTuneHelp => '追蹤 400–1000 Hz 之間最強的音調；拖動滑桿可改為手動調諧。';

  @override
  String get listenRetune => '自動';

  @override
  String get listenBlockSize => '分析區塊長度';

  @override
  String get listenBlockSizeHelp => '區塊越小，點劃邊緣定位越精確，但更容易受雜訊影響。256 個取樣（5.3 ms）適合 5–40 WPM。';

  @override
  String get listenMinElement => '最短元素';

  @override
  String get listenMinElementHelp => '短於此時長的音與間隔會視為雜訊或斷續而忽略。';

  @override
  String get listenPermissionDenied => '麥克風權限被拒絕。請在系統設定中允許後重試。';

  @override
  String get listenPermissionRetry => '重試';

  @override
  String get listenStartFailed => '無法啟動麥克風。';

  @override
  String get listenNoInput => '未找到麥克風。請連線後重試。';

  @override
  String get listenStreamFailed => '麥克風意外中斷，請重試。';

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
    return '$samples 個取樣（$ms ms）';
  }

  @override
  String listenMsValue(int ms) {
    return '$ms ms';
  }

  @override
  String get listenStoppedInBackground => '應用程式進入背景，已停止收聽。';

  @override
  String get notificationOpen => '開啟';

  @override
  String get notificationChannelMessages => '訊息';

  @override
  String get notificationChannelMessagesDescription => '來自好友和群組的新摩斯電碼訊息';

  @override
  String get notificationChannelFriendRequests => '好友請求';

  @override
  String get notificationChannelFriendRequestsDescription => '有人想新增你為好友';

  @override
  String get notificationChannelGroupInvites => '群組邀請';

  @override
  String get notificationChannelGroupInvitesDescription => '好友邀請你加入群組';

  @override
  String get notificationNewMessage => '新訊息';

  @override
  String get notificationFriendRequestTitle => '新的好友請求';

  @override
  String get accountNewPasswordRequired => '請輸入新密碼';

  @override
  String get accountToxIdQrSemantics => 'Tox ID QR 碼';

  @override
  String get accountBackupSaveDialogTitle => '儲存 DitMesh 備份';

  @override
  String get accountBackupShareSubject => 'DitMesh 身分備份';

  @override
  String get accountBackupChooseDialogTitle => '選擇 DitMesh 備份';

  @override
  String notificationNewMessages(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 條新訊息',
    );
    return '$_temp0';
  }

  @override
  String notificationFriendRequestFrom(String name) {
    return '來自 $name 的好友請求';
  }

  @override
  String notificationFriendRequestBody(String name, String message) {
    return '$name：$message';
  }

  @override
  String notificationGroupInviteTitle(String group) {
    return '邀請加入 $group';
  }

  @override
  String notificationGroupInviteBody(String name) {
    return '$name 邀請你加入';
  }

  @override
  String desktopTrayShow(String app) {
    return '顯示 $app';
  }

  @override
  String desktopTrayHide(String app) {
    return '隱藏 $app';
  }

  @override
  String get desktopTraySoundOn => '聲音已開';

  @override
  String get desktopTraySoundOff => '聲音已關';

  @override
  String desktopTrayQuit(String app) {
    return '離開 $app';
  }

  @override
  String desktopTrayTooltipUnread(String app, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 條未讀',
    );
    return '$app — $_temp0';
  }

  @override
  String desktopWindowTitleUnread(String badge, String app) {
    return '($badge) $app';
  }

  @override
  String get listenStateOn => '開';

  @override
  String get listenStateOff => '關';

  @override
  String chatBytesLeftCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '剩餘 $count 位元組',
    );
    return '$_temp0';
  }

  @override
  String chatMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 位成員',
    );
    return '$_temp0';
  }

  @override
  String chatFriendsCount(int count) {
    return '好友（$count）';
  }

  @override
  String chatFriendRequestsCount(int count) {
    return '好友請求（$count）';
  }

  @override
  String chatGroupInvitesCount(int count) {
    return '群組邀請（$count）';
  }

  @override
  String chatMembersTitleCount(int count) {
    return '成員 · $count';
  }

  @override
  String chatInvitedByName(String name) {
    return '邀請人：$name';
  }

  @override
  String chatMemberSelf(String name) {
    return '$name（你）';
  }

  @override
  String chatSliderValue(String label, int value, String unit) {
    return '$label：$value $unit';
  }

  @override
  String referenceTelegraphCodes(String codes) {
    return '中文電碼：$codes';
  }

  @override
  String get referenceTelegraphMainland => '大陸（1983）';

  @override
  String get referenceTelegraphTaiwan => '臺灣 / 香港';

  @override
  String get referenceTelegraphNone => '本電碼本無此字';

  @override
  String get appearanceTitle => '外觀';

  @override
  String get appearanceStyles => '界面風格';

  @override
  String get appearanceChoose => '選擇風格，預覽後套用';

  @override
  String get appearanceMode => '明暗模式';

  @override
  String get appearancePreview => '效果預覽';

  @override
  String get appearanceApply => '套用風格';

  @override
  String get appearanceRestore => '還原預設';

  @override
  String get appearanceApplied => '外觀已儲存';

  @override
  String get appearanceSaveFailed => '無法儲存外觀，請重試。';

  @override
  String get appearanceClassic => '黃銅手冊';

  @override
  String get appearanceWhite => '純白簡約';

  @override
  String get appearanceRadio => '夜航電台';

  @override
  String get appearanceCartoon => '清新卡通';

  @override
  String get appearanceLight => '淺色';

  @override
  String get appearanceDark => '深色';

  @override
  String get appearanceSubtitle => '五種風格，支援淺色與深色';

  @override
  String get chatHistoryConversationHideFailed => '本機歷史已清除，但無法隱藏這段對話。';

  @override
  String get chatHistorySendPending => '請等待目前操作完成，或取消待傳送的訊息，然後重試。';

  @override
  String get chatClearHistoryBody => '刪除當前對話在本機儲存的歷史紀錄？其他裝置上的副本不受影響。此操作無法撤銷。';

  @override
  String get chatLoadEarlier => '載入更早訊息';

  @override
  String get chatHistoryLoadFailed => '更早訊息載入失敗，點選重試。';

  @override
  String get chatRetryHistory => '重試';

  @override
  String chatNewMessages(int count) {
    return '$count 條新訊息';
  }

  @override
  String get chatSelfMe => '我';

  @override
  String get chatSelfLocalOnly => '僅儲存在本機';

  @override
  String get chatSelfContactSubtitle => '草稿、練習與備忘 · 不會傳送';

  @override
  String get learnLeaveDrillTitle => '退出本次練習？';

  @override
  String get learnLeaveDrillBody => '本次練習已完成的輪次不會被儲存。';

  @override
  String get learnLeaveDrillConfirm => '退出';

  @override
  String get chatScanQrPermissionDenied => 'DitMesh 需要相機權限才能掃描 QR 碼，請在系統設定中允許。';

  @override
  String get chatScanQrCameraUnavailable => '此裝置的相機無法使用。';

  @override
  String get learnReplayAssistedNote => '已重播：本次練習計入練習量，但不會解鎖課程或更新複習。';

  @override
  String get messageStatusCancelled => '已取消——未發送';

  @override
  String get chatMessageLearnActions => '訊息操作';

  @override
  String get chatPracticeMessage => '練習抄收這則訊息';

  @override
  String get chatListenOnly => '純聽訓練';

  @override
  String get chatListenOnlyHidden => '純聽模式：點播放收聽';

  @override
  String get chatPracticeTitle => '抄收練習';

  @override
  String chatPracticeUnsupported(String chars) {
    return '這則訊息包含無法用摩斯碼拍發的字元：$chars。練習時會略過它們。';
  }

  @override
  String chatPracticeTrainableCount(int count) {
    return '可練習 $count 個字元。';
  }

  @override
  String get chatPracticeNothingTrainable => '這則訊息中沒有可用摩斯碼練習的內容。';

  @override
  String get chatPracticeConfirm => '練習其餘部分';

  @override
  String get chatPracticeHint => '提示';

  @override
  String chatPracticeHintShown(String symbols) {
    return '提示：$symbols …';
  }

  @override
  String get chatPracticeAssisted => '已使用輔助：計入練習量，但不用於複習或速度建議。';

  @override
  String chatPracticeErrors(int wrong, int missed, int extra) {
    return '$wrong 個錯誤 · $missed 個遺漏 · $extra 個多餘';
  }

  @override
  String chatPracticeErrorsAction(String symbols) {
    return '練習出錯字元：$symbols';
  }

  @override
  String get chatSearchMessages => '搜尋訊息';

  @override
  String get chatSearchHint => '在此對話中搜尋';

  @override
  String get chatSearchAnyone => '所有發言者';

  @override
  String get chatSearchMe => '我';

  @override
  String get chatSearchThem => '對方';

  @override
  String get chatSearchAnyDate => '任何日期';

  @override
  String chatSearchDateRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get chatSearchBookmarked => '已收藏';

  @override
  String get chatSearchNoResults => '沒有符合的訊息。';

  @override
  String get chatSearchMore => '載入更多';

  @override
  String get chatAddBookmark => '收藏';

  @override
  String get chatRemoveBookmark => '取消收藏';

  @override
  String get chatBookmarked => '已收藏';

  @override
  String get chatBookmarkFailed => '無法儲存收藏。';

  @override
  String get chatRetrySend => '重新傳送';

  @override
  String get chatCancelSend => '取消傳送';

  @override
  String get chatRetryQueued => '已重新排入佇列，聯絡人上線後傳送。';

  @override
  String get chatSendCancelled => '已取消，訊息未傳送。';

  @override
  String get chatRetryNotNeeded => '這則訊息已不是失敗狀態，無需重試。';

  @override
  String get chatCancelTooLate => '無法取消：訊息已交給網路，可能會送達。';

  @override
  String get chatSendControlUnavailable => '此訊息不支援此操作。';

  @override
  String get chatSendControlFailed => '操作未完成，訊息保持原狀態，請重試。';

  @override
  String get workbenchTitle => '錄音工作台';

  @override
  String get workbenchOpen => '錄音';

  @override
  String get workbenchImport => '匯入錄音';

  @override
  String get workbenchEmpty => '匯入 WAV 錄音，即可循環播放、解碼並自己抄收。不需要麥克風。';

  @override
  String get workbenchFormats => 'WAV，16 位元 PCM，單聲道或立體聲，8/16/44.1/48 kHz；最大 50 MB、20 分鐘。';

  @override
  String get workbenchBackupNote => '錄音儲存在本裝置上，除非匯出備份時選擇包含，否則不會進入身分備份。已儲存選段的標題、備註和位置一律會備份。';

  @override
  String workbenchInfo(String rate, String channels, String duration) {
    return '$rate kHz · $channels · $duration';
  }

  @override
  String get workbenchMono => '單聲道';

  @override
  String get workbenchStereo => '立體聲';

  @override
  String get workbenchTruncated => '檔案提前結束，只使用已有的音訊。';

  @override
  String get workbenchErrorNotWav => '這不是 WAV 檔案。';

  @override
  String get workbenchErrorFormat => '目前只支援 16 位元 PCM WAV（不支援 MP3、AAC 或浮點 WAV）。';

  @override
  String get workbenchErrorChannels => '只支援單聲道或立體聲錄音。';

  @override
  String get workbenchErrorRate => '不支援該取樣率。請使用 8、16、44.1 或 48 kHz。';

  @override
  String get workbenchErrorDamaged => '檔案已損毀或不完整。';

  @override
  String get workbenchErrorTooLarge => '檔案超過 50 MB。';

  @override
  String get workbenchErrorTooLong => '錄音超過 20 分鐘。';

  @override
  String get workbenchErrorIo => '無法讀取該檔案。';

  @override
  String get workbenchErrorMissing => '錄音檔案不見了。';

  @override
  String get workbenchStart => '開始（秒）';

  @override
  String get workbenchEnd => '結束（秒）';

  @override
  String get workbenchSelectAll => '全選';

  @override
  String get workbenchPlay => '播放所選片段';

  @override
  String get workbenchStop => '停止';

  @override
  String get workbenchLoop => '循環';

  @override
  String get workbenchPlayLimit => '較長的片段只播放前 5 分鐘。';

  @override
  String get workbenchAutoTune => '自動尋找音調';

  @override
  String workbenchManualTone(int hz) {
    return '音調：$hz Hz';
  }

  @override
  String get workbenchDecode => '解碼所選片段';

  @override
  String get workbenchCancel => '取消';

  @override
  String workbenchDecoding(int percent) {
    return '正在解碼……$percent%';
  }

  @override
  String workbenchResultStats(int hz, int wpm) {
    return '音調 $hz Hz · 約 $wpm WPM';
  }

  @override
  String get workbenchToneNotLocked => '沒有找到穩定的音調，請嘗試手動調諧。';

  @override
  String get workbenchNoText => '該片段沒有解出內容。';

  @override
  String workbenchUnknown(String patterns) {
    return '無法識別的碼型：$patterns';
  }

  @override
  String get workbenchEdgeCut => '片段邊緣的字元被截斷，可能不準確。';

  @override
  String get workbenchToneNote => '鎖定音調不代表結果可信，請用耳朵核對文字。';

  @override
  String get workbenchModeDecoder => '解碼器';

  @override
  String get workbenchModeCopy => '我自己抄收';

  @override
  String get workbenchDecoderHidden => '抄收時解碼文字會隱藏。';

  @override
  String get workbenchShowDecoder => '顯示解碼文字';

  @override
  String get workbenchReference => '參考答案（選填）';

  @override
  String get workbenchReferenceHelp => '貼上實際發送的文字；否則會與解碼結果比較。';

  @override
  String get workbenchAgainstDecoder => '已與解碼結果比較，而解碼結果本身也可能有誤。';

  @override
  String get workbenchSave => '儲存片段';

  @override
  String get workbenchSaveTitle => '標題';

  @override
  String get workbenchSaveNote => '備註';

  @override
  String get workbenchSaved => '片段已儲存';

  @override
  String get workbenchSaveFailed => '無法儲存片段。';

  @override
  String get workbenchLibrary => '已儲存的片段';

  @override
  String get workbenchLibraryEmpty => '還沒有儲存的片段。';

  @override
  String get workbenchMissing => '錄音檔案不見了——請重新選擇檔案或刪除此項。';

  @override
  String get workbenchRelink => '重新選擇檔案';

  @override
  String get workbenchDelete => '刪除';

  @override
  String get guestTryLearning => '先試試學習';

  @override
  String get guestBanner => '訪客學習：進度儲存在本裝置。聊天需要身分。';

  @override
  String get guestGetIdentity => '設定身分';

  @override
  String get guestIdentityTitle => '需要身分';

  @override
  String get guestIdentityBody => '透過 Tox 聊天需要你自己的身分。可以新建、從備份還原，或解鎖本裝置上的身分。新建身分時，訪客學習進度會自動轉移過去。';

  @override
  String get guestClearData => '清除訪客學習資料';

  @override
  String get guestClearDataBody => '刪除你在本裝置以訪客身分產生的進度、計畫和素材。不影響任何身分。';

  @override
  String get guestClearConfirm => '清除';

  @override
  String get guestCleared => '已清除訪客學習資料。';

  @override
  String get guestClearFailed => '無法清除訪客資料。';

  @override
  String get guestMigrationFailed => '身分已就緒，但訪客學習進度尚未轉移，資料仍安全儲存在本裝置。';

  @override
  String get guestChoiceBody => '你還有訪客學習進度。目前使用的是還原身分的進度，沒有合併任何內容。';

  @override
  String get guestChoiceKeep => '保留還原的進度';

  @override
  String get guestChoiceUseGuest => '改用訪客進度';

  @override
  String get chatJumpToLatest => '最新訊息';

  @override
  String get chatMessageGone => '該訊息已不在此對話中。';

  @override
  String get chatListenOnlyPreview => '新訊息——請收聽抄收';

  @override
  String get accountBackupMediaTitle => '包含已儲存的錄音嗎？';

  @override
  String accountBackupMediaBody(int count, String size) {
    return '已儲存 $count 段錄音（$size MB）。標題、備註和位置一律在備份中；音訊僅在你選擇包含時才會加入。';
  }

  @override
  String accountBackupMediaTooLarge(String size) {
    return '已儲存的錄音（$size MB）太大，無法放入備份；只會包含標題、備註和位置。';
  }

  @override
  String get accountBackupMediaInclude => '包含錄音';

  @override
  String get accountBackupMediaSkip => '不含錄音';

  @override
  String get diagTitle => '連線診斷';

  @override
  String get diagScopeIdentity => '目前身分的所有對話';

  @override
  String get diagScopeConversation => '僅目前對話';

  @override
  String get diagOpenSubtitle => '訊息為何在等待，以及如何重新連線';

  @override
  String get diagBannerDetails => '詳情';

  @override
  String get diagSummaryNoIdentity => '尚未開啟身分，沒有可檢查的連線。';

  @override
  String get diagSummaryOnlinePeerOnline => '你已連線到 Tox 網路，且該聯絡人在線。訊息會直接送達對方。';

  @override
  String get diagSummaryOnlinePeerOffline => '你已連線，但該聯絡人離線。訊息會留在本機的待發佇列中，對方上線後自動傳送。';

  @override
  String get diagSummaryOnline => '你已連線到 Tox 網路。';

  @override
  String get diagSummaryConnecting => '正在連線 Tox 網路。應用程式啟動或網路切換後可能需要一分鐘左右。';

  @override
  String get diagSummaryOffline => '你未連線到 Tox 網路。連線恢復前無法收發任何訊息。';

  @override
  String get diagLocalLabel => '本機連線';

  @override
  String diagSinceChanged(String time) {
    return '自 $time 起';
  }

  @override
  String diagSinceFirst(String time) {
    return '自 $time 起觀察到';
  }

  @override
  String diagSinceResumed(String time) {
    return '自 $time 回到應用程式後觀察到';
  }

  @override
  String get diagLastOnlineLabel => '最近一次觀察到的連線';

  @override
  String get diagLastOnlineNow => '目前已連線';

  @override
  String get diagLastOnlineNone => '尚未觀察到連線。';

  @override
  String get diagLastOnlineHint => '這是本機最後一次觀察到自身連線的時間，並非訊息送達對方的時間。';

  @override
  String get diagPeerLabel => '聯絡人';

  @override
  String get diagUnknown => '未知';

  @override
  String get diagPeerUnknownHint => '只有在你已連線時才能看到聯絡人是否在線。';

  @override
  String get diagPeerGroupHint => '群組成員是否在線請查看成員列表。';

  @override
  String get diagPendingLabel => '待傳送';

  @override
  String get diagPendingNone => '沒有待傳訊息';

  @override
  String diagPendingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則訊息',
    );
    return '$_temp0';
  }

  @override
  String diagPendingOldest(String time) {
    return '最早一則排隊於 $time';
  }

  @override
  String get diagPendingUnknown => '聊天連線後才能得知';

  @override
  String get diagPendingHint => '排隊的訊息保存在本機，對方可達時會自動傳送。診斷頁面不會捨棄或重送它們。';

  @override
  String get diagReconnect => '重新連線本機';

  @override
  String get diagReconnecting => '正在重新連線…';

  @override
  String diagReconnectFailed(String reason) {
    return '重新連線失敗：$reason';
  }

  @override
  String get diagReconnectNote => '重新連線會重新發起連線嘗試。上線仍可能需要一段時間，屆時本頁會自動更新。';

  @override
  String get diagAboutTitle => 'DitMesh 如何連線';

  @override
  String get diagAboutBody => '裝置透過 Tox 點對點傳送訊息，無中央訊息伺服器。公共引導節點協助裝置加入 Tox 網路。訊息送達需要雙方上線。手機可能暫停背景 App，回到 DitMesh 時會重新連線。';

  @override
  String get diagDetailsTitle => '技術詳情';

  @override
  String get diagDetailIdentity => '身分';

  @override
  String get diagDetailStatus => '狀態';

  @override
  String get diagDetailObserved => '觀察時間';

  @override
  String get diagDetailQueued => '佇列項目';

  @override
  String get diagDetailError => '最近錯誤代碼';

  @override
  String get backupXTitle => '加密備份';

  @override
  String get backupXIntro => '選擇要帶到其他裝置的內容。整個檔案都會用你在此設定的通關密語加密。';

  @override
  String get backupXCategoryIdentity => '身分與 Tox 設定檔';

  @override
  String get backupXCategoryTraining => '訓練進度與素材';

  @override
  String get backupXCategoryChat => '聊天紀錄（含給自己的筆記）';

  @override
  String get backupXCategoryMeta => '草稿、置頂與書籤';

  @override
  String get backupXCategoryPrefs => '應用程式偏好設定';

  @override
  String get backupXPrefsHint => '播放、通知、外觀與語言。不含視窗位置與按鍵綁定。';

  @override
  String get backupXCategoryMedia => '已儲存的錄音';

  @override
  String get backupXMediaHint => '預設不包含：錄音可能很大。不包含時只帶走標題與備註。';

  @override
  String get backupXCategoryPending => '未傳送的訊息';

  @override
  String get backupXPendingHint => '還原後僅供查看，絕不會自動傳送。';

  @override
  String get backupXRequired => '必選';

  @override
  String backupXSizeLine(int count, String size) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 項',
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
    return '太大，無法包含（$size）';
  }

  @override
  String backupXUnconfirmedNote(int count) {
    return '聊天記錄備份不包含仍在佇列中且送達狀態未確認的訊息（$count 則）。';
  }

  @override
  String backupXInvitesNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個等待離線好友的群組邀請不會被帶走。',
    );
    return '$_temp0';
  }

  @override
  String get backupXIdentityPasswordNote => '請一併保管好原本的身分密碼。還原此身分時，需要輸入原本的身分密碼及備份通關密語。';

  @override
  String backupXTotal(String size) {
    return '總計約 $size';
  }

  @override
  String get backupXPassphrase => '備份通關密語';

  @override
  String get backupXPassphraseConfirm => '再次輸入通關密語';

  @override
  String get backupXPassphraseHint => '至少 8 個字元。它與身分密碼相互獨立，且無法找回。';

  @override
  String get backupXPassphraseTooShort => '請至少使用 8 個字元';

  @override
  String get backupXPassphraseMismatch => '兩次輸入的通關密語不一致';

  @override
  String get backupXExport => '建立加密備份';

  @override
  String get backupXExporting => '正在建立備份…';

  @override
  String get backupXMigrationNote => '換裝置時，請先在舊裝置上關閉正在使用此身分的 DitMesh，再在新裝置點選「確認還原」或「取代並還原」。還原成功後，新裝置會嘗試連線。';

  @override
  String get backupXBusy => '備份過程中資料持續變化，請重試。';

  @override
  String get backupXTooLarge => '備份太大。請去掉錄音後重試。';

  @override
  String get restoreXWrongPassphrase => '通關密語錯誤，或檔案已被修改、不完整。';

  @override
  String get restoreXUnsupported => '此備份由更新版本的 DitMesh 建立。';

  @override
  String get restoreXCheck => '開啟備份';

  @override
  String get restoreXPreviewTitle => '備份內容';

  @override
  String restoreXCreated(String date) {
    return '建立於 $date';
  }

  @override
  String get restoreXIncluded => '包含';

  @override
  String get restoreXExcluded => '不在此備份中';

  @override
  String restoreXPendingIncluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 則未傳送的訊息將還原供你查看，不會自動傳送。',
    );
    return '$_temp0';
  }

  @override
  String restoreXPendingExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '製作此備份時有 $count 則訊息待傳，但這些記錄不在此備份中。',
    );
    return '$_temp0';
  }

  @override
  String get restoreXIdentityPassword => '身分密碼';

  @override
  String get restoreXIdentityPasswordNote => '此備份中的身分另設有密碼，請一併輸入。';

  @override
  String get restoreXConfirmTitle => '取代本機上的身分？';

  @override
  String get restoreXConfirmBody => '備份將取代本機身分和資料。點選「取代並還原」前，請先關閉舊裝置上正在使用此身分的 DitMesh。還原成功後，本機會嘗試連線。';

  @override
  String get restoreXConfirm => '取代並還原';

  @override
  String get restoreXReportTitle => '還原完成';

  @override
  String get restoreXReportRestored => '已還原';

  @override
  String get restoreXReportNotIncluded => '未還原';

  @override
  String get restoreXReportPrefsFailed => '偏好設定未能套用，已保留原有設定。';

  @override
  String restoreXReportPendingReview(int count) {
    return '已從備份帶回 $count 則未傳送訊息。請開啟下方的檢閱入口。';
  }

  @override
  String restoreXReportPendingNotResumed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '製作此備份時有 $count 則訊息待傳，但備份未包含這些記錄。重新拍發前，請先在舊裝置上確認是否已傳送。',
    );
    return '$_temp0';
  }

  @override
  String restoreXReportInvites(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 個排隊中的群組邀請未重新傳送。',
    );
    return '$_temp0';
  }

  @override
  String get restoreXReportStopOld => '如果舊裝置上的 DitMesh 仍在使用此身分，請立即關閉舊裝置上的 DitMesh。';

  @override
  String get restoreXReportDone => '完成';

  @override
  String pendingReviewBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '來自舊裝置的 $count 則未傳送訊息',
    );
    return '$_temp0';
  }

  @override
  String get pendingReviewTitle => '未傳送的訊息';

  @override
  String get pendingReviewBody => '製作備份時，這些訊息仍在舊裝置上排隊。本機只還原供核對的副本，不會自動傳送。重新拍發前，請確認舊裝置是否已傳送。';

  @override
  String pendingReviewQueuedAt(String time) {
    return '於 $time 在舊裝置上排隊';
  }

  @override
  String get pendingReviewDismiss => '忽略';

  @override
  String get pendingReviewDismissAll => '全部忽略';

  @override
  String get pendingReviewEmpty => '沒有需要查看的內容了。';

  @override
  String get backupXWizardInside => '整份備份以你設定的通關密語加密。身分一定包含在內，訓練及其他資料依所選類別匯出。請將檔案和通關密語儲存在本機以外的安全位置。';

  @override
  String get backupXMeSubtitle => '加密備份身分，可依需要加入聊天記錄與訓練進度。';

  @override
  String get keysTitle => '按鍵與外接電鍵';

  @override
  String get keysMeSubtitle => '按鍵綁定、雙槳與 USB 電鍵轉接器';

  @override
  String get keysIntro => '可綁定傳送系統鍵盤按鍵的裝置，包括以鍵盤方式運作的 USB 或藍牙轉接器。DitMesh 只接收按鍵事件，方案儲存的是一組鍵位。';

  @override
  String get keysStandardProfile => '標準';

  @override
  String get keysUnnamed => '未命名方案';

  @override
  String get keysEdit => '編輯';

  @override
  String get keysNewProfile => '新增方案';

  @override
  String get keysLimitations => '不直接連接專用藍牙電鍵協定、MIDI 或序列埠，也不支援設定轉接器韌體和控制電台。文件列出了已測試的轉接器。';

  @override
  String get keysEditTitle => '按鍵方案';

  @override
  String get keysName => '方案名稱';

  @override
  String get keysActionStraight => '手鍵';

  @override
  String get keysActionDit => '點槳';

  @override
  String get keysActionDah => '劃槳';

  @override
  String get keysPressKey => '請按一個鍵…';

  @override
  String get keysNone => '未設定';

  @override
  String get keysSet => '設定';

  @override
  String keysReserved(String key) {
    return '$key 已被系統或應用程式佔用，請換一個鍵。';
  }

  @override
  String keysConflict(String key, String action) {
    return '$key 已用於「$action」。';
  }

  @override
  String keysConflictSave(String keys) {
    return '每個鍵只能有一種用途：$keys 被重複綁定。';
  }

  @override
  String get keysMissing => '請設定此電鍵模式需要的鍵（自動鍵需同時設定兩隻槳）。';

  @override
  String get keysSwapPaddles => '交換雙槳（左手）';

  @override
  String get keysKeyerMode => '電鍵模式';

  @override
  String get keysIambicA => '自動鍵 A';

  @override
  String get keysIambicB => '自動鍵 B';

  @override
  String get keysAdapterKeyer => '轉接器自行產生點劃';

  @override
  String get keysAdapterKeyerHint => '適用於內建電鍵邏輯的轉接器：直接使用它計時好的按下與放開，應用程式不會再產生一遍自動鍵序列。';

  @override
  String get keysAppSidetone => '拍發時的應用程式側音';

  @override
  String get keysAppSidetoneHint => '轉接器內建側音時請關閉。不影響解碼。';

  @override
  String get keysTestTitle => '測試';

  @override
  String get keysTestNote => '僅用於測試：不會傳送，也不計入訓練。';

  @override
  String get keysTestRelease => '放開按鍵';

  @override
  String get keysAdapterActive => '正在使用轉接器內建的電鍵邏輯：槳對應的鍵按手鍵處理。';

  @override
  String keysHintCustom(String keys) {
    return '按鍵：$keys';
  }

  @override
  String get telegraphCodebook => '碼本';

  @override
  String get telegraphCodebookMainland => '大陸';

  @override
  String get telegraphCodebookTaiwan => '臺灣';

  @override
  String get telegraphInterpretAction => '按中文電碼解讀';

  @override
  String get telegraphInterpretTitle => '電碼解讀';

  @override
  String get telegraphInterpretNote => '僅在此顯示：不會修改原訊息，也不會傳送任何內容。';

  @override
  String get telegraphUnresolved => '無法解讀：沒有字對應此碼';

  @override
  String get telegraphMalformed => '不是四位數字組';

  @override
  String get telegraphNotCode => '文字，保持原樣';

  @override
  String get telegraphAmbiguous => '多個字共用此碼';

  @override
  String get groupPracticeTitle => '群組帶練';

  @override
  String get groupPracticeIntro => '帶練者照常在群聊中拍發練習內容。每位成員在此選擇練習訊息，按自己的速度抄收。答案與成績只保存在本機，不會傳送到群組。';

  @override
  String get groupPracticeNew => '新增練習';

  @override
  String get groupPracticeTitleField => '標題';

  @override
  String get groupPracticeCreate => '建立';

  @override
  String get groupPracticeInstructor => '帶練者';

  @override
  String get groupPracticeParticipant => '參與者';

  @override
  String get groupPracticeInstructorHint => '在群聊中拍發每道練習，在此新增為一輪並勾選完成；輪次請在群聊裡通知。';

  @override
  String get groupPracticeParticipantHint => '把帶練者的練習訊息新增為輪次，並在此逐一抄收。';

  @override
  String get groupPracticeLocalNote => '僅限本機：輪次、角色與成績不會與其他成員同步，錯過的訊息也不一定能送達所有人。';

  @override
  String get groupPracticeAddRound => '新增練習';

  @override
  String get groupPracticeNoMessages => '最近紀錄中沒有可新增的訊息。';

  @override
  String get groupPracticeNotConnected => '聊天連線後才能讀取群組紀錄。';

  @override
  String get groupPracticeRoundOpen => '待完成';

  @override
  String get groupPracticeRoundDone => '已完成';

  @override
  String get groupPracticeRoundUnavailable => '不可用';

  @override
  String get groupPracticeSourceGone => '該練習訊息已不在紀錄中。';

  @override
  String get groupPracticeSourceLoading => '正在尋找訊息…';

  @override
  String groupPracticeAttemptResult(int accuracy, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '抄收：$accuracy%（$count 次）',
    );
    return '$_temp0';
  }

  @override
  String get groupPracticeCopy => '抄收';

  @override
  String get groupPracticeRemoveRound => '移除本輪';

  @override
  String get groupPracticeSummary => '小結';

  @override
  String groupPracticeRoundsDone(int done, int total) {
    return '已完成 $done/$total 輪';
  }

  @override
  String groupPracticeUnavailableCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 輪不可用',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeAccuracy(int accuracy) {
    return '抄收正確率：$accuracy%';
  }

  @override
  String groupPracticeAssisted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次使用了提示',
    );
    return '$_temp0';
  }

  @override
  String groupPracticeShareHint(int done, int total, int accuracy) {
    return '如需分享，請自行在群聊中拍發成績，例如 $done/$total $accuracy%。不會自動傳送。';
  }

  @override
  String get groupPracticeComplete => '結束練習';

  @override
  String get groupPracticeDeleteTitle => '刪除這次練習？';

  @override
  String get groupPracticeDeleteBody => '本機上的輪次與成績將被刪除；訓練紀錄與群組訊息保留。';

  @override
  String get moderationBlock => '封鎖';

  @override
  String moderationBlockTitle(String name) {
    return '封鎖 $name？';
  }

  @override
  String get moderationBlockFriendBody => '對方將被移出好友，與其的對話也會被刪除。此後其訊息、好友請求和群組邀請都不會再出現在此裝置上。對方不會收到通知。';

  @override
  String get moderationBlockMemberBody => '此後其在本群組的訊息都不會再出現在此裝置上。對方不會收到通知。Tox 為每位群組成員在每個群組中使用不同的金鑰，因此僅對本群組生效。';

  @override
  String get moderationBlocked => '已封鎖';

  @override
  String get moderationUnblock => '解除封鎖';

  @override
  String get moderationUnblocked => '已解除封鎖';

  @override
  String get moderationBlockedTitle => '已封鎖的人';

  @override
  String get moderationBlockedSubtitle => '隱藏其訊息、請求和邀請';

  @override
  String get moderationBlockedEmpty => '你尚未封鎖任何人。';

  @override
  String get moderationBlockedNote => '封鎖在此裝置上生效：Tox 沒有中央伺服器，被封鎖的人仍可能嘗試聯絡你，但他們的任何內容都不會在這裡顯示。';

  @override
  String get termsGateTitle => '社群準則';

  @override
  String get termsGateIntro => 'DitMesh 透過 Tox 直接傳送訊息，無中央訊息伺服器。開始之前，請同意下列規則：';

  @override
  String get termsGateRuleZero => '零容忍：禁止騷擾、仇恨、威脅、涉及未成年人的性內容、垃圾訊息以及任何違法內容。';

  @override
  String get termsGateRuleContacts => '單聊只接收已接受的聯絡人發來的訊息。加入群組後，你會收到該群成員發在群裡的訊息，其中也可能有尚未加入的聯絡人。';

  @override
  String get termsGateRuleBlock => '可以在對話、群組成員清單、好友請求或群組邀請中封鎖任何人。';

  @override
  String get termsGateAgree => '同意並繼續';

  @override
  String get termsGateReadFull => '閱讀完整使用條款';

  @override
  String get termsGateSaveFailed => '無法儲存你的選擇，請再試一次。';

  @override
  String get aboutPrivacyPolicy => '隱私權政策';

  @override
  String get aboutTermsOfUse => '使用條款';

  @override
  String get aboutSupport => '技術支援';

  @override
  String get aboutLinkFailed => '無法開啟連結，已複製連結。';

  @override
  String get errorPeerBlocked => '你已封鎖此人。請先在「我 → 已封鎖的人」中解除封鎖。';

  @override
  String get offlineClearData => '清除學習資料';

  @override
  String get offlineClearDataBody => '刪除此裝置上的學習進度、計畫和材料。';

  @override
  String get offlineCleared => '學習資料已清除。';

  @override
  String get offlineClearFailed => '無法清除學習資料。';

  @override
  String get learnStorageUnavailable => '無法在此裝置上開啟你的訓練資料，請再試一次。';

  @override
  String get backendStartupFailedTitle => '聊天後端無法使用';

  @override
  String get backendStartupFailedBody => 'DitMesh 無法啟動 Tox 網路後端。請確認原生函式庫已安裝，然後重試。';

  @override
  String get bootstrapTitle => '網路與引導節點';

  @override
  String get bootstrapDescription => '公共引導節點協助本機加入 Tox 網路。你可以在此選擇使用的節點。';

  @override
  String get bootstrapModeAuto => '自動';

  @override
  String get bootstrapModeManual => '手動';

  @override
  String get bootstrapModeLan => 'LAN 託管';

  @override
  String get bootstrapAutoDescription => '先使用內建節點，再於背景更新官方清單。';

  @override
  String get bootstrapManualDescription => '只使用你選擇的節點，也可在此填寫區域網路節點。';

  @override
  String get bootstrapLanDescription => '在此桌面裝置上執行本地 UDP/DHT 節點，供其他區域網路裝置使用。';

  @override
  String get bootstrapCurrentNode => '已設定的引導節點';

  @override
  String get bootstrapNotTested => '尚未測試';

  @override
  String get bootstrapHost => '主機名稱或 IP 位址';

  @override
  String get bootstrapPort => 'UDP 連接埠';

  @override
  String get bootstrapPublicKey => 'DHT 公開金鑰';

  @override
  String get bootstrapTestNode => '測試節點';

  @override
  String get bootstrapSaveNode => '使用已測試節點';

  @override
  String get bootstrapChooseNode => '選擇公共節點';

  @override
  String get bootstrapReachable => '已收到 DHT 回應';

  @override
  String get bootstrapUnreachable => '未收到 DHT 回應';

  @override
  String get bootstrapInvalid => '主機、連接埠或公開金鑰無效';

  @override
  String get bootstrapUdpUnavailable => '此裝置無法進行 UDP 探測，尚未測試 TCP 連線。';

  @override
  String get bootstrapProbeUnavailable => '探測無法啟動，這不能說明節點是否可達。';

  @override
  String get bootstrapFallback => '無法載入官方清單，正在顯示內建備用節點。';

  @override
  String get bootstrapMaintainer => '維護者';

  @override
  String get bootstrapLocation => '位置';

  @override
  String get bootstrapLastPing => '最近公共檢查';

  @override
  String get bootstrapSwitchTitle => '切換引導節點';

  @override
  String get bootstrapSwitchQuestion => '使用此節點？';

  @override
  String get bootstrapNotTestedWarning => '此節點尚未在你的裝置上測試。';

  @override
  String get bootstrapFailedWarning => '此節點未回應 UDP 探測，你仍然可以選擇它。';

  @override
  String get bootstrapInconclusiveWarning => '探測沒有明確結論，尚未測試 TCP 連線。';

  @override
  String get bootstrapSwitchConfirm => '使用節點';

  @override
  String get bootstrapRefresh => '更新清單';

  @override
  String get bootstrapStartLan => '啟動 LAN 節點';

  @override
  String get bootstrapStopLan => '停止 LAN 節點';

  @override
  String get bootstrapLanStopped => 'LAN 節點已停止';

  @override
  String get bootstrapLanRunning => 'LAN 節點正在執行';

  @override
  String get bootstrapLanKeyChanges => '節點重新啟動後 DHT 公開金鑰會變更，請分享目前完整金鑰。';

  @override
  String get bootstrapLanFirewallHint => '其他裝置需要透過本地防火牆存取此 UDP 連接埠。';

  @override
  String get bootstrapCopyNode => '複製節點資訊';

  @override
  String get bootstrapShareNode => '分享節點資訊';

  @override
  String get bootstrapOperationFailed => '無法套用此網路設定。';

  @override
  String get bootstrapServiceUnavailable => '此後端無法使用網路設定。';

  @override
  String get bootstrapSource => '官方公共節點清單';

  @override
  String get bootstrapOnline => '在線';

  @override
  String get bootstrapOffline => '離線';

  @override
  String bootstrapProtocolStatus(String udp, String tcp) {
    return 'UDP：$udp · TCP：$tcp';
  }

  @override
  String get errorNotFriend => '對方已不在你的好友名單中。重新加入後才能傳送訊息。';

  @override
  String get chatAcceptWithPassword => '使用密碼接受';

  @override
  String chatGroupPasswordTitle(String name) {
    return '$name 的密碼';
  }

  @override
  String get chatGroupPasswordField => '群組密碼';

  @override
  String chatGroupJoinRefusedPassword(String name) {
    return '$name 拒絕了加入：密碼錯誤或未填寫。';
  }

  @override
  String chatGroupJoinRefusedFull(String name) {
    return '$name 拒絕了加入：群組已滿。';
  }

  @override
  String chatGroupJoinRefused(String name) {
    return '$name 拒絕了加入。';
  }

  @override
  String chatGroupReconnectRefused(String name) {
    return '$name 拒絕了重新連線。歷史紀錄已保留；請使用群組密碼重試。';
  }

  @override
  String get firstChatTitle => '第一次電碼聊天';

  @override
  String get firstChatStart => '開始體驗';

  @override
  String get firstChatDismiss => '收起引導';

  @override
  String get firstChatKeyTitle => '1. 給自己拍發 CQ';

  @override
  String get firstChatKeyBody => '用電鍵拍發 CQ：短按是點，長按是劃。解碼後的草稿保持唯讀。';

  @override
  String get firstChatSelf => '在傳給自己中試一試';

  @override
  String get firstChatListenTitle => '2. 試聽與更正';

  @override
  String get firstChatListenBody => '傳送前，點小三角圖示「試聽草稿」，用草稿旁的「刪除」修正錯誤。傳送後點訊息上的播放按鈕。給自己的訊息只保存在本機。';

  @override
  String get firstChatFriendTitle => '3. 與好友聊天';

  @override
  String get firstChatFriendBody => '開啟聯絡人，透過 QR 碼或 Tox ID 加入好友，等待對方接受邀請。';

  @override
  String get firstChatFriend => '加入好友';

  @override
  String get firstChatOnline => '雙方應用程式都保持執行且網路可達時，訊息才能送到好友。';

  @override
  String get pendingMessagesRefresh => '更新清單';

  @override
  String get pendingMessagesTitle => '待傳送與失敗訊息';

  @override
  String get pendingMessagesExplanation => '排隊訊息儲存在本機，雙方應用程式連線後繼續傳送。可取消排隊訊息，或重試已確認失敗的訊息。';

  @override
  String get pendingMessagesEmpty => '沒有待傳送或失敗訊息';

  @override
  String get deliveryDetailsTitle => '投遞詳情';

  @override
  String get deliveryLocalTitle => '已儲存到本機';

  @override
  String get deliveryLocalDetail => '這則傳給自己的訊息已儲存在本機。';

  @override
  String get deliverySentDetail => '本機已將訊息交給傳輸層，正在等待對方確認接收。';

  @override
  String get deliveryPeerTitle => '對方已接收';

  @override
  String get deliveryPeerDetail => '對方已確認接收；這不代表對方已經閱讀或收聽。';

  @override
  String get deliveryGroupTitle => '群組成員已接收';

  @override
  String get deliveryGroupDetail => '至少一名群組成員已確認接收，其他成員仍可能離線。';

  @override
  String get deliveryLocalOffline => '本機尚未連線。';

  @override
  String get deliveryPeerOffline => '好友目前離線。';

  @override
  String get deliveryGroupWaiting => '正在等待連線到群組。';

  @override
  String get chatPreviewDraft => '試聽草稿';

  @override
  String get chatStopPreview => '停止試聽';

  @override
  String get chatMessagePlayback => '訊息播放器';

  @override
  String get chatOriginalRhythm => '原始拍發節奏';

  @override
  String get chatListenerRhythm => '我的收聽速度';

  @override
  String get chatOriginalAvailable => '已儲存實際按鍵與間隔時長。';

  @override
  String get chatOriginalUnavailable => '無可用原始節奏，將按你的收聽速度播放。';

  @override
  String get chatOriginalPlaying => '正在播放原始節奏';

  @override
  String get chatListenerPlaying => '正在按你的收聽速度播放';

  @override
  String get chatPause => '暫停';

  @override
  String get chatResume => '繼續';

  @override
  String get chatPreviousWord => '上一詞';

  @override
  String get chatNextWord => '下一詞';

  @override
  String chatWordNumber(int number) {
    return '第 $number 詞';
  }

  @override
  String get chatRangeStart => '起始詞';

  @override
  String get chatRangeEnd => '結束詞';

  @override
  String get chatRepeatRange => '重播選定詞段';

  @override
  String get chatLoopRange => '循環選定詞段';

  @override
  String get chatPlaybackProgress => '播放進度';

  @override
  String chatWordProgress(int current, int total) {
    return '第 $current / $total 詞';
  }

  @override
  String get chatOriginalPreference => '有相符的錄音時使用原始拍發節奏。';

  @override
  String chatConversationActions(String name) {
    return '$name 的操作';
  }

  @override
  String get chatDraftSaveFailed => '草稿未能儲存。請保持此畫面開啟，或立即傳送。';

  @override
  String get chatSearchClearDates => '清除日期範圍';

  @override
  String chatGroupReconnectFailed(String name) {
    return '$name 拒絕了重新連線。歷史紀錄已保留；可以重試。';
  }

  @override
  String get errorUnsupportedDataVersion => '此資料由較新版本的 DitMesh 儲存。請更新應用程式後開啟，原始檔案已保留。';

  @override
  String get desktopCloseToTray => '關閉視窗後繼續在系統匣執行';

  @override
  String get desktopCloseToTrayDescription => '關閉此選項時，關閉視窗會結束應用程式。需要可用的系統匣。';

  @override
  String get learnFlashNotice => '使用小範圍閃光指示燈。光敏感使用者請勿開啟；減少動態效果時指示燈保持常亮。';

  @override
  String get learnHapticUnavailable => '此裝置不支援震動。';

  @override
  String get listenMissingCaptureTool => '請安裝 pulseaudio-utils 以在 Linux 上使用麥克風。';

  @override
  String get locationServices => '位置';

  @override
  String get nearbyVisible => '對附近的人可見';

  @override
  String get nearbyVisibleDesc => '加入同一公開 Tox 群組的參與者可以看到你的顯示名稱和大致位置。';

  @override
  String get peopleNearby => '附近的人';

  @override
  String get locationPermissionDenied => '位置權限已被拒絕。請在系統設定中允許後再使用位置功能。';

  @override
  String get locationServiceDisabled => '本裝置的定位服務已關閉。';

  @override
  String get locationUnavailable => '暫時無法取得你的目前位置。';

  @override
  String get nearbyLocating => '正在定位…';

  @override
  String get nearbyJoining => '正在尋找附近的人…';

  @override
  String get nearbyNobody => '附近還沒有人。有人上線後會顯示在這裡。';

  @override
  String get nearbyDhtNotReady => '尚未連線到 Tox 網路。';

  @override
  String get nearbyNoLocation => '無法取得你的位置。';

  @override
  String get nearbyOff => '請在設定中開啟「位置」和「對附近的人可見」以查看周圍的人。';

  @override
  String nearbyPeopleCount(int count) {
    return '附近有 $count 人';
  }

  @override
  String get nearbySayHi => '打招呼';

  @override
  String get nearbySendRequest => '傳送請求';

  @override
  String get nearbyRequestMessageHint => '附上一句話（選填）';

  @override
  String get nearbyRequestSent => '請求已傳送。';

  @override
  String get nearbyRequestLimit => '請求過於頻繁，請稍後再試。';

  @override
  String get nearbyRequestTooLong => '訊息太長了。';

  @override
  String get nearbyPeerGone => '對方已不在附近。';

  @override
  String get nearbyBlock => '封鎖';

  @override
  String get nearbyBlocked => '本次工作階段內已封鎖。';

  @override
  String get nearbyConsentTitle => '分享你的 Tox ID？';

  @override
  String nearbyConsentBody(String name) {
    return '你的 Tox ID 將傳送給 $name，以便對方向你傳送好友請求。其他人不會收到。';
  }

  @override
  String get nearbyPrivacyTitle => '附近的人';

  @override
  String get nearbyPrivacyBody => 'DitMesh 會在你所在區域的公開 Tox 群組中分享你的顯示名稱和大致位置（約 100 公尺精度）。任何加入這些群組的人都可以收到這些資訊，無須驗證實際位置。只有你主動傳送或回應附近請求時才會分享 Tox ID。這項功能僅在應用程式處於前景時運作。 離開附近的人頁面後，如果應用程式仍在前景，分享可能繼續最多 5 分鐘。關閉「對附近的人可見」即可停止分享。';

  @override
  String get nearbyPrivacyAccept => '開啟附近可見性';

  @override
  String nearbyReplyBody(String name) {
    return '$name 回應了你在附近發出的請求。要加為好友嗎？';
  }

  @override
  String get nearbyUnnamed => '附近的某人';

  @override
  String nearbyDistanceMeters(int meters) {
    return '約 $meters 公尺';
  }

  @override
  String nearbyDistanceKm(String km) {
    return '約 $km 公里';
  }

  @override
  String get nearbyIncomingTitle => '來自附近的好友請求';

  @override
  String nearbyIncomingBody(String name) {
    return '$name 想加你為好友。接受後將向對方傳送好友請求，並分享你的公開金鑰。';
  }

  @override
  String get nearbyIncomingAccept => '接受';

  @override
  String get nearbyIncomingDecline => '拒絕';

  @override
  String get nearbyPaused => '已暫停，點擊重新整理重新尋找。';

  @override
  String get nearbyCellUnavailable => '目前區域暫時無法使用，正在背景重試。';

  @override
  String get locationServicesDesc => 'DitMesh 僅在應用程式開啟時讀取位置，用於目前座標、網格定位、選用的附近的人功能，以及你主動傳送的聊天位置訊息。定位預設關閉。';

  @override
  String get locationUseCurrent => '使用目前位置';

  @override
  String get locationCurrent => '目前位置';

  @override
  String get locationSaveFailed => '無法儲存定位設定，請重試。';

  @override
  String get locationSystemSettings => '開啟系統設定';

  @override
  String get locationDisabledHint => '請在設定中開啟定位以使用目前位置。';

  @override
  String get nearbyUnavailable => 'Tox 工作階段建立後即可使用附近的人。';

  @override
  String get chatLocationLabel => '位置';

  @override
  String get chatSendLocation => '傳送目前位置';

  @override
  String get chatViewLocation => '查看分享的位置';

  @override
  String get chatLocationShareTitle => '分享目前位置？';

  @override
  String chatLocationShareBody(String name) {
    return '要將這個位置傳送給 $name 嗎？座標會儲存在此聊天記錄中。';
  }

  @override
  String chatLocationSnapshot(String time) {
    return '$time 分享';
  }

  @override
  String get chatLocationInvalid => '這則位置訊息無效。';

  @override
  String get chatLocationNotShared => '對方尚未在此聊天中分享位置。';

  @override
  String get chatOpenMaps => '在地圖中開啟';

  @override
  String get chatCopyCoordinates => '複製座標';

  @override
  String get chatOpenMapsFailed => '無法開啟此位置的地圖。';

  @override
  String get chatLocationSent => '位置已傳送。';

  @override
  String get chatLocationSendFailed => '無法傳送此位置，請重試。';

  @override
  String get learnSettingsSaveFailed => '無法儲存訓練設定，請重試。';

  @override
  String get accountSectionPrivacy => '隱私與權限';

  @override
  String get accountPersonalInfoList => '個人資訊收集清單';

  @override
  String get accountThirdPartyShareList => '第三方共享清單';

  @override
  String get accountPermissionList => '權限說明';

  @override
  String get privacyConsentTitle => '歡迎使用 DitMesh';

  @override
  String get privacyConsentSummary => 'DitMesh 使用 Tox 點對點網路進行聊天。繼續前，請閱讀隱私政策與使用條款，了解應用程式如何處理資料和權限。';

  @override
  String get privacyConsentAccept => '同意並繼續';

  @override
  String get privacyConsentDecline => '不同意並退出';

  @override
  String get privacyConsentSaving => '正在儲存…';

  @override
  String get privacyConsentSaveFailed => '無法儲存你的選擇，請重試。';

  @override
  String get listenMicPurposeTitle => '麥克風權限';

  @override
  String get listenMicPurposeBody => 'DitMesh 僅使用麥克風在「收聽」頁解碼摩斯電碼。音訊在本裝置上處理，不會上傳。';

  @override
  String get listenMicPurposeContinue => '繼續';

  @override
  String get personalInfoListText => 'DitMesh 在應用程式儲存空間保存 Tox 身分、聯絡人、群組、訊息、草稿、書籤、學習資料和偏好設定。開發者不會接收這些資料。主動傳送位置時，所選接收者會收到位置並保存在聊天記錄中。選用的附近探索會在運作期間分享約略位置。';

  @override
  String get thirdPartyShareText => '訊息和個人資料透過 Tox 直接傳給指定的聯絡人或群組。對等節點可看到你的 IP 位址，公開引導節點可看到連線。自動節點清單使用 nodes.tox.chat。在地圖中開啟位置或選擇雲端檔案服務時，該服務會處理你選擇分享的資訊。\n\nAndroid 版使用 Google ML Kit 在裝置上掃描 QR 碼。Google 會收到應用程式版本、裝置資訊和掃描效能等診斷及使用指標。相機影像和解碼後的 QR 碼內容均在裝置上處理，不會傳送給 Google。';

  @override
  String get permissionListText => '麥克風：在本機解碼摩斯音訊。\n相機：掃描 Tox ID QR 碼。\n定位：僅在前景用於網格定位、主動傳送位置或選用的附近探索。\n通知：提供本機訊息提醒。\nApple 裝置的區域網路權限：連線至區域網路節點。\n檔案選擇與分享：匯入或匯出所選檔案。';

  @override
  String get technicalSupportText => '連線問題\n請先檢查網路，再到網路設定檢查引導節點。訊息送達時，通訊雙方都需要可用的 Tox 連線。\n\n麥克風\n如果無法開始收聽，請在系統設定中檢查 DitMesh 的麥克風權限，並確認麥克風可用。如果解碼不穩定，請將聲源靠近麥克風。\n\n回報問題\n請記下裝置型號、作業系統、應用程式版本和重現步驟。請勿在公開回報中附上私人訊息、身分檔案、通行密語或備份。';

  @override
  String get legalDocumentUnavailable => '無法載入此文件。';

  @override
  String get firstChatNextTitle => '準備好與好友通聯了嗎？';

  @override
  String get firstChatChooseFriend => '選擇好友';

  @override
  String get firstChatExchangeTitle => '4. 發出 CQ，收聽並回覆';

  @override
  String get firstChatExchangeBody => '向好友拍發 CQ，請對方播放後拍發回覆。播放收到的回覆，在訊息播放器中比較原始節奏與自己的速度。';

  @override
  String get firstChatReceiptBody => '已排隊表示儲存在本機，已傳送表示傳輸層接受，已送達需要對端回執。群組回執只確認至少一名成員收到，不代表所有人都已收聽。';

  @override
  String pendingReviewDismissAllBody(int count) {
    return '要忽略 $count 則已復原訊息嗎？這會永久刪除本機待覆核的副本。';
  }

  @override
  String get pendingReviewDismissed => '已忽略這則已復原訊息。';

  @override
  String get pendingReviewUndo => '復原';

  @override
  String get pendingReviewSaveError => '無法儲存變更，訊息清單已保留。';

  @override
  String get restoreXCurrentIdentity => '本機目前的身分';

  @override
  String get restoreXLockedIdentity => '身分已鎖定，暫時無法讀取名稱和指紋。';

  @override
  String get restoreXNoCurrentIdentity => '本機沒有身分。';

  @override
  String get restoreXBackupIdentity => '將復原的備份身分';

  @override
  String get restoreXPassphraseHelp => '輸入建立此備份時設定的通關密語。';

  @override
  String get restoreXPendingReviewTitle => '待人工覆核的已復原訊息';

  @override
  String get groupInviteAcceptanceFailed => '接受邀請失敗';

  @override
  String get groupInviteRetryAccept => '重試接受';

  @override
  String get chatDraftOfflineQueue => '傳送後會先儲存在本機，聯絡人上線後繼續傳送。';

  @override
  String get chatDraftQueued => '已在本機排隊。';

  @override
  String get chatKeyTouchHint => '按住螢幕上的電鍵';

  @override
  String get chatPaddleTouchHint => '按住螢幕上的點槳或劃槳';

  @override
  String get keysSpace => '空白鍵';

  @override
  String get keysLeftControl => '左 Ctrl';

  @override
  String get keysRightControl => '右 Ctrl';

  @override
  String get keysBindingUnchanged => '原有按鍵未更改。';

  @override
  String get backupXGoToPassphrase => '設定備份通關密語';

  @override
  String get restoreXFirstConfirmTitle => '還原這份備份？';

  @override
  String get restoreXFirstConfirmBody => '將還原備份所列的身分和資料。點選「確認還原」前，請先關閉舊裝置上正在使用此身分的 DitMesh。還原成功後，本機會嘗試連線。';

  @override
  String get restoreXFirstConfirm => '確認還原';

  @override
  String get deliveryMessageTime => '訊息時間';

  @override
  String chatPracticeFromConversation(String name) {
    return '來自對話：$name';
  }

  @override
  String get chatRefreshMembers => '重新整理成員';

  @override
  String get pendingSendingUncancellable => '開始傳送後無法取消。';

  @override
  String get diagWaitForPeer => '請等待對方上線，或查看待傳送訊息。';

  @override
  String get diagReconnectOwnNote => '只重新連線本機，無法讓對方上線。';

  @override
  String get chatScanQrPermissionHelp => '相機權限已遭拒絕。請在系統設定中允許 DitMesh 使用相機後再掃描，或貼上完整 Tox ID。';

  @override
  String get groupInviteReconnectHint => '本機與 Tox 網路的連線已中斷。請等本機重新連線，再重試接受邀請。';

  @override
  String restoreXReviewAction(int count) {
    return '查看 $count 則待核對訊息';
  }

  @override
  String get locationEnableHere => '開啟本頁的「位置」開關即可使用目前位置。';

  @override
  String chatSearchConversationScope(String name) {
    return '在「$name」對話中搜尋';
  }

  @override
  String accountBackupSavedNamed(String name) {
    return '備份已儲存：$name';
  }

  @override
  String get accountBackupCopyLocation => '複製儲存位置';

  @override
  String get accountNotificationsPermitted => '系統已允許通知';

  @override
  String workbenchDeleteClipTitle(String name) {
    return '刪除「$name」？';
  }

  @override
  String get workbenchDeleteClipAndFile => '這會移除儲存的選取範圍及備註，並刪除 DitMesh 內這份本機錄音。原匯入檔案會留在原位置。';

  @override
  String get workbenchDeleteClipOnly => '這會移除儲存的選取範圍及備註，並保留錄音檔。';

  @override
  String get workbenchRemovedClipAndFile => '已刪除片段和 DitMesh 內的本機錄音。';

  @override
  String get workbenchRemovedClip => '已刪除片段。錄音檔未刪除。';

  @override
  String get workbenchRemovedClipFileError => '片段已刪除，但無法刪除 DitMesh 內的本機錄音。';

  @override
  String get chatRejectRequestTitle => '拒絕這則好友申請？';

  @override
  String get chatRejectRequestBody => '這則申請及此人的後續好友申請會在本機隱藏。你可以在「聯絡人 → 已拒絕的申請」中重新允許。';

  @override
  String get chatRequestRejected => '已拒絕申請。可在「聯絡人 → 已拒絕的申請」中管理後續申請。';

  @override
  String get chatRejectedRequests => '已拒絕的申請';

  @override
  String get chatRejectedRequestsHelp => '來自這些公鑰的好友申請已在本機隱藏。允許新的申請不會解除聯絡人封鎖。';

  @override
  String get chatRejectedRequestsEmpty => '暫無被拒絕的申請人。';

  @override
  String get chatAllowFutureRequests => '允許新的申請';

  @override
  String get chatFutureRequestsAllowed => '已移除申請篩選。若另有聯絡人封鎖，該封鎖仍有效。';

  @override
  String get moderationBlockRequestTitle => '封鎖此申請者？';

  @override
  String get moderationBlockRequestBody => '這會拒絕目前的申請，並在本機封鎖此人之後的私聊、好友申請和群組邀請。對方不會收到通知。';

  @override
  String get accountBackupShareClosed => '已關閉系統分享。你可以再次分享備份。';

  @override
  String get nearbyHideSession => '隱藏此附近工作階段';

  @override
  String get nearbySessionHidden => '已隱藏對方此次附近工作階段。對方開始新的工作階段後可能再次出現。';

  @override
  String get pendingReviewOpenConversation => '開啟原對話';

  @override
  String get pendingReviewMissingContact => '此對話目前無法使用。請先還原或新增對應聯絡人，再重新拍發。';

  @override
  String get pendingReviewMissingGroup => '此群組目前無法使用。請先重新加入原群組，再重新拍發。';

  @override
  String get pendingReviewIgnoreCopy => '忽略此副本';

  @override
  String pendingReviewDismissedCount(int count) {
    return '已忽略 $count 份還原副本。';
  }

  @override
  String get groupPracticeCompleteTitle => '結束這次練習？';

  @override
  String groupPracticeCompleteBody(int done, int total) {
    return '本機會保留已完成的 $done/$total 輪成績。未完成的輪次保留原狀態。結束後無法修改輪次和成績。';
  }

  @override
  String get groupPracticeEnded => '本機練習已結束。輪次和成績已保留，可檢視。';

  @override
  String workbenchRelinkTooShort(String actual, String minimum) {
    return '所選錄音只有 $actual。儲存的片段需要至少 $minimum。請選擇更長的 WAV 以保留原選取範圍。';
  }

  @override
  String get deliveryFailedNext => '可在「待傳送與失敗訊息」中重試這則訊息。';

  @override
  String get chatMemberLocations => '群組成員位置';

  @override
  String chatLocationShareGroup(String name) {
    return '要將目前的位置傳送到群組「$name」嗎？群組成員可以儲存或轉傳。';
  }

  @override
  String chatLocationAccuracy(int meters) {
    return '系統估計精確度：$meters 公尺';
  }

  @override
  String get chatLocationMapsConfirm => '所選座標可能會傳送到外部地圖服務。';

  @override
  String get chatLiveLocationTitle => '即時位置';

  @override
  String get chatLiveLocationShare => '分享即時位置';

  @override
  String get chatLiveLocationDetails => '只有你選取的成員可以收到位置更新。應用程式切到背景或隱藏視窗時會停止分享。';

  @override
  String get chatLiveLocationApproximate => '大致位置（約 1 公里網格）';

  @override
  String get chatLiveLocationPrecise => '允許本次分享精確位置';

  @override
  String chatLiveLocationMinutes(int minutes) {
    return '$minutes 分鐘';
  }

  @override
  String chatLiveLocationCurrent(String name, int count, String remaining) {
    return '$name · 已選 $count 人 · 剩餘 $remaining';
  }

  @override
  String get chatLiveLocationStart => '開始分享';

  @override
  String get chatLiveLocationStop => '停止分享';

  @override
  String get chatLiveLocationUnsupported => '這個聊天室無法即時分享。你仍可傳送一次目前的位置。';

  @override
  String get chatLiveLocationNoPeers => '沒有符合條件的線上接收者。';

  @override
  String get chatLiveLocationWaiting => '等待對方開始分享即時位置。';

  @override
  String chatLiveLocationReceived(String time) {
    return '即時位置 · 收到於 $time';
  }

  @override
  String get chatLiveLocationAudienceLimit => '最多選擇 32 位目前的群組成員。';

  @override
  String get chatLiveLocationEnded => '即時位置已結束。';

  @override
  String get chatLiveLocationShareOther => '請先停止目前的即時分享。';

  @override
  String get chatLiveLocationUpdateUnavailable => '暫時無法更新位置';

  @override
  String get chatLiveLocationGroupAudience => '群組成員可能變更，只有這次確認的成員可以收到即時位置。';

  @override
  String get chatLiveLocationView => '查看即時位置';

  @override
  String get chatLiveLocationUpdateSent => '已傳送位置更新。';

  @override
  String get chatLiveLocationWaitingForViewer => '等待接收者開啟位置頁面。';

  @override
  String get chatLocationMapsAppleProviders => '先開啟 Apple 地圖，也可以改用 OpenStreetMap。';

  @override
  String get chatLocationMapsSystemProviders => '先開啟預設地圖應用程式，也可以改用 OpenStreetMap。';

  @override
  String get chatLocationMapsWebProvider => '將在瀏覽器中開啟 OpenStreetMap。';

  @override
  String get chatMemberLocationsOnMap => '在地圖上查看群組成員位置';

  @override
  String get chatMemberMapView => '地圖';

  @override
  String get chatMemberListView => '列表';

  @override
  String get chatMemberMapFit => '顯示所有位置';

  @override
  String get chatMemberMapAccessibility => '群組成員分享的位置地圖';

  @override
  String get chatMemberMapEmpty => '目前的群組成員尚未分享位置。';

  @override
  String get chatMemberMapZoomIn => '放大地圖';

  @override
  String get chatMemberMapZoomOut => '縮小地圖';

  @override
  String get nearbyNotSharing => '目前未分享大致位置';

  @override
  String get nearbySharingNow => '正在分享大致位置';

  @override
  String nearbySharingUntil(String time) {
    return '正在分享大致位置，最晚於 $time 停止';
  }

  @override
  String get chatLocationSnapshotType => '單次位置，不會即時更新';

  @override
  String get chatMemberMapSnapshotLegend => '單次位置圖釘顯示成員上次分享的位置。';

  @override
  String get chatMemberMapChoosePin => '點按圖釘可查看分享時間。';
}
