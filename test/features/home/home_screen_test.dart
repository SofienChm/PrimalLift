import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/home/presentation/home_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';
import '../explore/fake_program_repository.dart';
import '../workouts/fake_workout_repository.dart';

const List<LocalizationsDelegate<Object>> _delegates = [
  AppLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
  GlobalCupertinoLocalizations.delegate,
];

// Wednesday 9 December 2026: full body B day in the fake program.
final _wednesday = DateTime(2026, 12, 9, 10);
const _fullBodyActive = {
  'active_program_u1':
      '{"programId":"fullBody","startedOn":"2026-12-07T00:00:00.000"}',
};

Future<void> _pump(
  WidgetTester tester, {
  DateTime? now,
  Map<String, Object> prefsValues = const {},
  FakeWorkoutRepository? workouts,
  bool router = false,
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
        clockProvider.overrideWithValue(() => now ?? _wednesday),
        currentUserIdProvider.overrideWithValue('u1'),
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
        programRepositoryProvider.overrideWithValue(FakeProgramRepository()),
        workoutRepositoryProvider.overrideWithValue(
          workouts ?? FakeWorkoutRepository(),
        ),
      ],
      child: router
          ? MaterialApp.router(
              localizationsDelegates: _delegates,
              supportedLocales: AppLocalizations.supportedLocales,
              routerConfig: GoRouter(
                initialLocation: '/home',
                routes: [
                  GoRoute(
                    path: '/home',
                    builder: (_, _) => const HomeScreen(),
                  ),
                  for (final path in [
                    '/workout',
                    '/program/:id',
                    '/home-workout',
                    '/custom-program-edit',
                  ])
                    GoRoute(
                      path: path,
                      builder: (_, state) => Text('page ${state.uri.path}'),
                    ),
                ],
              ),
            )
          : const MaterialApp(
              localizationsDelegates: _delegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: HomeScreen(),
            ),
    ),
  );
  await tester.pumpAndSettle();
}

