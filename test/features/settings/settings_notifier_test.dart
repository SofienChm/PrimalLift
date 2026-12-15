import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/domain/app_language.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_telemetry_gateway.dart';

Future<(ProviderContainer, FakeTelemetryGateway, SharedPreferences)> _setup([
  Map<String, Object> initial = const {},
]) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  final telemetry = FakeTelemetryGateway();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      telemetryGatewayProvider.overrideWithValue(telemetry),
    ],
  );
  addTearDown(container.dispose);
  return (container, telemetry, prefs);
}

void main() {
  test('defaults: dark, kg, no language chosen yet, telemetry off', () async {
    final (container, _, _) = await _setup();
    final settings = container.read(settingsProvider);

    expect(settings.weightUnit, WeightUnit.kg);
    expect(settings.themeMode, AppThemeMode.dark);
    expect(settings.languageCode, isNull);
    expect(settings.analyticsConsent, isFalse);
    expect(settings.crashReportsConsent, isFalse);
    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(container.read(localeProvider), isNull);
  });

  test('changes are persisted and reloaded', () async {
    final (container, _, prefs) = await _setup();
    final notifier = container.read(settingsProvider.notifier);

    await notifier.setWeightUnit(WeightUnit.lb);
    await notifier.setLanguage(AppLanguage.french);
    await notifier.setThemeMode(AppThemeMode.light);

    final reloaded = LocalSettingsRepository(prefs).load();
    expect(reloaded.weightUnit, WeightUnit.lb);
    expect(reloaded.languageCode, 'fr');
    expect(reloaded.themeMode, AppThemeMode.light);
    expect(container.read(localeProvider), const Locale('fr'));
    expect(container.read(themeModeProvider), ThemeMode.light);
  });

  test('Italian can be chosen', () async {
    final (container, _, _) = await _setup();

    await container
        .read(settingsProvider.notifier)
        .setLanguage(AppLanguage.italian);

    expect(container.read(settingsProvider).languageCode, 'it');
    expect(container.read(localeProvider), const Locale('it'));
  });

  test('consent switches update the telemetry gateway', () async {
    final (container, telemetry, _) = await _setup();
    final notifier = container.read(settingsProvider.notifier);

    await notifier.setAnalyticsConsent(enabled: true);
    await notifier.setCrashReportsConsent(enabled: true);

    expect(telemetry.analyticsEnabled, isTrue);
    expect(telemetry.crashReportsEnabled, isTrue);
    expect(container.read(settingsProvider).analyticsConsent, isTrue);

    await notifier.setAnalyticsConsent(enabled: false);
    expect(telemetry.analyticsEnabled, isFalse);
  });

  test('corrupt stored data falls back to defaults', () async {
    final (container, _, _) = await _setup({'app_settings': '{not json'});

    expect(container.read(settingsProvider), const AppSettings());
  });

  test('rest timer: 90 s by default, saved when changed', () async {
    final (container, _, prefs) = await _setup();
    expect(container.read(settingsProvider).restSeconds, 90);
    expect(container.read(settingsProvider).restAlertsAsked, isFalse);

    final notifier = container.read(settingsProvider.notifier);
    await notifier.setRestSeconds(120);
    await notifier.markRestAlertsAsked();

    final reloaded = LocalSettingsRepository(prefs).load();
    expect(reloaded.restSeconds, 120);
    expect(reloaded.restAlertsAsked, isTrue);
  });

  test('home equipment: unset by default, saved in a stable order', () async {
    final (container, _, prefs) = await _setup();
    expect(container.read(settingsProvider).homeEquipment, isNull);

    final notifier = container.read(settingsProvider.notifier);
    await notifier.setHomeEquipment({Equipment.bench, Equipment.dumbbells});
    expect(LocalSettingsRepository(prefs).load().homeEquipment, [
      Equipment.dumbbells,
      Equipment.bench,
    ]);

    // Bodyweight only is a choice, distinct from "never chose".
    await notifier.setHomeEquipment({});
    expect(LocalSettingsRepository(prefs).load().homeEquipment, isEmpty);
  });
}
