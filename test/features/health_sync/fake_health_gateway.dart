import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';

/// Records what would reach the health app.
class FakeHealthGateway implements HealthGateway {
  FakeHealthGateway({
    this.available = HealthAvailability.available,
    this.allow = true,
  });

  HealthAvailability available;
  bool allow;
  int permissionRequests = 0;
  int readPermissionRequests = 0;

  /// What [readActivity] returns.
  HealthDayData activity = const HealthDayData();
  int reads = 0;
  int installs = 0;
  final List<HealthWorkout> written = [];
  final List<DateTime> deleted = [];

  @override
  Future<HealthAvailability> availability() async => available;

  @override
  Future<bool> requestPermission() async {
    permissionRequests++;
    return allow;
  }

  @override
  Future<void> openInstall() async => installs++;

  @override
  Future<bool> writeWorkout(
    HealthWorkout workout, {
    required String title,
  }) async {
    written.add(workout);
    return true;
  }

  @override
  Future<bool> deleteWorkouts(DateTime day) async {
    deleted.add(day);
    return true;
  }

  @override
  Future<bool> requestReadPermission() async {
    readPermissionRequests++;
    return allow;
  }

  @override
  Future<HealthDayData> readActivity(DateTime start, DateTime end) async {
    reads++;
    return activity;
  }
}
