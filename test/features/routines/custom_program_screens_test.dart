import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';
import 'package:primallift/features/routines/presentation/custom_program_detail_screen.dart';
import 'package:primallift/features/routines/presentation/custom_program_editor_screen.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_custom_program_repository.dart';
import 'fake_routine_repository.dart';

Future<void> _pump(
  WidgetTester tester, {
  required FakeCustomProgramRepository programs,
  FakeRoutineRepository? routines,
  String initial = '/library',
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(path: '/library', builder: (_, _) => const LibraryScreen()),
      GoRoute(
        path: '/custom-program/:programId',
        builder: (_, state) => CustomProgramDetailScreen(
          programId: state.pathParameters['programId']!,
        ),
      ),
      GoRoute(
        path: '/custom-program/:programId/edit',
        builder: (_, state) => CustomProgramEditorScreen(
          programId: state.pathParameters['programId'],
        ),
      ),
      GoRoute(
        path: '/custom-program-edit',
        builder: (_, _) => const CustomProgramEditorScreen(),
      ),
      GoRoute(
        path: '/routine/:routineId',
        builder: (_, state) =>
            Text('routine ${state.pathParameters['routineId']}'),
      ),
      GoRoute(
        path: '/routine-edit',
        builder: (_, _) => const Text('new routine'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        customProgramRepositoryProvider.overrideWithValue(programs),
        routineRepositoryProvider.overrideWithValue(
          routines ?? FakeRoutineRepository(),
        ),
        currentUserIdProvider.overrideWithValue('u1'),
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

FakeRoutineRepository _threeDays() => FakeRoutineRepository([
  FakeRoutineRepository.routine('a', 'Day A', ['bench', 'pushup']),
  FakeRoutineRepository.routine('b', 'Day B', ['row']),
  FakeRoutineRepository.routine('c', 'Day C', ['pushup']),
]);

FakeCustomProgramRepository _split() => FakeCustomProgramRepository([
  FakeCustomProgramRepository.program('p1', 'Split', ['b', 'a']),
]);

TextButton _saveButton(WidgetTester tester) =>
    tester.widget<TextButton>(find.widgetWithText(TextButton, 'Save'));

void main() {
  group('Library', () {
    testWidgets('lists programs with their live routine count', (
      tester,
    ) async {
      await _pump(
        tester,
        programs: FakeCustomProgramRepository([
          FakeCustomProgramRepository.program('p1', 'Split', ['a', 'gone']),
        ]),
        routines: _threeDays(),
      );

      expect(find.text('Group your routines into a program'), findsNothing);
      expect(find.text('1 routine'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Open Split'));
      await tester.pumpAndSettle();
      expect(find.byType(CustomProgramDetailScreen), findsOneWidget);
    });
  });

  group('Editor', () {
    testWidgets('builds a program from my routines and saves it', (
      tester,
    ) async {
      final programs = FakeCustomProgramRepository();
      await _pump(tester, programs: programs, routines: _threeDays());

      await tester.tap(find.text('Create a program'));
      await tester.pumpAndSettle();
      expect(find.text('New program'), findsOneWidget);
      expect(_saveButton(tester).onPressed, isNull);

      await tester.enterText(find.byType(TextField), '3-day split');
      await tester.pump();
      expect(_saveButton(tester).onPressed, isNull, reason: 'no routine');

      await tester.tap(find.text('Add routines'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Day C'));
      await tester.tap(find.text('Day A'));
      await tester.pump();
      await tester.tap(find.text('Add 2 routines'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final saved = programs.programs.single;
      expect(saved.name, '3-day split');
      expect(saved.routineIds, ['a', 'c'], reason: 'in the list order');
      expect(find.byType(CustomProgramDetailScreen), findsOneWidget);
      expect(find.text('Program saved.'), findsOneWidget);
    });

    testWidgets('the picker invites to create a routine when there is none', (
      tester,
    ) async {
      await _pump(
        tester,
        programs: FakeCustomProgramRepository(),
        initial: '/custom-program-edit',
      );

      await tester.tap(find.text('Add routines'));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'You have no routines yet. Create one first, then add it here.',
        ),
        findsOneWidget,
      );
      await tester.tap(find.text('Create a routine'));
      await tester.pumpAndSettle();
      expect(find.text('new routine'), findsOneWidget);
    });

    testWidgets('routines already in the program are not offered', (
      tester,
    ) async {
      await _pump(
        tester,
        programs: FakeCustomProgramRepository([
          FakeCustomProgramRepository.program('p1', 'All', ['a', 'b', 'c']),
        ]),
        routines: _threeDays(),
        initial: '/custom-program/p1/edit',
      );

      await tester.tap(find.text('Add routines'));
      await tester.pumpAndSettle();
      expect(
        find.text('All your routines are already in this program.'),
        findsOneWidget,
      );
    });

    testWidgets('removes a routine and drops deleted ones on save', (
      tester,
    ) async {
      final programs = FakeCustomProgramRepository([
        FakeCustomProgramRepository.program('p1', 'Split', ['gone', 'a', 'b']),
      ]);
      await _pump(
        tester,
        programs: programs,
        routines: _threeDays(),
        initial: '/custom-program/p1/edit',
      );

      expect(find.text('Edit program'), findsOneWidget);
      await tester.tap(find.byTooltip('Remove Day A'));
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(programs.programs.single.routineIds, ['b']);
    });

    testWidgets('leaving with changes asks first', (tester) async {
      await _pump(
        tester,
        programs: _split(),
        routines: _threeDays(),
        initial: '/custom-program/p1',
      );
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Other');
      await tester.pump();

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.byType(CustomProgramDetailScreen), findsOneWidget);
    });
  });

  group('Program page', () {
    testWidgets('lists routines in order; tapping one opens it', (
      tester,
    ) async {
      await _pump(
        tester,
        programs: _split(),
        routines: _threeDays(),
        initial: '/custom-program/p1',
      );

      final dayB = tester.getTopLeft(find.text('Day B'));
      final dayA = tester.getTopLeft(find.text('Day A'));
      expect(dayB.dy, lessThan(dayA.dy));
      expect(find.text('1'), findsOneWidget);
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Open Day A'));
      await tester.pumpAndSettle();
      expect(find.text('routine a'), findsOneWidget);
    });

    testWidgets('a program whose routines are all gone says so', (
      tester,
    ) async {
      await _pump(
        tester,
        programs: _split(),
        initial: '/custom-program/p1',
      );
      expect(
        find.text('This program has no routines anymore. Edit it to add some.'),
        findsOneWidget,
      );
    });

    testWidgets('deletes after confirming and goes back', (tester) async {
      final programs = _split();
      await _pump(tester, programs: programs, routines: _threeDays());
      await tester.tap(find.bySemanticsLabel('Open Split'));
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('More options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete program'));
      await tester.pumpAndSettle();
      expect(find.text('Delete this program?'), findsOneWidget);
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(programs.programs, isEmpty);
      expect(find.byType(LibraryScreen), findsOneWidget);
      expect(find.text('Group your routines into a program'), findsOneWidget);
    });

    testWidgets('an unknown program shows a message', (tester) async {
      await _pump(
        tester,
        programs: FakeCustomProgramRepository(),
        initial: '/custom-program/nope',
      );
      expect(find.text("This program doesn't exist anymore."), findsOneWidget);
    });
  });
}
