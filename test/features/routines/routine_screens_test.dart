import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/presentation/program_detail_screen.dart';
import 'package:primallift/features/explore/presentation/program_providers.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_detail_screen.dart';
import 'package:primallift/features/routines/presentation/routine_editor_screen.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';
import '../explore/fake_program_repository.dart';
import 'fake_custom_program_repository.dart';
import 'fake_routine_repository.dart';

Future<void> _pump(
  WidgetTester tester,
  FakeRoutineRepository repo, {
  String initial = '/library',
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(path: '/library', builder: (_, _) => const LibraryScreen()),
      GoRoute(
        path: '/program/:programId',
        builder: (_, state) => ProgramDetailScreen(
          programId: state.pathParameters['programId']!,
        ),
      ),
      GoRoute(
        path: '/routine/:routineId',
        builder: (_, state) =>
            RoutineDetailScreen(routineId: state.pathParameters['routineId']!),
      ),
      GoRoute(
        path: '/routine/:routineId/edit',
        builder: (_, state) =>
            RoutineEditorScreen(routineId: state.pathParameters['routineId']),
      ),
      GoRoute(
        path: '/routine-edit',
        builder: (_, state) =>
            RoutineEditorScreen(initial: state.extra as RoutineDraft?),
      ),
      GoRoute(
        path: '/exercise-log/:exerciseId',
        builder: (_, state) => Text(
          'log ${state.pathParameters['exerciseId']} '
          'routine=${state.uri.queryParameters['routine']}',
        ),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        routineRepositoryProvider.overrideWithValue(repo),
        customProgramRepositoryProvider.overrideWithValue(
          FakeCustomProgramRepository(),
        ),
        programRepositoryProvider.overrideWithValue(FakeProgramRepository()),
        sharedPreferencesProvider.overrideWithValue(prefs),
        currentUserIdProvider.overrideWithValue('u1'),
        clockProvider.overrideWithValue(() => DateTime(2026, 12, 27, 10)),
        exerciseRepositoryProvider.overrideWithValue(FakeExerciseRepository()),
        exerciseVideoProvider.overrideWith((ref, id) async => null),
      ],
      child: MaterialApp.router(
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

TextButton _saveButton(WidgetTester tester) =>
    tester.widget<TextButton>(find.widgetWithText(TextButton, 'Save'));

FakeRoutineRepository _withLegs() => FakeRoutineRepository([
  FakeRoutineRepository.routine('r1', 'Legs', ['bench', 'pushup']),
]);

void main() {
  group('Library', () {
    testWidgets('invites to build a first routine', (tester) async {
      await _pump(tester, FakeRoutineRepository());

      expect(find.text('My routines'), findsOneWidget);
      expect(find.text('Build your own workout'), findsOneWidget);
      expect(find.text('Group your routines into a program'), findsOneWidget);

      // Below "My programs" and "Add from code".
      await tester.scrollUntilVisible(
        find.text('Create a routine'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Create a routine'));
      await tester.pumpAndSettle();
      expect(find.text('New routine'), findsOneWidget);
    });

    testWidgets('lists routines; tapping one opens it', (tester) async {
      await _pump(tester, _withLegs());

      expect(find.text('Build your own workout'), findsNothing);
      expect(find.text('2 exercises'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Open Legs'));
      await tester.pumpAndSettle();

      expect(find.byType(RoutineDetailScreen), findsOneWidget);
      expect(find.text('Bench Press'), findsOneWidget);
    });
  });

  group('Editor', () {
    testWidgets('builds a routine from the picker and saves it', (
      tester,
    ) async {
      final repo = FakeRoutineRepository();
      await _pump(tester, repo, initial: '/routine-edit');

      expect(_saveButton(tester).onPressed, isNull);
      await tester.enterText(find.byType(TextField), 'Push day');
      await tester.pump();
      expect(_saveButton(tester).onPressed, isNull, reason: 'no exercise');

      await tester.tap(find.text('Add exercises'));
      await tester.pumpAndSettle();
      expect(find.text('Add'), findsOneWidget);
      await tester.tap(find.text('Push-up'));
      await tester.tap(find.text('Bench Press'));
      await tester.pump();
      await tester.tap(find.text('Add 2 exercises'));
      await tester.pumpAndSettle();

      expect(find.text('3 × 8–12 reps'), findsNWidgets(2));
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final saved = repo.routines.single;
      expect(saved.name, 'Push day');
      expect(
        [for (final e in saved.exercises) e.exerciseId],
        [
          'pushup',
          'bench',
        ],
        reason: 'in the order ticked',
      );
      expect(find.byType(RoutineDetailScreen), findsOneWidget);
      expect(find.text('Routine saved.'), findsOneWidget);
    });

    testWidgets('edits a target, removes an exercise, saves', (tester) async {
      final repo = _withLegs();
      await _pump(tester, repo, initial: '/routine/r1/edit');

      expect(find.text('Edit routine'), findsOneWidget);
      await tester.tap(find.text('Bench Press'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Increase Sets'));
      await tester.pump();
      expect(find.text('4 × 8–12 reps'), findsOneWidget, reason: 'sheet only');
      await tester.tap(find.text('Seconds'));
      await tester.pump();
      await tester.tap(find.byTooltip('Increase Hold (seconds)'));
      await tester.pump();
      await tester.tap(find.text('Done'));
      await tester.pumpAndSettle();

      expect(find.text('4 × 35 s'), findsOneWidget);
      await tester.tap(find.byTooltip('Remove Push-up'));
      await tester.pump();
      expect(find.text('Push-up'), findsNothing);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final saved = repo.routines.single;
      expect(saved.exercises, hasLength(1));
      final bench = saved.exercises.single;
      expect((bench.sets, bench.unit, bench.max), (4, TargetUnit.seconds, 35));
    });

    testWidgets('exercises already in the routine are locked in the picker', (
      tester,
    ) async {
      await _pump(tester, _withLegs(), initial: '/routine/r1/edit');

      await tester.tap(find.text('Add exercises'));
      await tester.pumpAndSettle();

      expect(find.text('Already in the routine'), findsNWidgets(2));
      await tester.tap(find.text('Bench Press'));
      await tester.pump();
      expect(find.text('Add'), findsOneWidget, reason: 'nothing picked');
    });

    testWidgets('leaving with changes asks first', (tester) async {
      await _pump(tester, _withLegs(), initial: '/routine/r1');
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Legs 2');
      await tester.pump();
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);

      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('Edit routine'), findsNothing);
      expect(find.byType(RoutineDetailScreen), findsOneWidget);
    });
  });

  group('Routine page', () {
    testWidgets('tapping an exercise opens the logger with the routine', (
      tester,
    ) async {
      await _pump(tester, _withLegs(), initial: '/routine/r1');

      expect(find.text('Legs'), findsOneWidget);
      await tester.tap(find.text('Push-up'));
      await tester.pumpAndSettle();

      expect(find.text('log pushup routine=r1'), findsOneWidget);
    });

    testWidgets('deletes after confirming and goes back', (tester) async {
      final repo = _withLegs();
      await _pump(tester, repo);
      await tester.tap(find.bySemanticsLabel('Open Legs'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete routine'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this routine?'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(repo.routines, isEmpty);
      expect(find.byType(RoutineDetailScreen), findsNothing);
      expect(find.text('Build your own workout'), findsOneWidget);
    });

    testWidgets('an unknown routine shows a message', (tester) async {
      await _pump(tester, FakeRoutineRepository(), initial: '/routine/nope');

      expect(find.text("This routine doesn't exist anymore."), findsOneWidget);
    });
  });

  testWidgets('a program day can be saved as a routine', (tester) async {
    final repo = FakeRoutineRepository();
    await _pump(tester, repo, initial: '/program/fullBody');

    // Cards are built lazily: scroll to day A's last exercise first.
    await tester.scrollUntilVisible(find.text('3 × 30 s'), 300);
    await tester.tap(find.byTooltip('Save as my routine').first);
    await tester.pumpAndSettle();

    expect(find.text('New routine'), findsOneWidget);
    expect(find.widgetWithText(TextField, 'Full Body A'), findsOneWidget);
    expect(find.text('3 × 30 s'), findsOneWidget, reason: 'targets copied');
    expect(repo.routines, isEmpty, reason: 'nothing saved yet');

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(repo.routines.single.name, 'Full Body A');
    expect(repo.routines.single.exercises, hasLength(2));
  });
}
