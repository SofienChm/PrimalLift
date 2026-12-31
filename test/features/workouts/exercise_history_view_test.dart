import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/widgets/exercise_history_view.dart';
import 'package:primallift/features/workouts/presentation/widgets/pr_badge.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_workout_repository.dart';

Future<void> _pump(WidgetTester tester, FakeWorkoutRepository workouts) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 9, 18)),
        currentUserIdProvider.overrideWithValue('u1'),
        workoutRepositoryProvider.overrideWithValue(workouts),
      ],
      child: const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ExerciseHistoryView(exerciseId: 'bench')),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('empty state before the exercise is logged', (tester) async {
    await _pump(tester, FakeWorkoutRepository());

    expect(find.textContaining('No sets logged'), findsOneWidget);
  });

  testWidgets('lists each day, newest first, with PR sets marked', (
    tester,
  ) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 8),
    ]);
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 9), [
      (weightKg: 62.5, reps: 8),
      (weightKg: 60, reps: 10),
    ]);
    await _pump(tester, workouts);

    final wednesday = find.text('Wednesday, December 9, 2026');
    final monday = find.text('Monday, December 7, 2026');
    expect(wednesday, findsOneWidget);
    expect(monday, findsOneWidget);
    expect(
      tester.getTopLeft(wednesday).dy,
      lessThan(tester.getTopLeft(monday).dy),
    );
    expect(find.text('62.5 kg × 8'), findsOneWidget);
    expect(find.text('60 kg × 10'), findsOneWidget);
    // 62.5 kg is a weight PR; 10 reps at 60 kg a reps PR.
    expect(find.byType(PrBadge), findsNWidgets(2));
  });
}
