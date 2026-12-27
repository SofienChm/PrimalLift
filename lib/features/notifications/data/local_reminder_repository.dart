import 'dart:convert';

import 'package:primallift/features/notifications/domain/reminder_scheduler.dart';
import 'package:primallift/features/notifications/domain/reminder_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// [ReminderRepository] in SharedPreferences. Not synced on purpose.
class LocalReminderRepository implements ReminderRepository {
  LocalReminderRepository(this._prefs);

  static const _key = 'workout_reminders';

  final SharedPreferences _prefs;

  @override
  ReminderSettings load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return const ReminderSettings();
    try {
      return ReminderSettings.fromJson(jsonDecode(raw) as Map<String, Object?>);
    } on Object {
      // Corrupt data must never block the app.
      return const ReminderSettings();
    }
  }

  @override
  Future<void> save(ReminderSettings settings) =>
      _prefs.setString(_key, jsonEncode(settings.toJson()));
}
