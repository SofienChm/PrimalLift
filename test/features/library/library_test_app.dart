import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_detail_screen.dart';
import 'package:primallift/features/exercises/presentation/exercise_media_providers.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/exercises/presentation/muscle_exercises_screen.dart';
import 'package:primallift/features/routines/presentation/custom_program_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../exercises/fake_exercise_repository.dart';
import '../routines/fake_custom_program_repository.dart';
import '../routines/fake_routine_repository.dart';

/// Pumps [home] at `/` with the exercise and muscle pages, and stub log,
/// history and progress views.
Future<void> pumpLibraryApp(
  WidgetTester tester, {
  required Widget home,
  FakeExerciseRepository? repo,
  String initialLocation = '/',
  Locale locale = const Locale('en'),
}) async {
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(path: '/', builder: (_, _) => home),
      GoRoute(
        path: '/exercise/:exerciseId',
        builder: (_, state) {
          final id = state.pathParameters['exerciseId']!;
          return ExerciseDetailScreen(
            exerciseId: id,
            showLogButton: state.uri.queryParameters['from'] != 'log',
            history: Text('history $id'),
            progress: Text('progress $id'),
          );
        },
      ),
      GoRoute(
        path: '/muscle/:group',
        builder: (_, state) => MuscleExercisesScreen(
          initial: MuscleGroup.values
              .where((g) => g.name == state.pathParameters['group'])
              .firstOrNull,
        ),
      ),
      GoRoute(
        path: '/exercise-log/:exerciseId',
        builder: (_, state) =>
            Text('log ${state.pathParameters['exerciseId']}'),
      ),
      GoRoute(
        path: '/exercise-progress/:exerciseId',
        builder: (_, state) =>
            Text('progress ${state.pathParameters['exerciseId']}'),
      ),
    ],
  );
  addTearDown(router.dispose);

  await tester.pumpWidget(
    ProviderScope(
      // A failed load stays failed: tests check the error state.
      retry: (_, _) => null,
      overrides: [
        exerciseRepositoryProvider.overrideWithValue(
          repo ?? FakeExerciseRepository(),
        ),
        // The Library's own programs and routines: empty, never on disk.
        currentUserIdProvider.overrideWithValue('u1'),
        routineRepositoryProvider.overrideWithValue(FakeRoutineRepository()),
        customProgramRepositoryProvider.overrideWithValue(
          FakeCustomProgramRepository(),
        ),
        // No video: tests never reach the media cache.
        exerciseVideoProvider.overrideWith((ref, id) async => null),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        locale: locale,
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
}
