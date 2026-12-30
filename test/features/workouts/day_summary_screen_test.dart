import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/calorie_providers.dart';
import 'package:primallift/features/workouts/presentation/day_summary_screen.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/fake_auth_repository.dart';
import '../exercises/fake_exercise_repository.dart';
import 'fake_workout_repository.dart';

final _mon = DateTime(2026, 12, 7);
final _wed = DateTime(2026, 12, 9);

const _member = AuthUser(uid: 'u1', isAnonymous: false, email: 'a@b.com');
const _guest = AuthUser(uid: 'u1', isAnonymous: true);

Future<SharedPreferences> _pump(
  WidgetTester tester,
  FakeWorkoutRepository workouts, {
  AuthUser user = _member,
  Map<String, Object> prefsValues = const {},
  double? bodyWeightKg,
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(initial: user),
        ),
        currentUserIdProvider.overrideWithValue('u1'),
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
        workoutRepositoryProvider.overrideWithValue(workouts),
        bodyWeightKgProvider.overrideWithValue(bodyWeightKg),
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        // Opened from a first page, once auth is known, like in the app.
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => DaySummaryScreen(day: _wed),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return prefs;
}

Future<FakeWorkoutRepository> _trainedTwice() async {
  final workouts = FakeWorkoutRepository();
  await workouts.saveSession('u1', 'bench', _mon, [(weightKg: 60, reps: 10)]);
  await workouts.saveSession('u1', 'bench', _wed, [
    (weightKg: 65, reps: 10),
    (weightKg: 60, reps: 10),
  ]);
  await workouts.saveSession('u1', 'pushup', _wed, [(weightKg: 0, reps: 15)]);
  return workouts;
}

void main() {
  testWidgets('shows totals, records and progress per exercise', (
    tester,
  ) async {
    await _pump(tester, await _trainedTwice());

    expect(find.text('Workout summary'), findsOneWidget);
    expect(find.text('Wed, Dec 9, 2026'), findsOneWidget);
    // Exercises, sets, reps, volume.
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('35'), findsOneWidget);
    expect(find.text('1,250 kg'), findsOneWidget);

    expect(find.text('Personal records'), findsOneWidget);
    expect(find.textContaining('Heaviest weight · 65 kg × 10'), findsOneWidget);
    expect(find.textContaining('Before: 60 kg × 10'), findsOneWidget);

    expect(find.text('2 sets · 1,250 kg'), findsOneWidget);
    expect(find.text('+108% vs last time'), findsOneWidget);
    expect(find.text('1 set · 15 reps'), findsOneWidget);
    expect(find.text('First time'), findsOneWidget);
    // No body weight in the profile: no calorie estimate.
    expect(find.text('Calories (estimate)'), findsNothing);
    // Members are not asked to create an account.
    expect(find.text('Back up your progress'), findsNothing);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(DaySummaryScreen), findsNothing);
  });

  testWidgets('estimates calories once the body weight is known', (
    tester,
  ) async {
    await _pump(tester, await _trainedTwice(), bodyWeightKg: 80);
    // 3 sets × (45 s + 90 s) = 0.1125 h; 5 × 80 kg × 0.1125 h = 45 kcal.
    expect(find.text('Calories (estimate)'), findsOneWidget);
    expect(find.text('≈ 45 kcal'), findsOneWidget);
  });

  testWidgets('empty day', (tester) async {
    await _pump(tester, FakeWorkoutRepository());

    expect(find.text('Nothing logged on this day.'), findsOneWidget);
    expect(find.text('Personal records'), findsNothing);
  });

  testWidgets('guests see the account card on their first summary only', (
    tester,
  ) async {
    final prefs = await _pump(tester, await _trainedTwice(), user: _guest);

    await tester.scrollUntilVisible(
      find.text('Back up your progress'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Back up your progress'), findsOneWidget);
    expect(
      prefs.getString('app_settings'),
      contains('"summaryGuestPromptShown":true'),
    );

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Back up your progress'), findsNothing);
  });
}
