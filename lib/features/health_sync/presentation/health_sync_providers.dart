import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/health_sync/data/health_package_gateway.dart';
import 'package:primallift/features/health_sync/data/local_health_sync_repository.dart';
import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

/// Override with a fake in tests.
final healthGatewayProvider = Provider<HealthGateway>(
  (ref) => HealthPackageGateway(),
);

final healthSyncRepositoryProvider = Provider<HealthSyncRepository>(
  (ref) => LocalHealthSyncRepository(ref.watch(sharedPreferencesProvider)),
);

/// Whether this phone can save workouts to a health app. Any failure means
/// unsupported: health sync is optional and never breaks the app.
final healthAvailabilityProvider = FutureProvider<HealthAvailability>((
  ref,
) async {
  try {
    return await ref.watch(healthGatewayProvider).availability();
  } on Object {
    return HealthAvailability.unsupported;
  }
});

/// Whether completed workouts are saved to the health app (per device).
class HealthSyncNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(healthSyncRepositoryProvider).enabled;

  /// Turning it on asks the health app first. Returns false, and stays
  /// off, when it refuses.
  Future<bool> setEnabled({required bool enabled}) async {
    final repo = ref.read(healthSyncRepositoryProvider);
    if (enabled) {
      bool allowed;
      try {
        allowed = await ref.read(healthGatewayProvider).requestPermission();
      } on Object {
        allowed = false;
      }
      if (!allowed) return false;
    } else {
      // Turned on again later, today's workout is written again.
      await repo.setTracked(null);
    }
    state = enabled;
    await repo.setEnabled(enabled: enabled);
    if (enabled) {
      unawaited(
        ref
            .read(analyticsProvider)
            .log(const AnalyticsEvent.healthSyncEnabled()),
      );
    }
    return true;
  }
}

final healthSyncProvider = NotifierProvider<HealthSyncNotifier, bool>(
  HealthSyncNotifier.new,
);

/// Whether today's calories are read from the health app (per device).
class HealthCaloriesNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(healthSyncRepositoryProvider).caloriesEnabled;

  /// Turning it on asks the health app first. Returns false, and stays
  /// off, when it refuses.
  Future<bool> setEnabled({required bool enabled}) async {
    if (enabled) {
      bool allowed;
      try {
        allowed = await ref.read(healthGatewayProvider).requestReadPermission();
      } on Object {
        allowed = false;
      }
      if (!allowed) return false;
    }
    state = enabled;
    await ref
        .read(healthSyncRepositoryProvider)
        .setCaloriesEnabled(enabled: enabled);
    if (enabled) {
      unawaited(
        ref
            .read(analyticsProvider)
            .log(const AnalyticsEvent.healthCaloriesEnabled()),
      );
    }
    return true;
  }
}

final healthCaloriesProvider = NotifierProvider<HealthCaloriesNotifier, bool>(
  HealthCaloriesNotifier.new,
);

/// Today's active calories and steps from the health app, from midnight to
/// now; null when reading is off or fails. Read again when invalidated
/// (Home does so on app resume).
final FutureProvider<HealthDayData?> healthTodayActivityProvider =
    FutureProvider.autoDispose<HealthDayData?>((
      ref,
    ) async {
      if (!ref.watch(healthCaloriesProvider)) return null;
      final availability = await ref.watch(healthAvailabilityProvider.future);
      if (availability != HealthAvailability.available) return null;
      final now = ref.read(clockProvider)();
      try {
        return await ref
            .read(healthGatewayProvider)
            .readActivity(DateTime(now.year, now.month, now.day), now);
      } on Object {
        // Calories from the health app are optional: fall back to the estimate.
        return null;
      }
    });

/// "Apple Health" on iOS, "Health Connect" elsewhere.
String healthAppName(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return Theme.of(context).platform == TargetPlatform.iOS
      ? l10n.healthAppleHealth
      : l10n.healthHealthConnect;
}
