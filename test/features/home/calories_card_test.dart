import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_providers.dart';
import 'package:primallift/features/home/presentation/widgets/calories_card.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/calorie_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../health_sync/fake_health_gateway.dart';
import '../workouts/fake_workout_repository.dart';

final _now = DateTime(2026, 12, 28, 18);
final _today = DateTime(2026, 12, 28);

Future<FakeHealthGateway> _pump(
  WidgetTester tester, {
  double? bodyWeightKg = 70,
  bool readCalories = false,
  HealthDayData activity = const HealthDayData(),
  HealthAvailability availability = HealthAvailability.available,
  FakeWorkoutRepository? workouts,
}) async {
  SharedPreferences.setMockInitialValues({
    'health_calories_enabled': readCalories,
  });
  final prefs = await SharedPreferences.getInstance();
  final gateway = FakeHealthGateway(available: availability)
    ..activity = activity;

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => _now),
        currentUserIdProvider.overrideWithValue('u1'),
        workoutRepositoryProvider.overrideWithValue(
          workouts ?? FakeWorkoutRepository(),
        ),
        healthGatewayProvider.overrideWithValue(gateway),
        bodyWeightKgProvider.overrideWithValue(bodyWeightKg),
      ],
      child: const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: CaloriesCard()),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return gateway;
}

Future<FakeWorkoutRepository> _benchToday() async {
  final workouts = FakeWorkoutRepository();
  // 4 sets × (45 s + 90 s rest) = 0.15 h; 5 × 70 kg × 0.15 h = 52.5 kcal.
  await workouts.saveSession('u1', 'bench', _today, [
    for (var i = 0; i < 4; i++) (weightKg: 40, reps: 8),
  ]);
  return workouts;
}

void main() {
  testWidgets('nothing yet: invites to log and to connect', (tester) async {
    await _pump(tester);

    expect(find.text('Calories today'), findsOneWidget);
    expect(
      find.text('Log a workout to see the calories you burn.'),
      findsOneWidget,
    );
    expect(find.text('Count your whole day with Health Connect.'), findsOne);
    expect(find.text('Connect'), findsOneWidget);
  });

  testWidgets('no body weight: asks for it first', (tester) async {
    await _pump(tester, bodyWeightKg: null, workouts: await _benchToday());

    expect(find.textContaining('kcal'), findsNothing);
    expect(find.text('Add my weight'), findsOneWidget);
    expect(find.text('Connect'), findsNothing);
  });

  testWidgets('workout logged: shows the estimate', (tester) async {
    await _pump(tester, workouts: await _benchToday());

    expect(find.text('≈ 53 kcal'), findsOneWidget);
    expect(find.text('Workout estimate'), findsOneWidget);
  });

  testWidgets('reading on, watch data: the watch count only', (tester) async {
    final gateway = await _pump(
      tester,
      readCalories: true,
      workouts: await _benchToday(),
      activity: HealthDayData(
        activeKcal: [
          HealthSample(
            value: 480,
            start: _today,
            end: _now,
            sourceId: 'com.apple.health',
            deviceModel: 'Watch',
          ),
        ],
      ),
    );

    expect(gateway.reads, 1);
    expect(find.text('≈ 480 kcal'), findsOneWidget);
    expect(find.text('From your watch'), findsOneWidget);
    expect(find.text('Connect'), findsNothing);
  });

  testWidgets('reading on, phone data: phone + estimate', (tester) async {
    await _pump(
      tester,
      readCalories: true,
      workouts: await _benchToday(),
      activity: HealthDayData(
        activeKcal: [
          HealthSample(
            value: 200,
            start: _today,
            end: _today.add(const Duration(hours: 8)),
            sourceId: 'com.sec.android.app.shealth',
          ),
        ],
      ),
    );

    expect(find.text('≈ 253 kcal'), findsOneWidget);
    expect(find.text('Phone activity + workout estimate'), findsOneWidget);
  });

  testWidgets('no health app on this phone: no connect hint', (tester) async {
    await _pump(tester, availability: HealthAvailability.unsupported);

    expect(find.text('Connect'), findsNothing);
  });
}
