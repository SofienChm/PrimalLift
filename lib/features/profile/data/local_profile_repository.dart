import 'dart:convert';

import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/profile/domain/profile_repository.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Stores one profile per user id on the device. Every save is recorded in
/// [DocSyncMarks] so the sync engine uploads it.
class LocalProfileRepository implements ProfileRepository {
  LocalProfileRepository(this._prefs, {DocSyncMarks? marks}) : _marks = marks;

  /// Cloud document id of the profile.
  static const kind = 'profile';

  final SharedPreferences _prefs;
  final DocSyncMarks? _marks;

  String _key(String uid) => 'profile_$uid';

  @override
  UserProfile load(String uid) {
    final raw = _prefs.getString(_key(uid));
    if (raw == null) return const UserProfile();
    try {
      return UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      return const UserProfile();
    }
  }

  @override
  Future<void> save(String uid, UserProfile profile) async {
    await _prefs.setString(_key(uid), jsonEncode(profile.toJson()));
    await _marks?.changed(kind, uid: uid);
  }
}
