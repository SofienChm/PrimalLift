import 'dart:convert';

import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Settings of the device. Every save is recorded in [DocSyncMarks] so the
/// sync engine uploads the synced part to the signed-in account.
class LocalSettingsRepository implements SettingsRepository {
  LocalSettingsRepository(this._prefs, {DocSyncMarks? marks}) : _marks = marks;

  static const _key = 'app_settings';

  /// Cloud document id of the settings.
  static const kind = 'settings';

  final SharedPreferences _prefs;
  final DocSyncMarks? _marks;

  @override
  AppSettings load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return const AppSettings();
    try {
      return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } on Object {
      // Corrupt or outdated data must never block app start.
      return const AppSettings();
    }
  }

  @override
  Future<void> save(AppSettings settings) async {
    await _prefs.setString(_key, jsonEncode(settings.toJson()));
    await _marks?.changed(kind, uid: null);
  }
}