/// The week card is the last one on Home: scroll down to it.
Future<void> _scrollToWeek(WidgetTester tester) async {
  await tester.drag(find.byType(ListView).first, const Offset(0, -1000));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('greets the user with the date', (tester) async {
    await _pump(tester);

    expect(find.text('Wednesday, December 9'), findsOneWidget);
    expect(find.text('Hi, Athlete'), findsOneWidget);
  });

  testWidgets('shows the calories card', (tester) async {
    await _pump(tester);

    expect(find.text('Calories today'), findsOneWidget);
  });

  testWidgets('offers the other ways to train in a carousel', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('No program'), findsOneWidget);
    expect(find.text('Amateur'), findsOneWidget);
    expect(find.text('Home workout'), findsOneWidget);
    // Two and a half cards show: the last one is reached by swiping.
    await tester.drag(find.text('Amateur'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Create program'), findsOneWidget);
  });

  testWidgets('each card opens its page', (tester) async {
    for (final (card, page) in [
      ('No program', 'page /workout'),
      ('Amateur', 'page /program/amateur'),
      ('Home workout', 'page /home-workout'),
    ]) {
      await _pump(tester, router: true);
      await tester.ensureVisible(find.text(card));
      await tester.pumpAndSettle();
      await tester.tap(find.text(card));
      await tester.pumpAndSettle();
      expect(find.text(page), findsOneWidget, reason: card);
    }
  });

  testWidgets('without a program, invites to pick one', (tester) async {
    await _pump(tester);

    expect(find.text('Follow a program'), findsOneWidget);
    expect(find.text('Browse programs'), findsOneWidget);
    expect(find.text('Free workout'), findsNothing);
    await _scrollToWeek(tester);
    expect(find.text('This week'), findsOneWidget);
    expect(find.text('0 kg'), findsOneWidget);
  });

  testWidgets("shows today's session and its progress", (tester) async {
    final workouts = FakeWorkoutRepository();
    await _pump(tester, prefsValues: _fullBodyActive, workouts: workouts);

    expect(find.text('Full Body B'), findsOneWidget);
    expect(find.text('Cable Row'), findsOneWidget);
    expect(find.text('0 of 1 done'), findsOneWidget);

    await workouts.saveSession('u1', 'row', DateTime(2026, 12, 9), [
      (weightKg: 50, reps: 10),
      (weightKg: 50, reps: 10),
    ]);
    await tester.pumpAndSettle();

    expect(find.text('Session complete. Nice work!'), findsOneWidget);
    // The week card is below the carousel and the calories card.
    await _scrollToWeek(tester);
    expect(find.text('1 / 3'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('1,000 kg'), findsOneWidget);
  });

  testWidgets('on a rest day, shows the next session', (tester) async {
    await _pump(
      tester,
      now: DateTime(2026, 12, 10, 10),
      prefsValues: _fullBodyActive,
    );

    expect(find.text('Rest day'), findsOneWidget);
    expect(find.text('Next: Full Body A · Friday'), findsOneWidget);
  });

  testWidgets('counts sets logged earlier in the week', (tester) async {
    final workouts = FakeWorkoutRepository();
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 7), [
      (weightKg: 60, reps: 8),
    ]);
    // Last week: not counted.
    await workouts.saveSession('u1', 'bench', DateTime(2026, 12, 6), [
      (weightKg: 60, reps: 8),
    ]);
    await _pump(tester, workouts: workouts);
    await _scrollToWeek(tester);

    expect(find.text('480 kg'), findsOneWidget);
    expect(find.bySemanticsLabel('Mon: done'), findsOneWidget);
    expect(find.bySemanticsLabel('Sun: nothing'), findsOneWidget);
  });

  testWidgets('shows what is left of the weekly goal', (tester) async {
    await _pump(tester);
    await _scrollToWeek(tester);

    expect(find.text('3 more days to reach your goal'), findsOneWidget);
    expect(find.textContaining('streak'), findsNothing);
  });

  testWidgets('goal met: check and weekly streak', (tester) async {
    final workouts = FakeWorkoutRepository();
    // Goal of 1 day: met this week and the two weeks before; the week of
    // 16 November was missed, so the 10th does not count.
    for (final day in [
      DateTime(2026, 11, 10),
      DateTime(2026, 11, 24),
      DateTime(2026, 11, 30),
      DateTime(2026, 12, 2),
      DateTime(2026, 12, 6),
      DateTime(2026, 12, 8),
    ]) {
      await workouts.saveSession('u1', 'bench', day, [(weightKg: 60, reps: 8)]);
    }
    await _pump(
      tester,
      workouts: workouts,
      prefsValues: const {'app_settings': '{"weeklyGoal":1}'},
    );
    await _scrollToWeek(tester);

    expect(find.text('Weekly goal reached!'), findsOneWidget);
    expect(find.text('3-week streak'), findsOneWidget);
    expect(find.text('1 / 1'), findsOneWidget);
  });

  testWidgets("saving the session's last exercise opens the day summary", (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues(_fullBodyActive);
    final prefs = await SharedPreferences.getInstance();
    final workouts = FakeWorkoutRepository();
    // Stand-ins for the logger (returns whether sets were saved) and the
    // summary: this test is about Home's navigation.
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const HomeScreen()),
        GoRoute(
          path: '/exercise-log/:id',
          builder: (context, state) => Scaffold(
            body: Column(
              children: [
                TextButton(
                  onPressed: () async {
                    await workouts.saveSession(
                      'u1',
                      state.pathParameters['id']!,
                      DateTime(2026, 12, 9),
                      [(weightKg: 50, reps: 10)],
                    );
                    if (context.mounted) context.pop(true);
                  },
                  child: const Text('log'),
                ),
                TextButton(
                  onPressed: () => context.pop(false),
                  child: const Text('cancel'),
                ),
              ],
            ),
          ),
        ),
        GoRoute(
          path: '/day-summary',
          builder: (_, state) =>
              Text('summary ${state.uri.queryParameters['day']}'),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          clockProvider.overrideWithValue(() => _wednesday),
          currentUserIdProvider.overrideWithValue('u1'),
          exerciseRepositoryProvider.overrideWithValue(
            FakeExerciseRepository(),
          ),
          programRepositoryProvider.overrideWithValue(FakeProgramRepository()),
          workoutRepositoryProvider.overrideWithValue(workouts),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Leaving without saving: back to Home, no summary.
    await tester.tap(find.text('Cable Row'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('cancel'));
    await tester.pumpAndSettle();
    expect(find.textContaining('summary'), findsNothing);

    await tester.tap(find.text('Cable Row'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('log'));
    await tester.pumpAndSettle();
    expect(find.text('summary 2026-12-09'), findsOneWidget);
  });
}
