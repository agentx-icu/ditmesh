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

The [encrypted backup screen](desktop-layout/en/encrypted_backup.png) shows one queued message with unconfirmed delivery that will be excluded from the archive. A separate item can be included for review by selecting **Unsent messages**, which is unchecked in the screenshot. It was rendered from the production Flutter page in a 1120 × 800 desktop layout with the documented demo inventory. The create button stays disabled while the passphrase fields are empty.

### Location and People nearby

The December 4, 2026 location screenshots use the local P2 fixes based on `5cd7a3f`, with Simplified Chinese and demo locations. The map identifies previously shared positions and explains how to view their timestamps. The visibility prompt names the choice and identifies who can receive the shared data. [iPhone member map](location/ios/zh/group_member_map.png) · [macOS visibility prompt](location/macos/zh/nearby_consent.png)

### Capture sources

These December 4, 2026 captures use Flutter 3.41.9 and [DitMesh revision 5cd7a3f](https://github.com/agentx-icu/ditmesh/commit/5cd7a3fb9e29d05024b493acef0a8b7e3afecbd9). The table identifies the scenes retaken after the interface fixes in this change.

| Platform or layout | Image size | Capture source |
|---|---|---|
| macOS | 1280 × 800 | Native window, English and Simplified Chinese. UI Atlas retook Welcome, Direct conversation, Contacts, Group list, Group conversation, Morse reference, Translator, Me, and Network and bootstrap after the fixes. The backup wizard and listening screen include the earlier backup and listening fixes. Create identity and Chat list use the original December 4 capture. |
| Linux | 1280 × 800 | All 26 frames captured on December 4 at `5cd7a3f` in the GTK app on Ubuntu 24.04 arm64 with an Xvfb display. |
| Windows | 1280 × 800 | All 26 frames were captured on December 4 with the native Windows app on Windows Server 2022. [Windows capture and frame hashes](https://github.com/agentx-icu/ditmesh/actions/runs/47260148267). |
| iPhone | 1320 × 2868 | iPhone 16 Pro Max simulator, iOS 18.4. The same nine UI Atlas scenes and two backup and listening scenes were retaken in both languages. Create identity and Chat list use the original December 4 capture. |
| iPad | 2064 × 2752 | 13-inch iPad Pro (M4) simulator, iPadOS 18.4. The Chinese Me screen was retaken after the demo backend label was localized. The other 25 images use the original December 4 capture. |
| Android | 823 × 1829 | All 26 frames were captured on December 4 at `5cd7a3f` on an arm64 Android 16 (API 36) emulator. |
| Compact phone layout | 430 × 932 | The [direct conversation](compact/en/conversation.png) was rendered in both languages after the fixes, with two complete messages above the key. The [group conversation](compact/en/group_conversation.png) uses the original December 4 Flutter rendering. |
| Encrypted backup layout | 1120 × 800 | The production Flutter page was rendered in both languages after the fixes with the documented demo inventory and empty passphrase fields. |

[Capture pipeline](../../tool/screenshots/README.md)
