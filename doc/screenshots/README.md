[简体中文](./README.zh-CN.md)

# DitMesh real UI captures

The gallery uses demo identities and conversations. Each platform has 13 scenes in English and Simplified Chinese. Select a scene to see it at full size.

| Scene | macOS | iPhone | iPad | Android | Linux | Windows |
|---|---|---|---|---|---|---|
| Welcome | [PNG](macos/en/welcome.png) | [PNG](ios/en/welcome.png) | [PNG](ipad/en/welcome.png) | [PNG](android/en/welcome.png) | [PNG](linux/en/welcome.png) | [PNG](windows/en/welcome.png) |
| Create identity | [PNG](macos/en/create_identity.png) | [PNG](ios/en/create_identity.png) | [PNG](ipad/en/create_identity.png) | [PNG](android/en/create_identity.png) | [PNG](linux/en/create_identity.png) | [PNG](windows/en/create_identity.png) |
| Backup wizard | [PNG](macos/en/backup_wizard.png) | [PNG](ios/en/backup_wizard.png) | [PNG](ipad/en/backup_wizard.png) | [PNG](android/en/backup_wizard.png) | [PNG](linux/en/backup_wizard.png) | [PNG](windows/en/backup_wizard.png) |
| Chat list | [PNG](macos/en/chat_list.png) | [PNG](ios/en/chat_list.png) | [PNG](ipad/en/chat_list.png) | [PNG](android/en/chat_list.png) | [PNG](linux/en/chat_list.png) | [PNG](windows/en/chat_list.png) |
| Direct conversation | [PNG](macos/en/conversation.png) | [PNG](ios/en/conversation.png) | [PNG](ipad/en/conversation.png) | [PNG](android/en/conversation.png) | [PNG](linux/en/conversation.png) | [PNG](windows/en/conversation.png) |
| Contacts | [PNG](macos/en/contacts.png) | [PNG](ios/en/contacts.png) | [PNG](ipad/en/contacts.png) | [PNG](android/en/contacts.png) | [PNG](linux/en/contacts.png) | [PNG](windows/en/contacts.png) |
| Group list | [PNG](macos/en/groups.png) | [PNG](ios/en/groups.png) | [PNG](ipad/en/groups.png) | [PNG](android/en/groups.png) | [PNG](linux/en/groups.png) | [PNG](windows/en/groups.png) |
| Group conversation | [PNG](macos/en/group_conversation.png) | [PNG](ios/en/group_conversation.png) | [PNG](ipad/en/group_conversation.png) | [PNG](android/en/group_conversation.png) | [PNG](linux/en/group_conversation.png) | [PNG](windows/en/group_conversation.png) |
| Morse reference | [PNG](macos/en/reference.png) | [PNG](ios/en/reference.png) | [PNG](ipad/en/reference.png) | [PNG](android/en/reference.png) | [PNG](linux/en/reference.png) | [PNG](windows/en/reference.png) |
| Translator | [PNG](macos/en/translator.png) | [PNG](ios/en/translator.png) | [PNG](ipad/en/translator.png) | [PNG](android/en/translator.png) | [PNG](linux/en/translator.png) | [PNG](windows/en/translator.png) |
| Listening | [PNG](macos/en/listen.png) | [PNG](ios/en/listen.png) | [PNG](ipad/en/listen.png) | [PNG](android/en/listen.png) | [PNG](linux/en/listen.png) | [PNG](windows/en/listen.png) |
| Me | [PNG](macos/en/me.png) | [PNG](ios/en/me.png) | [PNG](ipad/en/me.png) | [PNG](android/en/me.png) | [PNG](linux/en/me.png) | [PNG](windows/en/me.png) |
| Network and bootstrap | [PNG](macos/en/network_bootstrap.png) | [PNG](ios/en/network_bootstrap.png) | [PNG](ipad/en/network_bootstrap.png) | [PNG](android/en/network_bootstrap.png) | [PNG](linux/en/network_bootstrap.png) | [PNG](windows/en/network_bootstrap.png) |

### Encrypted backup

The [encrypted backup screen](desktop-layout/en/encrypted_backup.png) shows one queued message with unconfirmed delivery that will be excluded from the archive. A separate item can be included for review by selecting **Unsent messages**, which is unchecked in the screenshot. It was rendered from the production Flutter page at `0156c57` in a 1120 × 800 desktop layout with synthetic backup counts and empty passphrase fields.

### Capture sources

The 26 native-window captures for each of macOS, Linux and Windows come from the successful desktop jobs for DitMesh revision `c2cdf7d`. The captured Flutter content is 1280 × 645 on macOS and 1280 × 800 on Linux and Windows. [Desktop E2E run](https://github.com/agentx-icu/ditmesh/actions/runs/45850160991)

The same revision rendered [direct chat](compact/en/conversation.png) and [group chat](compact/en/group_conversation.png) from the real Flutter screens with demo conversations at a 430 × 932 phone viewport. These images show the app content area. The iPhone (1320 × 2868), iPad (2064 × 2752) and Android (823 × 1829) images in the table come from the previous device capture and may differ from this revision. [Phone layout rendering run](https://github.com/agentx-icu/ditmesh/actions/runs/45850160654)

[Capture pipeline](../../tool/screenshots/README.md)
