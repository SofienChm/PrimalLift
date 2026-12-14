import 'dart:convert';

import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Keeps the active program of each user on the device, like the profile.
/// Every save is recorded in [DocSyncMarks] so the sync engine uploads it.
class LocalActiveProgramRepository implements ActiveProgramRepository {
  LocalActiveProgramRepository(this._prefs, {DocSyncMarks? marks})
    : _marks = marks;

  /// Cloud document id of the active program.
  static const kind = 'program';

  final SharedPreferences _prefs;
  final DocSyncMarks? _marks;

  String _key(String uid) => 'active_program_$uid';

  @override
  ActiveProgram? load(String userId) {
    final raw = _prefs.getString(_key(userId));
    if (raw == null) return null;
    try {
      return ActiveProgram.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      // Unreadable data (e.g. an older format) means no active program.
      return null;
    }
  }

  @override
  Future<void> save(String userId, ActiveProgram? program) async {
    if (program == null) {
      await _prefs.remove(_key(userId));
    } else {
      await _prefs.setString(_key(userId), jsonEncode(program.toJson()));
    }
    await _marks?.changed(kind, uid: userId);
  }
}
