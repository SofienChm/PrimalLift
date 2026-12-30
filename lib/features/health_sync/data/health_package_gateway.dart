import 'dart:io';

import 'package:health/health.dart';
import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';

/// Whether this build may use HealthKit. Needs the HealthKit entitlement
/// (`ios/Runner/Runner.entitlements`) and an App Store provisioning profile
/// that includes it (renewed 2026-12-30); without them every HealthKit call
/// fails, so set this to false to hide Apple Health on iOS.
const healthKitEnabled = true;

/// [HealthGateway] over the `health` package. Writes workouts; reads only
/// active calories and steps, each behind its own permission.
class HealthPackageGateway implements HealthGateway {
  HealthPackageGateway([Health? health]) : _health = health ?? Health();

  final Health _health;
  Future<void>? _configured;

  static const List<HealthDataType> _types = [HealthDataType.WORKOUT];
  static const List<HealthDataAccess> _access = [HealthDataAccess.WRITE];
  static const List<HealthDataType> _readTypes = [
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.STEPS,
  ];
  static const List<HealthDataAccess> _readAccess = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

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

  @override
  Future<bool> requestReadPermission() async {
    await _ready();
    return _health.requestAuthorization(_readTypes, permissions: _readAccess);
  }

  @override
  Future<HealthDayData> readActivity(DateTime start, DateTime end) async {
    await _ready();
    final points = await _health.getHealthDataFromTypes(
      types: _readTypes,
      startTime: start,
      endTime: end,
    );
    List<HealthSample> of(HealthDataType type) => [
      for (final p in points)
        if (p.value case NumericHealthValue(
          :final numericValue,
        ) when p.type == type)
          HealthSample(
            value: numericValue.toDouble(),
            start: p.dateFrom,
            end: p.dateTo,
            sourceId: p.sourceId,
            deviceModel: p.deviceModel,
          ),
    ];
    return HealthDayData(
      activeKcal: of(HealthDataType.ACTIVE_ENERGY_BURNED),
      steps: of(HealthDataType.STEPS),
    );
  }
}
