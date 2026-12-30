import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/settings/data/firebase_telemetry_gateway.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';
import 'package:primallift/features/settings/domain/telemetry_gateway.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in `bootstrap` once preferences are loaded.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPreferencesProvider not overridden'),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) {
    final prefs = ref.watch(sharedPreferencesProvider);
    return LocalSettingsRepository(prefs, marks: DocSyncMarks(prefs));
  },
);

final telemetryGatewayProvider = Provider<TelemetryGateway>(
  (ref) => FirebaseTelemetryGateway(),
);

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(settingsRepositoryProvider).load();

  Future<void> setWeightUnit(WeightUnit unit) =>
      _update(state.copyWith(weightUnit: unit));

  Future<void> setThemeMode(AppThemeMode mode) =>
      _update(state.copyWith(themeMode: mode));

  /// Pass null to follow the system language.
  Future<void> setLanguage(String? languageCode) =>
      _update(state.copyWith(languageCode: languageCode));

  Future<void> setAnalyticsConsent({required bool enabled}) async {
    await ref
        .read(telemetryGatewayProvider)
        .setAnalyticsEnabled(enabled: enabled);
    await _update(state.copyWith(analyticsConsent: enabled));
  }

  Future<void> setCrashReportsConsent({required bool enabled}) async {
    await ref
        .read(telemetryGatewayProvider)
        .setCrashReportsEnabled(enabled: enabled);
    await _update(state.copyWith(crashReportsConsent: enabled));
  }

  Future<void> setRestSeconds(int seconds) =>
      _update(state.copyWith(restSeconds: seconds));

  /// Clamped to 1–7 training days per week.
  Future<void> setWeeklyGoal(int days) async {
    final clamped = days.clamp(1, 7);
    await _update(state.copyWith(weeklyGoal: clamped));
    unawaited(
      ref.read(analyticsProvider).log(AnalyticsEvent.weeklyGoalSet(clamped)),
    );
  }

  Future<void> markRestAlertsAsked() =>
      _update(state.copyWith(restAlertsAsked: true));

  Future<void> markSummaryGuestPromptShown() =>
      _update(state.copyWith(summaryGuestPromptShown: true));

  /// Saves the equipment owned at home; an empty set means bodyweight only.
  /// Stored in declaration order so the saved value is stable.
  Future<void> setHomeEquipment(Set<Equipment> owned) => _update(
    state.copyWith(
      homeEquipment: Equipment.values.where(owned.contains).toList(),
    ),
  );

  Future<void> _update(AppSettings next) async {
    state = next;
    await ref.read(settingsRepositoryProvider).save(next);
  }
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(
  SettingsNotifier.new,
);

final themeModeProvider = Provider<ThemeMode>(
  (ref) => switch (ref.watch(settingsProvider.select((s) => s.themeMode))) {
    AppThemeMode.system => ThemeMode.system,
    AppThemeMode.dark => ThemeMode.dark,
    AppThemeMode.light => ThemeMode.light,
  },
);

/// Null means "follow the system locale".
final localeProvider = Provider<Locale?>((ref) {
  final code = ref.watch(settingsProvider.select((s) => s.languageCode));
  return code == null ? null : Locale(code);
});
