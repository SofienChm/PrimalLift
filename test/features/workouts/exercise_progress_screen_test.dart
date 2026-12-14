import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/exercise_progress_screen.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_workout_repository.dart';

class _Settings implements SettingsRepository {
  _Settings(this.settings);

  AppSettings settings;

  @override
  AppSettings load() => settings;

  @override
  Future<void> save(AppSettings s) async => settings = s;
}

final _today = DateTime(2026, 12, 9, 18);

Future<void> _pump(
  WidgetTester tester,
  FakeWorkoutRepository workouts, {
  String exerciseId = 'bench',
  WeightUnit unit = WeightUnit.kg,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        clockProvider.overrideWithValue(() => _today),
        currentUserIdProvider.overrideWithValue('u1'),
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
        workoutRepositoryProvider.overrideWithValue(workouts),
        settingsRepositoryProvider.overrideWithValue(
          _Settings(AppSettings(weightUnit: unit)),
        ),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: ExerciseProgressScreen(exerciseId: exerciseId),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<FakeWorkoutRepository> _bench() async {
  final workouts = FakeWorkoutRepository();
  await workouts.saveSession('u1', 'bench', DateTime(2026, 11, 30), [
    (weightKg: 60, reps: 8),
  ]);
  await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
    (weightKg: 62.5, reps: 8),
    (weightKg: 65, reps: 5),
  ]);
  return workouts;
}

void main() {
  testWidgets('fewer than two sessions: explains what to do', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 8),
    ]);
    await _pump(tester, workouts);

    expect(find.text('Bench Press'), findsOneWidget);
    expect(
      find.text('Log this exercise on at least two days to see your progress.'),
      findsOneWidget,
    );
    expect(find.byType(LineChart), findsNothing);
  });

  testWidgets('charts best weight by default, volume on demand', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, await _bench());

    expect(find.byType(LineChart), findsOneWidget);
    expect(find.text('65 kg'), findsOneWidget);
    expect(find.text('+5 kg since Nov 30'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Best weight chart, from 60 kg to 65 kg'),
      findsOneWidget,
    );

    await tester.tap(find.text('Volume'));
    await tester.pumpAndSettle();
    expect(find.text('825 kg'), findsOneWidget);
    expect(find.text('+345 kg since Nov 30'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('shows the user unit', (tester) async {
    await _pump(tester, await _bench(), unit: WeightUnit.lb);
    expect(find.text('143.3 lb'), findsOneWidget);
  });

  testWidgets('a range without two sessions says so', (tester) async {
    await _pump(tester, await _bench());

    await tester.tap(find.text('1 month'));
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsOneWidget);

    final old = FakeWorkoutRepository();
    await old.saveSession('u1', 'bench', DateTime(2026, 1, 5), [
      (weightKg: 40, reps: 8),
    ]);
    await old.saveSession('u1', 'bench', DateTime(2026, 2, 5), [
      (weightKg: 45, reps: 8),
    ]);
    await _pump(tester, old);
    expect(
      find.text('Not enough sessions in this period. Try a longer one.'),
      findsOneWidget,
    );
    await tester.tap(find.text('All'));
    await tester.pumpAndSettle();
    expect(find.byType(LineChart), findsOneWidget);
  });

  testWidgets('bodyweight exercises chart reps', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'pushup', DateTime(2026, 12, 2), [
      (weightKg: 0, reps: 12),
    ]);
    await workouts.saveSession('u1', 'pushup', DateTime(2026, 12, 7), [
      (weightKg: 0, reps: 15),
      (weightKg: 0, reps: 10),
    ]);
    await _pump(tester, workouts, exerciseId: 'pushup');

    expect(find.text('Most reps'), findsOneWidget);
    expect(find.text('Best weight'), findsNothing);
    expect(find.text('15 reps'), findsOneWidget);
    expect(find.text('+3 reps since Dec 2'), findsOneWidget);
  });
}
