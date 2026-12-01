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

[加密备份截图](desktop-layout/zh/encrypted_backup.png)展示一条送达状态未确认、将被备份排除的排队消息。另有一条消息可随备份恢复后查看，需先勾选**未发送的消息**。图中该选项尚未勾选。截图由 `0156c57` 的实际 Flutter 页面按 1120 × 800 桌面布局渲染，使用模拟备份数量，口令栏为空。

### 截图来源

macOS、Linux 和 Windows 各有 26 张原生窗口截图，来自 DitMesh 提交 `c2cdf7d` 对应的成功桌面任务，macOS 的应用内容区域为 1280 × 645，Linux 和 Windows 为 1280 × 800。[桌面 E2E 运行记录](https://github.com/agentx-icu/ditmesh/actions/runs/45850160991)

同一版本还用真实 Flutter 页面和演示会话按 430 × 932 的手机布局渲染了[单聊](compact/zh/conversation.png)和[群聊](compact/zh/group_conversation.png)。这些图片展示应用内容区域。上表中的 iPhone（1320 × 2868）、iPad（2064 × 2752）和 Android（823 × 1829）图片保留自上一次设备采集，界面可能与本版不同。[手机布局渲染记录](https://github.com/agentx-icu/ditmesh/actions/runs/45850160654)

[截图采集流程](../../tool/screenshots/README.zh-CN.md)
