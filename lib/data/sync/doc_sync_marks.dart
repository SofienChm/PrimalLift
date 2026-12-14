import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Sync state of one kind of local document.
class DocMark {
  const DocMark({
    required this.owner,
    required this.updatedAt,
    required this.pending,
  });

  factory DocMark.fromJson(Map<String, dynamic> json) => DocMark(
    owner: json['owner'] as String?,
    updatedAt: DateTime.parse(json['updatedAt'] as String),
    pending: json['pending'] as bool,
  );

  /// Account the value belongs to; null when it was never synced.
  final String? owner;

  /// Time of the last change (local edit or applied cloud version), UTC.
  final DateTime updatedAt;

  /// True while the last local edit has not been uploaded.
  final bool pending;

  Map<String, Object?> toJson() => {
    'owner': owner,
    'updatedAt': updatedAt.toUtc().toIso8601String(),
    'pending': pending,
  };
}

/// Records when small documents change on the device, next to their values
/// in SharedPreferences. Repositories call [changed] on every save.
class DocSyncMarks {
  DocSyncMarks(this._prefs, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final SharedPreferences _prefs;
  final DateTime Function() _clock;

  /// [uid] null means the document is kept once per device.
  String _key(String kind, String? uid) => 'sync_mark.$kind.${uid ?? 'device'}';

  String _cursorKey(String uid) => 'sync_cursor.state.$uid';

  DocMark? read(String kind, {required String? uid}) {
    final raw = _prefs.getString(_key(kind, uid));
    if (raw == null) return null;
    try {
      return DocMark.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      // Unreadable: treated as never synced, so the cloud copy wins.
      return null;
    }
  }

  Future<void> write(String kind, DocMark mark, {required String? uid}) =>
      _prefs.setString(_key(kind, uid), jsonEncode(mark.toJson()));

  /// Marks a local edit, to be uploaded. A device-level document keeps its
  /// owner: the edit goes to the account it was last synced with.
  Future<void> changed(String kind, {required String? uid}) => write(
    kind,
    DocMark(
      owner: uid ?? read(kind, uid: null)?.owner,
      updatedAt: _clock().toUtc(),
      pending: true,
    ),
    uid: uid,
  );

  String? cursor(String uid) => _prefs.getString(_cursorKey(uid));

  Future<void> setCursor(String uid, String cursor) =>
      _prefs.setString(_cursorKey(uid), cursor);
}
