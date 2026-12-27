import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/health_sync/data/health_package_gateway.dart';
import 'package:primallift/features/health_sync/data/local_health_sync_repository.dart';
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
    return true;
  }
}

final healthSyncProvider = NotifierProvider<HealthSyncNotifier, bool>(
  HealthSyncNotifier.new,
);

/// "Apple Health" on iOS, "Health Connect" elsewhere.
String healthAppName(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  return Theme.of(context).platform == TargetPlatform.iOS
      ? l10n.healthAppleHealth
      : l10n.healthHealthConnect;
}
