/// Turns analytics and crash reporting on or off. Kept behind an interface so
/// the domain and tests never depend on Firebase.
abstract interface class TelemetryGateway {
  Future<void> setAnalyticsEnabled({required bool enabled});
  Future<void> setCrashReportsEnabled({required bool enabled});
}
