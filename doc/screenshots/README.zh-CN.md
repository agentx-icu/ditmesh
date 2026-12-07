[English](./README.md)

# DitMesh 真实界面截图

图库使用演示身份和会话。每个平台有 13 个场景，每个场景各有一张英文和一张简体中文截图。点选下方场景可查看原图。

| 场景 | macOS | iPhone | iPad | Android | Linux | Windows |
|---|---|---|---|---|---|---|
| 欢迎页 | [PNG](macos/zh/welcome.png) | [PNG](ios/zh/welcome.png) | [PNG](ipad/zh/welcome.png) | [PNG](android/zh/welcome.png) | [PNG](linux/zh/welcome.png) | [PNG](windows/zh/welcome.png) |
| 创建身份 | [PNG](macos/zh/create_identity.png) | [PNG](ios/zh/create_identity.png) | [PNG](ipad/zh/create_identity.png) | [PNG](android/zh/create_identity.png) | [PNG](linux/zh/create_identity.png) | [PNG](windows/zh/create_identity.png) |
| 备份向导 | [PNG](macos/zh/backup_wizard.png) | [PNG](ios/zh/backup_wizard.png) | [PNG](ipad/zh/backup_wizard.png) | [PNG](android/zh/backup_wizard.png) | [PNG](linux/zh/backup_wizard.png) | [PNG](windows/zh/backup_wizard.png) |
| 聊天列表 | [PNG](macos/zh/chat_list.png) | [PNG](ios/zh/chat_list.png) | [PNG](ipad/zh/chat_list.png) | [PNG](android/zh/chat_list.png) | [PNG](linux/zh/chat_list.png) | [PNG](windows/zh/chat_list.png) |
| 单聊 | [PNG](macos/zh/conversation.png) | [PNG](ios/zh/conversation.png) | [PNG](ipad/zh/conversation.png) | [PNG](android/zh/conversation.png) | [PNG](linux/zh/conversation.png) | [PNG](windows/zh/conversation.png) |
| 联系人 | [PNG](macos/zh/contacts.png) | [PNG](ios/zh/contacts.png) | [PNG](ipad/zh/contacts.png) | [PNG](android/zh/contacts.png) | [PNG](linux/zh/contacts.png) | [PNG](windows/zh/contacts.png) |
| 群组列表 | [PNG](macos/zh/groups.png) | [PNG](ios/zh/groups.png) | [PNG](ipad/zh/groups.png) | [PNG](android/zh/groups.png) | [PNG](linux/zh/groups.png) | [PNG](windows/zh/groups.png) |
| 群聊 | [PNG](macos/zh/group_conversation.png) | [PNG](ios/zh/group_conversation.png) | [PNG](ipad/zh/group_conversation.png) | [PNG](android/zh/group_conversation.png) | [PNG](linux/zh/group_conversation.png) | [PNG](windows/zh/group_conversation.png) |
| 电码参考 | [PNG](macos/zh/reference.png) | [PNG](ios/zh/reference.png) | [PNG](ipad/zh/reference.png) | [PNG](android/zh/reference.png) | [PNG](linux/zh/reference.png) | [PNG](windows/zh/reference.png) |
| 译码器 | [PNG](macos/zh/translator.png) | [PNG](ios/zh/translator.png) | [PNG](ipad/zh/translator.png) | [PNG](android/zh/translator.png) | [PNG](linux/zh/translator.png) | [PNG](windows/zh/translator.png) |
| 听音 | [PNG](macos/zh/listen.png) | [PNG](ios/zh/listen.png) | [PNG](ipad/zh/listen.png) | [PNG](android/zh/listen.png) | [PNG](linux/zh/listen.png) | [PNG](windows/zh/listen.png) |
| 我 | [PNG](macos/zh/me.png) | [PNG](ios/zh/me.png) | [PNG](ipad/zh/me.png) | [PNG](android/zh/me.png) | [PNG](linux/zh/me.png) | [PNG](windows/zh/me.png) |
| 网络与引导节点 | [PNG](macos/zh/network_bootstrap.png) | [PNG](ios/zh/network_bootstrap.png) | [PNG](ipad/zh/network_bootstrap.png) | [PNG](android/zh/network_bootstrap.png) | [PNG](linux/zh/network_bootstrap.png) | [PNG](windows/zh/network_bootstrap.png) |

### 加密备份

[加密备份截图](desktop-layout/zh/encrypted_backup.png)展示一条送达状态未确认、将被备份排除的排队消息。另有一条消息可随备份恢复后查看，需先勾选**未发送的消息**。图中该选项尚未勾选。截图由实际 Flutter 页面按 1120 × 800 桌面布局渲染，保留示例备份数量。两个口令栏为空时，“创建加密备份”按钮为禁用状态。

### 定位与附近的人

2026 年 12 月 4 日基于 DitMesh `5cd7a3f` 的本地 P2 修复版重拍，使用简体中文和演示位置。地图注明历史位置和查看分享时间的方法，确认页注明开启的功能和共享对象。[iPhone 群成员地图](location/ios/zh/group_member_map.png) · [macOS 附近可见性说明](location/macos/zh/nearby_consent.png)

### 截图来源

2026 年 12 月 4 日的截图使用 Flutter 3.41.9，基于 [DitMesh 版本 5cd7a3f](https://github.com/agentx-icu/ditmesh/commit/5cd7a3fb9e29d05024b493acef0a8b7e3afecbd9) 采集。下表说明各场景在本次界面修复后的重拍情况。

| 平台或布局 | 图像尺寸 | 采集依据 |
|---|---|---|
| macOS | 1280 × 800 | 原生窗口，中英文双语。UI Atlas 在修复后重拍了欢迎页、单聊、联系人、群组列表、群聊、莫尔斯电码手册、转换器、个人页，以及网络与引导节点。备份向导和收听页来自首次备份、收听状态修复后的采集。创建身份与会话列表保留 12 月 4 日最初的截图。 |
| Linux | 1280 × 800 | 12 月 4 日在 Ubuntu 24.04 arm64 上运行 GTK 应用，由 Xvfb 提供显示环境，从 `5cd7a3f` 重拍中英文各 13 张。 |
| Windows | 1280 × 800 | 12 月 4 日在 Windows Server 2022 上运行原生应用，重拍中英文各 13 张。[Windows 采集记录与逐图哈希](https://github.com/agentx-icu/ditmesh/actions/runs/47260148267)。 |
| iPhone | 1320 × 2868 | iOS 18.4 的 iPhone 16 Pro Max 模拟器。与 macOS 相同的九个 UI Atlas 场景，以及备份向导、收听页，均已重拍中英文两版。创建身份与会话列表保留 12 月 4 日最初的截图。 |
| iPad | 2064 × 2752 | iPadOS 18.4 的 13 英寸 iPad Pro (M4) 模拟器。中文个人页在演示后端说明本地化后重拍，其余 25 张来自 12 月 4 日最初的采集。 |
| Android | 823 × 1829 | 12 月 4 日在 Android 16（API 36）arm64 模拟器中从 `5cd7a3f` 重拍中英文各 13 张。 |
| 紧凑手机布局 | 430 × 932 | [单聊](compact/zh/conversation.png)在修复后重新渲染了中英文两版，电键上方可见两条完整报文。[群聊](compact/zh/group_conversation.png)来自 12 月 4 日最初的 Flutter 渲染。 |
| 加密备份布局 | 1120 × 800 | 使用实际 Flutter 页面在修复后重新渲染中英文两版，保留示例备份数量和空口令字段。 |

[采集流程](../../tool/screenshots/README.zh-CN.md)
