[English](./VALIDATION.md)

# 验证记录 — 2026-10-08

已验证源码：`21224e60ddfe03a90db298b1ba82360e0b0d844e`。工具链：Flutter 3.41.9 / Dart 3.11.5。

下面每一节记录的是针对所述版本实际运行的内容；之后的修复不改写这些记录。发现项的当前状态先汇总如下。

## 发现项状态——2026-10-16

| 发现项 | `master` 上的状态 |
|---|---|
| N1：发送方察觉对端静默掉线前约 10 秒内发出的消息停在"已发送"，永远不会送达 | DitMesh #26 **部分修复**：未被确认的手键（`dmr:`）私聊消息会在节奏握手再次完成时以同一消息 ID 重发（`recorded_resend_test.dart`）。明文发送（其他客户端，或未协商扩展）**仍未解决**。机制见下文 N1 行。 |
| D1：iOS 上发送后约 2 秒应用被杀，已发送的文字会作为草稿重新出现 | 已在 DitMesh #30 **修复**。用新探针重测（报告 `sendText` 何时返回、存储的草稿何时清除），按原来的时机未复现（7 次中 0 次）。原来那几次很可能是在探针执行 `send` 之前就杀死了应用。竞态本身确实存在：在 `sendText` 返回的那一刻杀死应用，文字作为草稿回来，发件箱里仍有这条消息，历史中的那一行却丢失了。现在发送在入队之前先记录发送意图；下次启动时，在投递任何消息之前，删除发送已提交的草稿。修复后，2 次这样的杀死都没有留下草稿。未覆盖：直接发送（未入队）的消息，若其历史行尚未写入。 |
| D1：已有身份冷启动时以 `identity_mismatch` 失败 | 已在 DitMesh #17 修复；现在会在修复任何 savedata 之前先证明归属（#19）。 |
| 两个对端对同一群组使用不同本地 id 时，群组送达回执被丢弃 | 已由 Tim2Tox #32 修复（固定版本 `14f317e`，DitMesh #25）。`native_two_peer_test.dart` 在 `tox_3` / `tox_4` 之间断言 `delivered`。 |
| Android：在系统设置中屏蔽的通知渠道不会在应用中显示 | 已修复："我"页面会提示消息渠道被屏蔽（见下文 P9）。 |
| 真机矩阵 | 仍欠；清单在模拟器一节末尾。 |

## 自动化检查

