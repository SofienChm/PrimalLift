import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/widgets/muscle_filter_carousel.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_screen.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_workout_repository.dart';

Finder _chip(String label) => find.descendant(
  of: find.byType(MuscleFilterCarousel),
  matching: find.text(label),
);

// Wednesday, 9 December 2026.
final _today = DateTime(2026, 12, 9, 10);

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  FakeExerciseRepository? repo,
  FakeWorkoutRepository? workouts,
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      clockProvider.overrideWithValue(() => _today),
      exerciseRepositoryProvider.overrideWithValue(
        repo ?? FakeExerciseRepository(),
      ),
      currentUserIdProvider.overrideWithValue('u1'),
      workoutRepositoryProvider.overrideWithValue(
        workouts ?? FakeWorkoutRepository(),
      ),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const WorkoutScreen(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return container;
}

void main() {
  testWidgets('shows the current week with today selected', (tester) async {
    final container = await _pump(tester);

    expect(find.text('December 2026'), findsOneWidget);
    // English weeks start on Sunday: 6 to 12 December.
    for (final day in ['6', '7', '8', '9', '10', '11', '12']) {
      expect(find.text(day), findsOneWidget);
    }
    expect(container.read(selectedDayProvider), DateTime(2026, 12, 9));
    expect(
      tester.getSemantics(find.bySemanticsLabel('Wednesday, December 9')),
      containsSemantics(
        isButton: true,
        isSelected: true,
        hasTapAction: true,
        label: 'Wednesday, December 9',
      ),
    );
  });

  testWidgets('French week starts on Monday, exercise names stay English', (
    tester,
  ) async {
    await _pump(tester, locale: const Locale('fr'));

    expect(find.text('décembre 2026'), findsOneWidget);
    expect(find.text('13'), findsOneWidget);
    expect(find.text('6'), findsNothing);
    expect(_chip('Pectoraux'), findsOneWidget);
    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.text('Développé couché'), findsNothing);
  });

  testWidgets('tapping a day selects it', (tester) async {
    final container = await _pump(tester);

    await tester.tap(find.text('11'));
    await tester.pump();

    expect(container.read(selectedDayProvider), DateTime(2026, 12, 11));
  });

  testWidgets('carousel shows 6 muscles, the rest after scrolling', (
    tester,
  ) async {
    await _pump(tester);
    final screenWidth = tester.view.physicalSize.width / 3;

    bool onScreen(String label) {
      final rect = tester.getRect(_chip(label));
      return rect.left >= 0 && rect.right <= screenWidth;
    }

    for (final label in [
      'Chest',
      'Back',
      'Shoulders',
      'Biceps',
      'Triceps',
      'Abs',
    ]) {
      expect(onScreen(label), isTrue, reason: label);
    }
    expect(onScreen('Quadriceps'), isFalse);

    await tester.drag(_chip('Abs'), const Offset(-300, 0));
    await tester.pumpAndSettle();
    expect(onScreen('Quadriceps'), isTrue);
  });

  testWidgets('all exercises first, then filtered by the tapped muscle', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.text('Cable Row'), findsOneWidget);

    await tester.tap(_chip('Chest'));
    await tester.pumpAndSettle();
    expect(find.text('Bench Press'), findsOneWidget);
    expect(find.text('Push-up'), findsOneWidget);
    expect(find.text('Cable Row'), findsNothing);

    // Tapping the selected muscle again clears the filter.
    await tester.tap(_chip('Chest'));
    await tester.pumpAndSettle();
    expect(find.text('Cable Row'), findsOneWidget);
  });

  testWidgets('empty state when no exercise matches', (tester) async {
    await _pump(tester);

    await tester.tap(_chip('Biceps'));
    await tester.pumpAndSettle();

    expect(find.text('No exercises for this muscle yet.'), findsOneWidget);
  });

  testWidgets('error state when loading fails', (tester) async {
    await _pump(
      tester,
      repo: FakeExerciseRepository(const [], Exception('boom')),
    );

    expect(
      find.text("Couldn't load exercises. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('lists what was logged on the selected day', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 9), [
      (weightKg: 60, reps: 8),
      (weightKg: 65, reps: 5),
    ]);
    final container = await _pump(tester, workouts: workouts);

    expect(find.text("Today's workout"), findsOneWidget);
    expect(find.text('2 sets · best 65 kg × 5'), findsOneWidget);
    expect(find.text('PR'), findsNothing);
    expect(find.text('Summary'), findsOneWidget);

    container.read(selectedDayProvider.notifier).select(DateTime(2026, 12, 8));
    await tester.pumpAndSettle();
    expect(find.text('Workout · Tue, Dec 8'), findsOneWidget);
    expect(
      find.text('Nothing logged on this day. Pick an exercise below to start.'),
      findsOneWidget,
    );
    expect(find.text('Summary'), findsNothing);
  });

  testWidgets('a future day cannot be logged', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('11'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bench Press'));
    await tester.pump();

    expect(
      find.text("You can't log a workout on a future day."),
      findsOneWidget,
    );
  });

  testWidgets('marks exercises with a personal record on the day', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 8),
    ]);
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 9), [
      (weightKg: 62.5, reps: 8),
    ]);
    final semantics = tester.ensureSemantics();
    final container = await _pump(tester, workouts: workouts);

    expect(find.text('PR'), findsOneWidget);
    // The card merges its children into one label for screen readers.
    expect(find.bySemanticsLabel(RegExp('Personal record')), findsOneWidget);

    // Monday was the first session: nothing to beat.
    container.read(selectedDayProvider.notifier).select(DateTime(2026, 12, 7));
    await tester.pumpAndSettle();
    expect(find.text('PR'), findsNothing);
    semantics.dispose();
  });
}
