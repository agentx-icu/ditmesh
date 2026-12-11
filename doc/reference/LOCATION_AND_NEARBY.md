# Location and People nearby

[简体中文](./LOCATION_AND_NEARBY.zh-CN.md)

Location is optional and off by default for each identity on this device.
Open **Me → Location** to grant foreground location access. **Use current
location** shows the latest coordinates and Maidenhead locator. The same
button in **Reference → Radio tools → Grid locator** fills latitude,
longitude and your own locator; the other station's locator stays as entered.
The chat menu offers **Send current location**: after a confirmation preview,
it sends one position to the selected conversation (every member in a group).
Received position cards show coordinates, a Maidenhead locator and send time,
with explicit map/copy actions. **View shared location** in a one-to-one chat
reads the latest valid received snapshot, without reading this device's
position, even with the Location switch off. Position cards never enter Morse
auto-play.

## Member maps and live sharing

In a group chat, choose **Member locations on map** to see shared positions on the built-in offline map. A one-time pin shows the member’s last shared position. Select a named pin to see when it was shared, or switch to **List**. A live position appears when a member sends an update. Opening an external map asks for confirmation because the map provider may receive the selected coordinates. [iPhone member map in Simplified Chinese](../screenshots/location/ios/zh/group_member_map.png).

In a supported direct or group chat, choose **Share live location**, select online recipients and pick a duration of 5, 15 or 30 minutes. You can select up to 32 group members. The default uses an approximate one-kilometre grid. You can enable precise location for this share. Recipients open the location view to receive updates. Choose **Stop sharing** to end the session early. Sharing also stops when the app goes into the background or its window is hidden.

## People nearby

To discover people, also enable **Visible to people nearby**, accept the
privacy notice with **Turn on nearby visibility**, then open **People nearby** from Contacts, Add friend or
Location settings. It shares a display name and coordinates rounded to about
100 m in public Tox groups for the area. Anyone who joins one of those groups
can receive this data regardless of their actual location. A location-enabled
device can use the grid tool without joining discovery. No location directory server is
used. Nearby uses Toxee's `toxee/nearby/v1` protocol and can discover compatible
clients. Discovery cells are transport only; they do not become chat groups
or appear in message history. [macOS visibility prompt in Simplified Chinese](../screenshots/location/macos/zh/nearby_consent.png).

**Say hi** sends an encrypted intent to one selected peer after confirmation
that your Tox ID will be shared. The recipient can decline or send a Tox
friend request; the initiator then explicitly accepts it in the request inbox.
A matched reply shows both its nearby name and sender public key. Names,
coordinates and possession of a request nonce do not certify a real-world
identity. Nearby blocking hides a temporary discovery identity for the current
session; chat/contact blocking remains separate.

Location settings show whether approximate location is currently being shared.
After you close People nearby, the setting shows when sharing will end at the latest.
Discovery stops on backgrounding, hiding the app, disabling either switch,
closing the Tox session or replacing an identity. Closing the nearby page
stops discovery after five minutes; reopening cancels that timeout. Resume
restarts only while a nearby page is open. Deleting or replacing an identity
clears its location consent. Unsent coordinates, temporary discovery keys and nearby visibility are not included in exported backups. Explicitly sent/received location messages are saved in chat history and its backups.

The app uses `LocationSource` for device permission and position access. The
SDK-free `NearbyTransportProvider` capability supplies one-session transports;
`packages/ditmesh_chat` guards native calls against retired sessions. Android
uses framework LocationManager and asks for coarse/fine foreground permission;
Apple bundles localized usage descriptions, macOS has the location entitlement,
and iOS bypasses the always-location permission. Linux uses GeoClue, which
applies system policy when a position is requested. Windows uses the system
location provider. Permission denial and provider failures show localized
recovery actions.

Validation: `flutter test test/nearby` from `apps/ditmesh`; backend transport
coverage is `packages/ditmesh_chat/test/nearby_transport_test.dart`. The app's
localization, SDK import and file-size guards apply to this feature too.
