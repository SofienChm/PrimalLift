import 'dart:io';

import 'package:health/health.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';

/// Whether this build may use HealthKit. Off until the HealthKit capability
/// is on the Runner target and in the App Store provisioning profile
/// (docs/ios_health_and_widget_setup.md): without it every HealthKit call
/// fails, so Apple Health is hidden on iOS.
const healthKitEnabled = false;

/// [HealthGateway] over the `health` package. Only workouts are written;
/// nothing is read.
class HealthPackageGateway implements HealthGateway {
  HealthPackageGateway([Health? health]) : _health = health ?? Health();

  final Health _health;
  Future<void>? _configured;

  static const List<HealthDataType> _types = [HealthDataType.WORKOUT];
  static const List<HealthDataAccess> _access = [HealthDataAccess.WRITE];

  bool get _supported =>
      Platform.isAndroid || (Platform.isIOS && healthKitEnabled);

  Future<void> _ready() => _configured ??= _health.configure();

  @override
  Future<HealthAvailability> availability() async {
    if (!_supported) return HealthAvailability.unsupported;
    if (Platform.isIOS) return HealthAvailability.available;
    final status = await _health.getHealthConnectSdkStatus();
    return switch (status) {
      HealthConnectSdkStatus.sdkAvailable => HealthAvailability.available,
      HealthConnectSdkStatus.sdkUnavailableProviderUpdateRequired =>
        HealthAvailability.needsInstall,
      // Android 13 and lower without the Health Connect app.
      _ => HealthAvailability.needsInstall,
    };
  }

  @override
  Future<bool> requestPermission() async {
    await _ready();
    return _health.requestAuthorization(_types, permissions: _access);
  }

  @override
  Future<void> openInstall() => _health.installHealthConnect();

  @override
  Future<bool> writeWorkout(
    HealthWorkout workout, {
    required String title,
  }) async {
    await _ready();
    return _health.writeWorkoutData(
      activityType: Platform.isIOS
          ? HealthWorkoutActivityType.TRADITIONAL_STRENGTH_TRAINING
          : HealthWorkoutActivityType.STRENGTH_TRAINING,
      start: workout.start,
      end: workout.end,
      title: title,
      recordingMethod: RecordingMethod.manual,
      clientRecordId: workout.syncId,
      clientRecordVersion: workout.version.toDouble(),
      metadata: WorkoutMetadata(
        workoutBrandName: 'PrimalLift',
        indoorWorkout: true,
        syncIdentifier: workout.syncId,
        syncVersion: workout.version,
      ),
    );
  }

  @override
  Future<bool> deleteWorkouts(DateTime day) async {
    await _ready();
    // Each platform deletes only the records this app wrote.
    return _health.delete(
      type: HealthDataType.WORKOUT,
      startTime: day,
      endTime: DateTime(day.year, day.month, day.day + 1),
    );
  }
}
