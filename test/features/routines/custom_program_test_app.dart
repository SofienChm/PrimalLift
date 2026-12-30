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
import 'package:primallift/features/routines/presentation/program_sharing_providers.dart';
import 'package:primallift/features/routines/presentation/routine_providers.dart';
import 'package:primallift/features/routines/presentation/shared_program_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';
import 'package:primallift/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../exercises/fake_exercise_repository.dart';
import 'fake_custom_program_repository.dart';
import 'fake_routine_repository.dart';
import 'fake_shared_program_repository.dart';

/// Pumps the Library with the custom program and shared program pages, on
/// fakes only. [shared] collects the texts sent to the share sheet;
/// [linkHost] puts a program link in them.
Future<void> pumpCustomProgramApp(
  WidgetTester tester, {
  required FakeCustomProgramRepository programs,
  FakeRoutineRepository? routines,
  FakeSharedProgramRepository? cloud,
  List<String>? shared,
  String? linkHost,
  bool hasAccount = true,
  Map<String, Object> prefs = const {},
  String initial = '/library',
}) async {
  SharedPreferences.setMockInitialValues(prefs);
  final preferences = await SharedPreferences.getInstance();
  tester.view.physicalSize = const Size(1170, 2532);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: '/library',
        builder: (_, _) => const LibraryScreen(),
        routes: [
          GoRoute(
            path: 'shared-program/:code',
            builder: (_, state) =>
                SharedProgramScreen(code: state.pathParameters['code']!),
          ),
        ],
      ),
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
      GoRoute(path: '/sign-up', builder: (_, _) => const Text('sign up')),
      GoRoute(
        path: '/exercise/:exerciseId',
        builder: (_, state) =>
            Text('exercise ${state.pathParameters['exerciseId']}'),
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
        sharedProgramRepositoryProvider.overrideWithValue(
          cloud ?? FakeSharedProgramRepository(),
        ),
        canShareProgramsProvider.overrideWithValue(hasAccount),
        programLinkHostProvider.overrideWithValue(linkHost),
        sharerNameSuggestionProvider.overrideWithValue('Sam'),
        shareTextProvider.overrideWithValue(
          (text) async => shared?.add(text),
        ),
        sharedPreferencesProvider.overrideWithValue(preferences),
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
