import 'dart:async';

/// Native chat scope. Group identifiers are canonical NGC chat IDs, never
/// local conversation aliases or numeric peer slots.
typedef ChatLiveLocationRoom = ({String id, bool group});

typedef ChatLiveLocationFix = ({
  double latitude,
  double longitude,
  double? accuracyMeters,
  bool approximate,
  DateTime at,
});

typedef ChatLiveLocationSample = ({
  ChatLiveLocationFix fix,
  bool precise,
  DateTime receivedAt,
});

typedef ChatLiveLocationShare = ({
  ChatLiveLocationRoom room,
  Duration duration,
  DateTime startedAt,
  Set<String> audience,
  bool precise,
});

/// Optional feature on a chat service. Absent on unsupported native builds.
abstract interface class ChatLiveLocationProvider {
  ChatLiveLocationSession? createLiveLocation({
    required Future<ChatLiveLocationFix?> Function() locate,
    required Future<bool> Function() canLocate,
  });
}

/// One in-memory sharing and viewing controller tied to a chat session.
abstract interface class ChatLiveLocationSession {
  ChatLiveLocationRoom? roomFor(String conversationId);

  /// Online, authenticated member keys. Null means continuity is unverified.
  Set<String>? eligiblePeers(ChatLiveLocationRoom room);

  /// Invalidates active dialogs when a native membership boundary arrives.
  int get membershipRevision;
  Stream<void> get changes;
  DateTime? get lastSentAt;
  Duration? get remaining;
  bool get hasViewers;
  bool get isViewing;
  ChatLiveLocationShare? get sharing;
  Map<String, ChatLiveLocationSample> get locations;

  void startShare(
    ChatLiveLocationRoom room, {
    required Set<String> audience,
    required Duration duration,
    required bool precise,
  });

  /// Starts a view if at least one selected peer remains eligible.
  bool openView(ChatLiveLocationRoom room, {required Set<String> peers});
  void revokePeer(ChatLiveLocationRoom room, String key);
  void stopShare();
  void closeView();
  void dispose();
}
