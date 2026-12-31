import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:primallift/features/settings/domain/settings_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/exercise_log_screen.dart';
import 'package:primallift/features/workouts/presentation/overload_providers.dart';
import 'package:primallift/features/workouts/presentation/rest_timer_controller.dart';
import 'package:primallift/features/workouts/presentation/widgets/pr_badge.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_rest_alarm.dart';
import 'fake_workout_repository.dart';

class _Settings implements SettingsRepository {
  _Settings(this.settings);

  AppSettings settings;

  @override
  AppSettings load() => settings;

  @override
  Future<void> save(AppSettings s) async => settings = s;
}

final _day = DateTime(2026, 12, 9);

Future<void> _pump(
  WidgetTester tester,
  FakeWorkoutRepository workouts, {
  WeightUnit unit = WeightUnit.kg,
  FakeRestAlarm? alarm,
  DateTime Function()? clock,
  ProgramExercise? target,
  String? routineId,
  ProgramExercise? routineTarget,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
        currentUserIdProvider.overrideWithValue('u1'),
        workoutRepositoryProvider.overrideWithValue(workouts),
        settingsRepositoryProvider.overrideWithValue(
          _Settings(AppSettings(weightUnit: unit)),
        ),
        restAlarmProvider.overrideWithValue(alarm ?? FakeRestAlarm()),
        if (clock != null) clockProvider.overrideWithValue(clock),
        if (target != null)
          programTargetProvider.overrideWith((ref, id) => target),
        routineTargetProvider.overrideWith(
          (ref, key) => key.routineId == 'r1' && key.exerciseId == 'bench'
              ? routineTarget
              : null,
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
        // A first route, so the logger can be popped after saving.
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ExerciseLogScreen(
                    exerciseId: 'bench',
                    day: _day,
                    routineId: routineId,
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}

Finder _field(int index) => find.byType(TextFormField).at(index);

FilledButton _saveButton(WidgetTester tester) =>
    tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Save'));

void main() {
  testWidgets('first time: tip, then log two sets and save', (tester) async {
    final workouts = FakeWorkoutRepository();
    await _pump(tester, workouts);

    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.textContaining('First time on this exercise'), findsOneWidget);
    expect(find.byTooltip('Progress'), findsOneWidget);
    expect(_saveButton(tester).onPressed, isNull);

    await tester.enterText(_field(0), '60');
    await tester.enterText(_field(1), '8');
    await tester.pump();
    expect(_saveButton(tester).onPressed, isNotNull);

    // "Add set" copies the previous row.
    await tester.tap(find.text('Add set'));
    await tester.pumpAndSettle();
    expect(find.byType(TextFormField), findsNWidgets(4));
    await tester.enterText(_field(3), '6');
    await tester.pump();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(workouts.saved.single, [
      (weightKg: 60.0, reps: 8),
      (weightKg: 60.0, reps: 6),
    ]);
    expect(find.text('Workout saved'), findsOneWidget);
    expect(find.byType(ExerciseLogScreen), findsNothing);
  });

  testWidgets('shows last time and reloads the day to edit it', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 55, reps: 10),
      (weightKg: 57.5, reps: 8),
    ]);
    await workouts.saveSession('u1', 'bench', _day, [(weightKg: 60, reps: 5)]);
    await _pump(tester, workouts);

    expect(find.text('Last time · Mon, Dec 7'), findsOneWidget);
    expect(find.text('55 kg × 10'), findsOneWidget);
    expect(find.text('57.5 kg × 8'), findsOneWidget);
    // Today's saved set is loaded for editing.
    expect(find.widgetWithText(TextFormField, '60'), findsOneWidget);
    expect(find.widgetWithText(TextFormField, '5'), findsOneWidget);

    // Removing the only set and saving clears the day.
    await tester.tap(find.byTooltip('Remove set 1'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(workouts.saved.last, isEmpty);
  });

  testWidgets('weights typed in lb are stored in kg', (tester) async {
    final workouts = FakeWorkoutRepository();
    await _pump(tester, workouts, unit: WeightUnit.lb);

    expect(find.text('LB'), findsOneWidget);
    await tester.enterText(_field(0), '135');
    await tester.enterText(_field(1), '5');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final set = workouts.saved.single.single;
    expect(set.weightKg, closeTo(61.235, 0.001));
    expect(set.reps, 5);
  });

  testWidgets('leaving with unsaved sets asks for confirmation', (
    tester,
  ) async {
    await _pump(tester, FakeWorkoutRepository());

    await tester.enterText(_field(1), '8');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);

    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.byType(ExerciseLogScreen), findsNothing);
  });

  testWidgets('a new record is announced on save and marked on reopen', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 8),
    ]);
    await _pump(tester, workouts);
    expect(find.byType(PrBadge), findsNothing);

    await tester.enterText(_field(0), '65');
    await tester.enterText(_field(1), '5');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Saved. New personal record! 🏆'), findsOneWidget);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.byType(PrBadge), findsOneWidget);

    // Editing hides the badge: it may no longer be true.
    await tester.enterText(_field(1), '4');
    await tester.pump();
    expect(find.byType(PrBadge), findsNothing);
  });

  testWidgets('program exercises get an overload tip', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 12),
      (weightKg: 60, reps: 12),
    ]);
    await _pump(
      tester,
      workouts,
      target: const ProgramExercise('bench', sets: 2, min: 8, max: 12),
    );
    expect(
      find.text('You hit 12 reps on every set last time. Try 62.5 kg today.'),
      findsOneWidget,
    );
    // Advice only: the fields keep last time's values as hints.
    expect(find.widgetWithText(TextFormField, '62.5'), findsNothing);
  });

  testWidgets('opened from a routine, its target replaces the program', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 12),
    ]);
    await _pump(
      tester,
      workouts,
      // The program's top (12) was reached, the routine's (15) was not.
      target: const ProgramExercise('bench', sets: 1, min: 8, max: 12),
      routineId: 'r1',
      routineTarget: const ProgramExercise('bench', sets: 1, min: 10, max: 15),
    );

    expect(find.text('Aim for one more rep per set at 60 kg.'), findsOneWidget);
    expect(find.textContaining('You hit'), findsNothing);
  });

  testWidgets('exercises outside a program get no tip', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 12),
    ]);
    await _pump(tester, workouts);

    expect(find.text('Last time · Mon, Dec 7'), findsOneWidget);
    expect(find.textContaining('You hit'), findsNothing);
    expect(find.textContaining('Aim for'), findsNothing);
  });

  testWidgets('below the top of the range: one more rep', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 10),
    ]);
    await _pump(
      tester,
      workouts,
      unit: WeightUnit.lb,
      target: const ProgramExercise('bench', sets: 1, min: 8, max: 12),
    );
    expect(
      find.text('Aim for one more rep per set at 132.5 lb.'),
      findsOneWidget,
    );
  });

  group('rest timer', () {
    late DateTime now;
    late FakeRestAlarm alarm;

    Future<void> pumpLogger(WidgetTester tester) async {
      now = DateTime(2026, 12, 9, 18);
      alarm = FakeRestAlarm();
      await _pump(
        tester,
        FakeWorkoutRepository(),
        alarm: alarm,
        clock: () => now,
      );
      await tester.enterText(_field(0), '60');
      await tester.enterText(_field(1), '8');
      await tester.pump();
    }

    // The countdown re-renders on a periodic timer, so never pumpAndSettle
    // while it runs.
    Future<void> elapse(WidgetTester tester, int seconds) async {
      now = now.add(Duration(seconds: seconds));
      await tester.pump(const Duration(milliseconds: 300));
    }

    testWidgets('first tick explains alerts once, then counts down', (
      tester,
    ) async {
      await pumpLogger(tester);
      expect(find.textContaining('Rest '), findsNothing);

      await tester.tap(find.byTooltip('Set 1 done'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Get notified when your rest is over?'), findsOneWidget);
      await tester.tap(find.text('Allow'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(alarm.permissionRequests, 1);

      // Default rest of 90 s, adjustable by 15 s.
      expect(find.text('Rest 1:30'), findsOneWidget);
      await tester.tap(find.byTooltip('Add 15 seconds'));
      await tester.pump();
      expect(find.text('Rest 1:45'), findsOneWidget);
      await tester.tap(find.byTooltip('Remove 15 seconds'));
      await elapse(tester, 30);
      expect(find.text('Rest 1:00'), findsOneWidget);

      await elapse(tester, 60);
      expect(find.text('Rest over'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pump();
      expect(find.text('Rest over'), findsNothing);

      // A second tick starts the timer without asking again.
      await tester.tap(find.text('Add set'));
      await tester.pump();
      await tester.tap(find.byTooltip('Set 2 done'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(AppDialog), findsNothing);
      expect(find.text('Rest 1:30'), findsOneWidget);
      expect(alarm.permissionRequests, 1);
    });

    testWidgets('skip hides the timer; ticking is not an unsaved change', (
      tester,
    ) async {
      await pumpLogger(tester);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      // Saving pops the logger; open it again on the saved day.
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Set 1 done'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Not now'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(alarm.permissionRequests, 0);
      expect(find.text('Rest 1:30'), findsOneWidget);

      await tester.tap(find.text('Skip'));
      await tester.pump();
      expect(find.textContaining('Rest '), findsNothing);
      expect(alarm.cancels, greaterThan(0));

      // Unticking does not restart the timer, and leaving needs no confirm.
      await tester.tap(find.byTooltip('Set 1 done'));
      await tester.pump();
      expect(find.textContaining('Rest '), findsNothing);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(ExerciseLogScreen), findsNothing);
    });
  });
}
