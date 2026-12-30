import 'dart:convert';

import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [HealthSyncRepository] in SharedPreferences: health access is granted
/// per device, so none of it is synced.
class LocalHealthSyncRepository implements HealthSyncRepository {
  LocalHealthSyncRepository(this._prefs);

  static const _enabledKey = 'health_sync_enabled';
  static const _dayKey = 'health_sync_day';
  static const _caloriesKey = 'health_calories_enabled';

  final SharedPreferences _prefs;

  @override
  bool get enabled => _prefs.getBool(_enabledKey) ?? false;

  @override
  Future<void> setEnabled({required bool enabled}) =>
      _prefs.setBool(_enabledKey, enabled);

  @override
  TrackedHealthDay? get tracked {
    final raw = _prefs.getString(_dayKey);
    if (raw == null) return null;
    try {
      return TrackedHealthDay.fromJson(jsonDecode(raw));
    } on FormatException {
      return null;
    }
  }

  @override
  Future<void> setTracked(TrackedHealthDay? day) => day == null
      ? _prefs.remove(_dayKey)
      : _prefs.setString(_dayKey, jsonEncode(day.toJson()));

  @override
  bool get caloriesEnabled => _prefs.getBool(_caloriesKey) ?? false;

  @override
  Future<void> setCaloriesEnabled({required bool enabled}) =>
      _prefs.setBool(_caloriesKey, enabled);
}
