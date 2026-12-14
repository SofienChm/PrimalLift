/// A small piece of user data (profile, settings, active program) kept on the
/// device and mirrored as one cloud document.
abstract interface class SyncedDoc {
  /// Cloud document id, e.g. `profile`.
  String get kind;

  /// True when the device keeps one copy per user; false when it keeps one
  /// for the device (settings), which then follows whoever is signed in.
  bool get perUser;

  /// The synced fields of the local value, or null when there is none.
  Map<String, Object?>? read(String uid);

  /// Replaces the local value with the cloud one (null = none). Fields that
  /// are not synced (e.g. consent, photo file) are kept.
  Future<void> write(String uid, Map<String, Object?>? data);
}

/// A [SyncedDoc] as stored in the cloud.
class RemoteDoc {
  const RemoteDoc({
    required this.kind,
    required this.data,
    required this.updatedAt,
  });

  final String kind;
  final Map<String, Object?>? data;

  /// Client time of the change; decides conflicts (last write wins).
  final DateTime updatedAt;
}

/// Changes read from the cloud.
class DocPullPage {
  const DocPullPage(this.docs, this.cursor);

  final List<RemoteDoc> docs;

  /// Position after the last doc; null when there was no change.
  final String? cursor;
}

/// Cloud copy of a user's [SyncedDoc]s.
abstract interface class DocRemote {
  Future<void> push(String uid, RemoteDoc doc);

  /// Docs changed after [cursor] (all when null), oldest change first.
  Future<DocPullPage> pull(String uid, {String? cursor});
}
