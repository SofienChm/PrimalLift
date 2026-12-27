import 'package:primallift/features/notifications/domain/reminder_settings.dart';

/// Localized text of a workout reminder, given by the UI layer.
typedef ReminderText = ({String title, String body, String channelName});

/// Shows workout reminders as local notifications (no push server).
abstract interface class ReminderScheduler {
  /// Asks the system for permission to notify; true when granted.
  Future<bool> requestPermission();

  /// Replaces every scheduled reminder with one at each of [times].
  Future<void> replaceAll(List<DateTime> times, ReminderText text);

  /// Removes every scheduled reminder.
  Future<void> cancelAll();
}

/// Stores [ReminderSettings] on this device.
abstract interface class ReminderRepository {
  ReminderSettings load();
  Future<void> save(ReminderSettings settings);
}