| 检查 | 结果 |
|---|---|
| [Analyze](https://github.com/agentx-icu/ditmesh/actions/runs/37737114668) | 严格分析、源码守卫、包和应用测试通过。 |
| 应用测试 | 1344 通过；跳过 2 个按需图片导出测试。 |
| 包测试 | 聊天 269、API 79、核心 92、DSP 107、音频 I/O 124、训练 212、无线电工具 18 通过；DSP 跳过 2 个已有的首块噪声底测试。 |
| [原生库与平台构建](https://github.com/agentx-icu/ditmesh/actions/runs/37737115108) | 13 个必需任务全部通过：六个原生目标、六个应用构建和质量检查。 |
| 原生集成 | Linux 和两种 macOS 架构各 11 通过，跳过 1 个单独节点工作入口；三个目标的独立双进程测试均通过。 |
| 真实节点投递 | 双向单聊和群聊、加密资料重启、离线队列恰好投递一次、自动重新入群通过。 |
| 网络行为 | 局域网端口及双客户端连接、节点公钥校验、取消、探测隔离和实例保留通过。 |
| 打包回归 | macOS 运行时 9、打包/overlay/缓存 8、截图导入 19 项检查通过。 |
| [桌面 E2E](https://github.com/agentx-icu/ditmesh/actions/runs/37737114750) | macOS、Linux、Windows 的界面导航、持久化和全部 13 个场景的中英文截图通过。 |
| [视觉矩阵](https://github.com/agentx-icu/ditmesh/actions/runs/37737114693) | 38 个配置、76 张 PNG，覆盖十种语言、五种风格、浅深色及手机/桌面布局。 |

DSP 跳过项涉及极低音量首块噪声可能产生多余起始符号的问题。应用中的按需图片导出测试由截图及视觉工作流执行。

## 截图与安装包

[图库](screenshots/README.zh-CN.md)包含 **156 张截图**：13 个场景 × 中英文 × macOS/iPhone/iPad/Android/Linux/Windows。

| 目标 | 已验证安装包 |
|---|---|
| Android | APK、AAB |
| iOS | IPA |
| macOS | ARM64、Intel 各一组 PKG/ZIP |
| Linux | x86_64 DEB、RPM、tar.gz |
| Windows | x64 MSI、ZIP |

平台构建输出的 **12 个安装包**均已下载并检查产物完整性、SHA-256、归档完整性及内嵌原生库。两种 macOS 架构中的全部 Mach-O 均符合应用要求的最低版本 **13.0**。安装包检查还覆盖信号塔图标及十种语言的 Apple 权限说明。

复现命令见[测试指南](testing/TEST_PYRAMID.zh-CN.md)、[构建指南](operations/BUILD_AND_DEPLOY.zh-CN.md)和[截图指南](../tool/screenshots/README.zh-CN.md)。

## 聊天体验 worktree 的本地验证 — 2026-10-09

分支 `codex/chat-onboarding-playback` 基于 `71c9e95`，在 macOS ARM64 本地用 Flutter 3.41.9 / Dart 3.11.5 验证。上文 CI 与安装包证据属于其标注的历史发布版本。

| 检查 | 本地结果 |
|---|---|
| 后端 / 纯 Dart API | 后端 345 通过，跳过 5 个原生/工作节点按需入口；API 89 通过。下方单独原生运行覆盖原生按需入口。 |
| 应用 / Morse I/O | 应用 1576 通过，跳过 2 个按需图片导出测试；Morse I/O 143 通过。 |
| 原生集成 / 回调 | 12 项原生集成及 7 项回调检查通过，跳过 1 个独立工作节点入口；协调脚本启动的两个真实节点均通过。 |
| 真实节奏记录投递 | 单聊与 NGC 可完整重放的准确时序、相同文字不同标识、真实回执、加密重启、节奏记录持久队列及群重连通过。 |
| 评审回归 | 整数溢出边界、删除队列后的回执保留、旧空 ID 队列、晚到元数据不增加到达计数、等待协商时退出、重启/旧 hello/迟到 ACK、准备播放时的拍发优先级、接收失败/重试/恢复、清空及会话失效、待发布状态容量回收通过。 |
| 引导 / 投递界面 | 独立规格及质量复核通过；3 倍字号测试实际滚动两种头部并打开好友流程。 |
| 原始采集 / 播放器 | 独立规格复核通过；320×640 与 667×375 完整页面在 3 倍字号下拍发、发送、原始回放和暂停正常，投递按钮保持至少 48×48。 |
| 最终代码评审 | 独立 Codex 完整评审通过；布局、准备播放、接收持久化和失效容量问题均已修复，接收/传输最终复核的 10 项测试通过。 |
| 依赖完整性 / 源码检查 | 离线 bootstrap、固定子模块无修改通过；全部应用、包和工具的 `--fatal-infos` 分析零问题；复杂度、import 和 UI 文案守卫通过。 |
| 打包 / 导入检查 | 打包 8、macOS 运行时 9、截图导入 19 项通过。 |
| macOS 应用 | Debug 构建、冷启动导航测试及 4 项原生持久化测试通过；重新读取文件后，引导关闭状态和逐会话收听、原始节奏、循环词段偏好正确恢复。 |

固定 libsodium 1.0.20 的下载端点超时后，本次原生验证使用 Homebrew libsodium 1.0.21，仓库发布固定版本仍为 1.0.20。本地链接提示 Homebrew 动态库最低要求 macOS 26，因此本次运行不证明 macOS 13 的分发兼容性。本机 Command Line Tools 27 SDK 与所选链接器不兼容，打包测试和应用构建显式使用 Xcode 26.4 SDK。

最终真实节点证据写在本机临时目录中，未保留。新节奏记录传输约定见[已实现 RFC](rfcs/2026-10-09-keyed-rhythm.zh-CN.md)。

## 模拟器 / 仿真器证据（2026-10-10）

**这是模拟器和仿真器证据，不是真机证据。** 本次没有连接任何手机或平板。以下内容都在同一台 Mac（Apple silicon）上，基于 `46691f8` 的分支 `agentx/simulator-validation` 运行，使用 Flutter 3.41.9 / Dart 3.11.5 的 Debug 构建。移动设备评审的真机矩阵仍然欠着。

| 目标 | 镜像 | 说明 |
|---|---|---|
| iOS 模拟器 | iPhone 17 Pro，iOS 26.4（23E254a），Xcode 26.4 | 灵动岛、主屏幕指示条。Tim2Tox 模拟器 XCFramework（arm64 + x86_64）由本树构建。 |
| Android 仿真器 | `sdk_gphone64_arm64`，Android 16 / API 36，Google APIs，构建号 BE2A.250530.026.F3，无窗口运行 | 手势导航，4 KB 页（未安装 16 KB 镜像，所以没有运行 P1）。arm64 `libtim2tox_ffi.so` 由本树用 NDK r28.2 构建。 |

聊天运行在**真实 Tox 后端**上：两台设备通过公共 DHT 互加好友并互发消息。`DITMESH_FAKE_BACKEND` 只用于已有的启动和持久化冒烟测试。远程控制探针 `apps/ditmesh/integration_test/device_matrix_test.dart` 驱动界面，并带时间戳记录生命周期、连接和消息事件；系统层操作由 `xcrun simctl` 和 `adb` 完成。`flutter test` 结束时会卸载应用，所以凡是重新启动时必须保留应用数据的场景，都改用正式 Debug 构建（`flutter build ios --simulator` / `flutter build apk`）。屏幕方向由应用请求（`SystemChrome.setPreferredOrientations`），不是旋转设备。当地时间约 01:16 起，另一个会话的 MorseCQ 测试也在使用这台 Android 仿真器，有时会占据前台；依赖前台的运行已重跑，或在事后核对。

| 项目 | 结果 |
|---|---|
| 启动 / 持久化冒烟（假后端） | `app_launch_test` 和 `persistence_test` 在两台设备上均为 5/5。 |
| 身份、DHT、好友（真实后端） | 上线耗时：iOS 12 秒，Android 8 至 9 秒。好友请求约 5 秒送达；约 40 秒内双方都显示在线；消息约 1.5 秒送达。 |
| L1，Android | 分别进入后台 10 秒、120 秒和 900 秒。离开前台约 10 秒后，Android 16 把应用的 UID 放进 `APP_BACKGROUND` 防火墙链（`dumpsys netpolicy`）。对端在 33 至 40 秒后看到好友离线；约 70 秒后进程被冻结（`ActivityManager: freezing`）。60 秒的 `mayBeDisconnected` 提示在第 60 秒触发。断网后发出的消息在恢复前台后 11 至 13 秒到达。**发现：** 在原生 API 36 上，60 秒的 Android 预算提示偏乐观，实际约 10 秒后就收不到消息了。仍需真机确认。 |
| L1，iOS | 无法测量：模拟器在后台 900 秒期间一直让应用运行（心跳不断，仍能收到消息）。已获得 `beginBackgroundTask`，30 秒的 `mayBeDisconnected` 提示按时触发。计时仍欠真机测量。 |
| L3 | Android：进入后台 5 秒后收到的消息，在 `ditmesh_messages`（重要性 4）上发出了通知。iOS：应用在后台时 SpringBoard 记录了角标更新；横幅没有目视检查。 |
| L9 | Android 后台 900 秒（已冻结）：依次出现 `mayBeDisconnected`、`foreground`、`reconnectRequested`；5 秒内从连接中恢复为在线。通过。 |
| L8、L5 | 未尝试（没有自动化点按通知）。仍欠。 |
| N1，Android | 关闭 Wi-Fi（切换到仿真蜂窝网络）再打开：没有中断，双向约 1.5 秒送达。飞行模式：无线电关闭后，自身状态仍显示 `online` 达 73 秒。退出飞行模式后：5.5 秒上线，24 秒后好友上线。 |
| N1，消息丢失（**缺陷，未修复**） | 对端悄然离开、发送方尚未察觉的约 10 秒内发出的消息，停在 `sent`，双方恢复在线后也不会送达（2 次复现 2 次）。toxcore 在好友离线时会丢弃未确认的消息，而 Tim2Tox 对一直没有送达回执的消息不会重发（`third_party/tim2tox/dart/lib/service/ffi_chat_service.dart`，`applyNativeDeliveryAck`）。需要 overlay 或上游修复。 |
| N2、N3、N7、N9 | 仅限真机（运营商 NAT64；VPN / 专用代理 / 认证门户；电量；iOS 本地网络隐私，模拟器不强制）。未尝试。 |
| A3、A5 | 仅限真机（音频路由、音频焦点）。未尝试。 |
| T1，带已拍发草稿旋转 | 两台设备切到横屏再切回：草稿保留，Flutter 错误为 0。安全区内边距：iOS 横屏左右各 62、底部 20；Android 横屏左侧 52。通过。 |
| T9，大字体 | iOS 辅助功能 XXXL（3.12×）和 Android 字体缩放 2.0：会话列表、会话和"我"页面的 Flutter 错误均为 0。输入区可滚动，历史区域变小。通过。 |
| T7、P5、P6、P7 | 未尝试：iOS 模拟器没有摄像头，仿真器需要配置虚拟场景二维码；没有运行 iPad（只用了一台模拟器）。 |
| P8 | Android 按应用设置语言：de-DE 和 zh-CN 即时生效，重置后回到系统语言。通过。 |
| P9 | 在 Android 设置里屏蔽 `ditmesh_messages` 后，"我"页面显示"已在系统设置中屏蔽"；解除屏蔽后回到应用，该行消失。通过。 |
| P11 | Android 16：返回键和左边缘手势都会关闭会话。在主界面根部按返回会结束 Activity（`detached`；进程保留，重新启动时开新任务），重新启动后能重新打开身份。在 D1 修复之后通过。 |
| D1 | iOS 向处于飞行模式的对端发消息（发件箱 1 条）。应用转入后台，1 秒后被终止。重新启动后重新连接。对端退出飞行模式后，接收方历史中恰好有一份，发送方该行为已送达。**修复（见下）后通过。** |
| D1，冷启动（**缺陷，已修复**） | 修复前，两个平台上已有身份的每一次冷启动都以 `identity_mismatch` 失败，重试也一直停在"离线"。引擎在登录之前比较 Tox 地址，而 Tim2Tox 只在登录后才报告自身地址。已在 `packages/ditmesh_chat/lib/src/engine/chat_engine.dart` 修复。新增的 `test/native_cold_start_test.dart`（needs-native）在子进程中重新打开身份：修复前失败，修复后通过。同一进程内重启会掩盖这个缺陷。后续修复：只在登录后检查，对于不匹配的配置文件为时已晚，Tim2Tox 的初始化已经用本身份的密码重新加密了另一个身份的明文存档。身份服务现在在解锁修复任何内容之前、会话启动之前验证存档的公钥（`identity_ownership.dart`；`test/native_identity_mismatch_test.dart` 验证另一个身份的字节保持不变）。 |
| D1，被杀后的草稿（**缺陷，未修复**） | iOS：发送后约 2 秒应用被杀，已发送的文字会作为会话草稿重新出现（2 次复现 2 次）；15 秒后被杀则不会出现。用户可能因此重复发送。原因未确认。 |
| 屏幕阅读器 | TalkBack（Android）：主界面的控件都有标签（"Chat, Tab 1 of 4"、"Contacts"、"Tap to reconnect"）。模拟器不提供 VoiceOver，仍欠真机检查。 |

修复的本地门禁：`ditmesh_chat` 的 386 个单元测试通过，原生测试 13 个通过、1 个跳过（使用本树构建的 macOS arm64 库）；真实节点测试通过（私聊、NGC、加密重启、持久队列、NGC 重新加入）；`tool/test_pyramid.sh --level gates` 通过。不带参数运行 `tool/build_ios_ffi.sh` 时，在 macOS 自带的 bash 3.2 下会失败（`set -u` 下的空数组），已修复。

仍欠真机：iOS 和厂商 Android 上的 L1 计时、L5、L8、N1 至 N3、N7、N9、A1、A3、A5、T2（手势区内按下）、T7、T8 复制反馈、P1（16 KB 设备），以及 iPad 上的 P5、P6、P7、VoiceOver。

## 无线电工具 — 2026-10-17

DitMesh #31（`agentx/radio-tools-rf`）与 #32（`agentx/radio-tools-rf-design`，叠在 #31 之上）在"参考"下新增十三个离线计算器：网格、频段、功率与 dB、驻波比、馈线损耗、L 型匹配网络、射频电路、链路预算、CW 速度、RST、日出与灰线、NCDXF 信标和 UTC。在开发用 Mac 上对 #32 头部提交的本地结果：

| 检查 | 本地结果 |
|---|---|
| 门禁 | 所有包、应用与 `tool/` 的分析零问题；复杂度、导入与界面字串守卫通过。 |
| 包测试 | `radio_tools` 60 个通过：日出以慕尼黑夏至、春分与时差方程极值锚定；NCDXF 时隙表；驻波比；衰减器与匹配网络用电路分析反算；每个 L 型网络解都按计算出的输入阻抗校验。其余包测试未变，全部通过。 |
| 应用测试 | 1480 个通过，2 个可选图像导出跳过。每个工具都能在 360×640 手机与 1280×800 桌面、全部十种语言下打开；每页都有格式化与输入校验测试。 |
| 平台端到端 | `app_launch_test` 与截图走查从"参考"打开无线电工具，列出全部十三个工具，在功率工具里换算 100 W，在 L 型匹配工具里匹配 25 Ω 天线。截图契约仍为 13 个场景。本地 macOS 通过 `tool/ci/run_integration_tests.sh macos` 运行：`app_launch_test`、`interaction_test` 与 `screenshots_test`（26 帧）通过；`persistence_test` 仅在钥匙串处失败（`-25308 User interaction is not allowed`，非交互 SSH 会话中登录钥匙串被锁），与本改动无关。有一次截图运行在中文轮次第一帧前停住，重跑未复现。随后 `ci:e2e` 工作流在 PR #32 上运行（[E2E 39090653248](https://github.com/agentx-icu/ditmesh/actions/runs/39090653248)），Android、iOS、Linux、macOS、Windows 全部通过。 |
| 独立评审 | Codex（`gpt-6.1-sol`）评审了两个 PR 与后续改动：NEEDS-CHANGES，六项发现全部在提交前修复。两座 NCDXF 信标的网格已过期（VE8AT 已从尤里卡迁至伊努维克 `CP38gh`；YV5B 为 `FK60nd`）；馈线衰减表补上来源说明，并逐线缆对照公开的 100 MHz 数据做抽检；驻波比附加损耗的测试改为校验实现而非只校验公式；链路预算页拒绝负的馈线损耗；谐振行标明电抗所用的频率；`SolarDay.compute` 校验天顶角。Codex 独立确认了 dB / S 表、驻波比、自由空间损耗、无线电视距、衰减器、匹配网络、L 型网络与 NOAA 太阳公式及 ARB 键一致性；线缆衰减数值按设计仍为标称估计值。对修复项的复核返回 APPROVE，无新发现。 |

## Mac 实机与商店产物验证（2026-11-18）

使用 Apple 芯片 Mac 的内建相机、麦克风和扬声器进行媒体验证。Flutter 版本为 3.41.9。原生测试使用测试联系人服务打开正式的添加好友表单和扫码页。

| 检查 | 结果 |
|---|---|
| 相机 | 内建相机成功读取合成二维码。扫码页关闭，添加好友表单回填与预期完全一致的 Tox ID，未发送好友请求。组件回归覆盖启动提示、失焦后停用和恢复，以及退出尚在启动的扫码页后重新打开。 |
| 录音和播放 | 工作台通过 SoLoud 从扬声器播放 731 Hz WAV，实时收听所用的录音组件从麦克风收到 PCM。该频段的功率在播放时升至背景值的 10 倍以上，停止后回到背景水平。此次验证覆盖录放路径，声学回环的摩尔斯文本解码结果未能确认。 |
| macOS 签名 | arm64 应用以 ad hoc 签名通过完整性和相机、音频权限检查。安装 PKG 未签名。 |
| iOS 签名 | IPA 通过无签名归档预检。这台 Mac 没有匹配的 App Store 分发身份或描述文件。 |
| Android 签名 | APK 与 AAB 的版本和签名者一致，签名校验通过。分发检查正确拒绝了调试证书。 |

产物检查对应 [PR #47 合并提交的原生构建](https://github.com/agentx-icu/ditmesh/actions/runs/44141823682)，提交为 `61cfc12933ba0f3c41ce2ac08488ecfedeee230e`。商店分发签名需要项目的签名凭据和[对应商店的打包流程](release/STORE_READINESS.zh-CN.md)。本次未连接手机或平板。

在 `apps/ditmesh` 目录运行原生验证：

```bash
DITMESH_ALLOW_MISSING_FFI=1 flutter test --no-pub -d macos \
  integration_test/manual/media_device_test.dart \
  --dart-define=DITMESH_MEDIA_DEVICE_TEST=true
```

如需验证实物扫码与表单回填，另传 `--dart-define=DITMESH_MEDIA_QR_ADDRESS=<预期的合成Tox-ID>`，待预览启动后，将该地址对应的二维码置于摄像头前。探针不保存图像或音频。

## 相机权限、音频路由与签名复验 — 2026-11-18

实机使用 Apple 芯片 Mac、macOS 27.0.1（26A434）、Flutter 3.41.9 和内置摄像头。
相机测试包有独立的系统授权条目，通过正式的添加好友和扫码界面操作，联系人由测试服务提供。

| 检查 | 结果 |
|---|---|
| B1、M3、P2、X7 — 相机权限 | **已在 Mac 实机验证。** 拒绝授权会显示权限提示，重试仍被拒绝。系统设置启用测试包并重新打开应用后，CoreMediaIO 确认实体摄像头开始采集；退出扫码页后采集停止。撤销权限时使用系统的「退出并重新打开」。这条流程发现应用仍未激活、原生相机尚未开始启动时，扫码页也会提前超时。现仅在前台有原生启动等待时计时。修复版在 Mac 上等候超过原先 12 秒阈值后仍保持等待。控件回归覆盖等待焦点、等待前一相机占用者，以及启动期间失焦。 |
| M2、X4 — 蓝牙音频 | **已在 Mac 实机验证。** CoreAudio 确认同一 DitMesh 测试进程通过 Baseus Bowie P1 输出与采集。6 秒内收到 576,000 字节的 48 kHz 单声道 PCM，结束采集后可再次播放。播放中将默认输出切到内置扬声器后，同一进程的实际输出也切换，测试结束后已恢复原默认输出。 |
| M2、X4 — 有线音频 | **需设备。** 本次只有蓝牙耳机。接入模拟或 USB 音频设备后用同一探针检查实际输出与预期输入，再验证拔出及再次播放。手机和平板也需实机验证。 |
| W4、X6 — 签名 | **校验产物已验证。** [PR #49 的原生构建](https://github.com/agentx-icu/ditmesh/actions/runs/44258084523) 的 macOS arm64 应用中有 23 个 Mach-O 通过完整性验证，应用为 ad hoc 签名并具备相机和音频权能，PKG 未签名。iOS 无签名 IPA 通过包内容和声明检查。Android APK 与 AAB 的校验签名者一致，版本均为 1.1.0、构建号均为 3，分发门禁正确拒绝该调试证书。打包套件运行 151 项，跳过两项。 |
| W4、X6 — 正式商店分发 | **缺少签名材料。** 项目当前没有可用的商店签名环境。Apple 导出需要匹配的分发身份和描述文件，Play 需要项目维护者的上传证书，并另行核对分发签名。 [Apple 描述文件](https://developer.apple.com/help/account/provisioning-profiles/create-an-app-store-provisioning-profile/) · [Play 应用签名](https://support.google.com/googleplay/android-developer/answer/9842756) |

在 macOS「声音」中选好输入和输出，再从 `apps/ditmesh` 运行音频路由探针。
录音前后分别在听到提示音时确认。先保持安静，再按提示对选定的输入设备说话。
探针对比安静和说话时的信号功率，随后丢弃样本。结合系统诊断确认实际音频路由。

```bash
DITMESH_ALLOW_MISSING_FFI=1 flutter test --no-pub -d macos \
  integration_test/manual/media_device_test.dart \
  --dart-define=DITMESH_MEDIA_DEVICE_TEST=true \
  --dart-define=DITMESH_MEDIA_AUDIO_ROUTE_TEST=true
```
