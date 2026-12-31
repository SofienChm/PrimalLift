import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/presentation/explore_screen.dart';
import 'package:primallift/features/explore/presentation/program_detail_screen.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_program_repository.dart';

Future<void> _pump(
  WidgetTester tester, {
  String initial = '/explore',
  Locale locale = const Locale('en'),
  Map<String, Object> prefsValues = const {},
}) async {
  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(path: '/explore', builder: (_, _) => const ExploreScreen()),
      GoRoute(
        path: '/program/:programId',
        builder: (_, state) => ProgramDetailScreen(
          programId: state.pathParameters['programId']!,
        ),
      ),
      GoRoute(
        path: '/exercise-log/:exerciseId',
        builder: (_, state) =>
            Text('log ${state.pathParameters['exerciseId']}'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        programRepositoryProvider.overrideWithValue(FakeProgramRepository()),
        sharedPreferencesProvider.overrideWithValue(prefs),
        currentUserIdProvider.overrideWithValue('u1'),
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 9, 10)),
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
      ],
      child: MaterialApp.router(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  group('ExploreScreen', () {
    testWidgets('lists the programs with level and frequency', (
      tester,
    ) async {
      await _pump(tester);

      expect(find.text('Programs'), findsOneWidget);
      expect(find.text('Full Body'), findsOneWidget);
      expect(find.text('Beginner'), findsOneWidget);
      expect(find.text('3 days / week'), findsOneWidget);
      expect(find.text('Push Pull Legs'), findsOneWidget);
      expect(find.text('Intermediate'), findsOneWidget);
      expect(find.text('6 days / week'), findsOneWidget);
    });

    testWidgets('is translated in French', (tester) async {
      await _pump(tester, locale: const Locale('fr'));

      expect(find.text('Programmes'), findsOneWidget);
      expect(find.text('Débutant'), findsOneWidget);
      expect(find.text('3 jours / semaine'), findsOneWidget);
    });

    testWidgets('tapping a program opens its page', (tester) async {
      await _pump(tester);

      await tester.tap(find.bySemanticsLabel('Open Full Body'));
      await tester.pumpAndSettle();

      expect(find.byType(ProgramDetailScreen), findsOneWidget);
      expect(find.text('Your week'), findsOneWidget);
    });
  });

  group('ProgramDetailScreen', () {
    testWidgets('shows the schedule, sessions and targets', (tester) async {
      await _pump(tester, initial: '/program/fullBody');

      expect(find.text('3 exercises'), findsOneWidget);
      expect(find.text('A'), findsNWidgets(2));
      expect(find.text('B'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('2 × 10 reps'), 300);
      expect(find.text('Full Body A'), findsOneWidget);
      expect(find.text('Full Body B'), findsOneWidget);
      expect(find.text('Bench Press'), findsOneWidget);
      expect(find.text('3 × 8–12 reps'), findsOneWidget);
      expect(find.text('3 × 30 s'), findsOneWidget);
      expect(find.text('2 × 10 reps'), findsOneWidget);
    });

    testWidgets('tapping an exercise opens the set logger', (tester) async {
      await _pump(tester, initial: '/program/fullBody');

      await tester.scrollUntilVisible(find.text('Bench Press'), 300);
      await tester.tap(find.text('Bench Press'));
      await tester.pumpAndSettle();

      expect(find.text('log bench'), findsOneWidget);
    });

    testWidgets('shows a message for an unknown program', (tester) async {
      await _pump(tester, initial: '/program/nope');

      expect(find.text("This program doesn't exist."), findsOneWidget);
    });
  });

  group('Start this program', () {
    const fullBodyActive = {
      'active_program_u1':
          '{"programId":"fullBody","startedOn":"2026-12-07T00:00:00.000"}',
    };

    testWidgets('starts the program and saves it', (tester) async {
      await _pump(tester, initial: '/program/fullBody');

      await tester.tap(find.text('Start this program'));
      await tester.pumpAndSettle();

      expect(
        find.text("Program started. Today's session is on Home."),
        findsOneWidget,
      );
      expect(find.text('Current program · Since Dec 9'), findsOneWidget);
      expect(find.text('Stop this program'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('active_program_u1'), contains('fullBody'));
    });

    testWidgets('asks before replacing the current program', (tester) async {
      await _pump(
        tester,
        initial: '/program/pushPullLegs',
        prefsValues: fullBodyActive,
      );

      await tester.tap(find.text('Start this program'));
      await tester.pumpAndSettle();
      expect(find.text('Switch program?'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Start this program'), findsOneWidget);

      await tester.tap(find.text('Start this program'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Switch'));
      await tester.pumpAndSettle();
      expect(find.text('Stop this program'), findsOneWidget);
    });

    testWidgets('stops the current program after confirmation', (
      tester,
    ) async {
      await _pump(
        tester,
        initial: '/program/fullBody',
        prefsValues: fullBodyActive,
      );

      await tester.tap(find.text('Stop this program'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Stop this program'));
      await tester.pumpAndSettle();

      expect(find.text('Start this program'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('active_program_u1'), isNull);
    });

    testWidgets('Explore marks the current program', (tester) async {
      await _pump(tester, prefsValues: fullBodyActive);

      expect(find.text('Current program'), findsOneWidget);
    });
  });
}
