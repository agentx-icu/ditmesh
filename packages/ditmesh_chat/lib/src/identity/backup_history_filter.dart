part of 'backup_snapshot.dart';

/// Redacts queued rows from a native history file. A durable receipt beats
/// a stale queue entry and keeps the delivered row in history. When
/// [delivered] is supplied, also collect those matching queue entries.
(Uint8List, int) _withoutQueuedHistory(
  String relPath,
  Uint8List bytes,
  List<QueuedRow> queued, {
  Set<QueuedRow>? delivered,
}) {
  if (queued.isEmpty) return (bytes, 0);
  const archiveSuffix = '.archive.jsonl';
  if (relPath.endsWith(archiveSuffix)) {
    // Archive rows omit the C2C conversation, but each file belongs to
    // exactly one conversation and uses its normalized history filename.
    final name = p.url.basename(relPath);
    final conversation = name.substring(0, name.length - archiveSuffix.length);
    final mine = _queuedFor(conversation, queued, filename: true);
    return mine.isEmpty ? (bytes, 0) : _filterJsonl(bytes, mine, delivered);
  }
  if (!relPath.endsWith('.json')) return (bytes, 0);
  final Object? decoded;
  try {
    decoded = jsonDecode(utf8.decode(bytes));
  } on FormatException {
    return (bytes, 0);
  }
  final (mine, rows) = switch (decoded) {
    final List rows => (
      _queuedFor(
        p.url.basenameWithoutExtension(relPath),
        queued,
        filename: true,
      ),
      rows,
    ),
    final Map history when history['messages'] is List => (
      _queuedFor('${history['conversationId'] ?? ''}', queued),
      history['messages'] as List,
    ),
    _ => (const <QueuedRow>[], const <Object?>[]),
  };
  if (mine.isEmpty) return (bytes, 0);
  final kept = rows.where((r) => !_isQueuedRow(r, mine, delivered)).toList();
  if (kept.length == rows.length) return (bytes, 0);
  final out = decoded is Map
      ? (Map<String, Object?>.from(decoded)..['messages'] = kept)
      : kept;
  return (
    Uint8List.fromList(utf8.encode(jsonEncode(out))),
    rows.length - kept.length,
  );
}

(Uint8List, int) _filterJsonl(
  Uint8List bytes,
  List<QueuedRow> queued,
  Set<QueuedRow>? delivered,
) {
  final String text;
  try {
    text = utf8.decode(bytes);
  } on FormatException {
    return (bytes, 0);
  }
  var removed = 0;
  final kept = <String>[];
  for (final line in const LineSplitter().convert(text)) {
    Object? row;
    try {
      row = line.trim().isEmpty ? null : jsonDecode(line);
    } on FormatException {
      row = null;
    }
    if (_isQueuedRow(row, queued, delivered)) {
      removed++;
      continue;
    }
    kept.add(line);
  }
  if (removed == 0) return (bytes, 0);
  final joined = kept.isEmpty ? '' : '${kept.join('\n')}\n';
  return (Uint8List.fromList(utf8.encode(joined)), removed);
}

List<QueuedRow> _queuedFor(
  String historyId,
  List<QueuedRow> all, {
  bool filename = false,
}) {
  final normalize = filename
      ? ConversationIdUtils.sanitizeForFilename
      : ConversationIdUtils.normalize;
  final id = normalize(historyId).toUpperCase();
  return all.where((q) => normalize(q.historyId).toUpperCase() == id).toList();
}

bool _isQueuedRow(
  Object? row,
  List<QueuedRow> queued,
  Set<QueuedRow>? delivered,
) {
  if (row is! Map || row['isSelf'] != true) return false;
  final id = row['msgID'];
  final exact = queued.where((q) => q.msgId != null && q.msgId == id).toList();
  final at = DateTime.tryParse('${row['timestamp']}');
  final kind = chatMessageContentKindFromJson(row['contentKind']);
  final matches = exact.isNotEmpty || at == null
      ? exact
      : queued
            .where(
              (q) =>
                  q.msgId == null &&
                  at.millisecondsSinceEpoch ==
                      q.queuedAt.millisecondsSinceEpoch &&
                  row['text'] == q.text &&
                  kind == q.contentKind,
            )
            .toList();
  if (matches.isEmpty) return false;
  if (row['isReceived'] == true || row['isRead'] == true) {
    // Exact IDs can represent duplicate copies of the same queue row, but
    // a legacy receipt cannot disambiguate two same-instant messages.
    if (exact.isNotEmpty || matches.length == 1) delivered?.addAll(matches);
    return false;
  }
  return true;
}
