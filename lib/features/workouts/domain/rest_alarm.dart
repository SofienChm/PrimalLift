/// User-facing texts of the rest-over alert, already localized.
typedef RestAlarmText = ({String title, String body, String channelName});

/// Alerts the user when a rest ends while the app is in the background or
/// killed. The in-app timer does not depend on it.
abstract interface class RestAlarm {
  /// Asks the system for permission to show notifications. Returns whether
  /// it was granted.
  Future<bool> requestPermission();

  /// Schedules the alert at [at], replacing any pending one.
  Future<void> schedule(DateTime at, RestAlarmText text);

  /// Cancels the pending alert, if any.
  Future<void> cancel();
}
