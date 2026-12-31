import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/app/app_redirect.dart';
import 'package:primallift/app/goal_widget_host.dart';
import 'package:primallift/app/screen_tracking.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/achievements/presentation/badges_screen.dart';
import 'package:primallift/features/app_update/presentation/update_host.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/auth/presentation/auth_screen.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_detail_screen.dart';
import 'package:primallift/features/exercises/presentation/muscle_exercises_screen.dart';
import 'package:primallift/features/explore/presentation/explore_screen.dart';
import 'package:primallift/features/explore/presentation/program_detail_screen.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_host.dart';
import 'package:primallift/features/health_sync/presentation/health_sync_screen.dart';
import 'package:primallift/features/home/presentation/home_screen.dart';
import 'package:primallift/features/home_workout/presentation/home_equipment_screen.dart';
import 'package:primallift/features/home_workout/presentation/home_workout_screen.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';
import 'package:primallift/features/notifications/presentation/reminder_host.dart';
import 'package:primallift/features/notifications/presentation/reminders_screen.dart';
import 'package:primallift/features/onboarding/presentation/loading_screen.dart';
import 'package:primallift/features/onboarding/presentation/welcome_screen.dart';
import 'package:primallift/features/profile/presentation/edit_profile_screen.dart';
import 'package:primallift/features/profile/presentation/you_screen.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/presentation/custom_program_detail_screen.dart';
import 'package:primallift/features/routines/presentation/custom_program_editor_screen.dart';
import 'package:primallift/features/routines/presentation/routine_detail_screen.dart';
import 'package:primallift/features/routines/presentation/routine_editor_screen.dart';
import 'package:primallift/features/routines/presentation/shared_program_screen.dart';
import 'package:primallift/features/shell/presentation/main_shell.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/day_summary_screen.dart';
import 'package:primallift/features/workouts/presentation/exercise_log_screen.dart';
import 'package:primallift/features/workouts/presentation/exercise_progress_screen.dart';
import 'package:primallift/features/workouts/presentation/widgets/exercise_history_view.dart';
import 'package:primallift/features/workouts/presentation/workout_screen.dart';

abstract final class AppRoutes {
  static const String loading = '/loading';
  static const String welcome = '/';
  static const String signUp = '/sign-up';
  static const String signIn = '/sign-in';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String workout = '/workout';
  static const String library = '/library';
  static const String you = '/you';
  static const String editProfile = '/profile/edit';

  /// `/exercise-log/{exerciseId}?day=yyyy-MM-dd&routine={routineId}`; day
  /// defaults to today; `routine` makes the logger use that routine's target.
  static const String exerciseLog = '/exercise-log/:exerciseId';

  /// `/exercise/{exerciseId}?from=log`: an exercise's page (how to do it);
  /// `from=log` hides its log button, the logger being already open.
  static const String exercise = '/exercise/:exerciseId';

  /// `/muscle/{group}`: exercises of one muscle group (Explore > Exercises).
  static const String muscle = '/muscle/:group';

  /// `/exercise-progress/{exerciseId}`: charts of one exercise.
  static const String exerciseProgress = '/exercise-progress/:exerciseId';

  /// `/day-summary?day=yyyy-MM-dd`; day defaults to today.
  static const String daySummary = '/day-summary';

  /// `/program/{programId}`: one program of the Explore tab.
  static const String program = '/program/:programId';

  /// `/routine/{routineId}`: one of the user's routines.
  static const String routine = '/routine/:routineId';

  /// `/routine/{routineId}/edit`: edits a routine.
  static const String routineEdit = '/routine/:routineId/edit';

  /// `/routine-edit`: creates a routine, prefilled with a `RoutineDraft`
  /// passed as `extra` when there is one (e.g. a copied program day).
  static const String routineNew = '/routine-edit';

  /// `/custom-program/{programId}`: one of the user's own programs.
  static const String customProgram = '/custom-program/:programId';

  /// `/custom-program/{programId}/edit`: edits a custom program.
  static const String customProgramEdit = '/custom-program/:programId/edit';

  /// `/custom-program-edit`: creates a custom program.
  static const String customProgramNew = '/custom-program-edit';

  /// `/library/shared-program/{code}`: preview of a program someone shared,
  /// to add it to the library. Above the Library tab, so back returns there
  /// even when a link opened it.
  static const String sharedProgram = 'shared-program/:code';

  /// `/p/{code}`: a program link (`https://<hosting>/p/<code>`) opened by
  /// Android App Links or iOS Universal Links. Never shown: redirected to
  /// the preview once the user is in the app.
  static const String programLink = '/p/:code';

  /// `/reminders`: workout reminder days and time.
  static const String reminders = '/reminders';

  /// `/badges`: workout-count badges.
  static const String badges = '/badges';

  /// `/health`: saving workouts to Apple Health or Health Connect.
  static const String health = '/health';

  /// `/home-workout`: exercises doable with the equipment owned at home.
  static const String homeWorkout = '/home-workout';

  /// `/home-workout/equipment`: changes the equipment owned at home.
  static const String homeEquipment = '/home-workout/equipment';
}

StatefulShellBranch _branch(String path, WidgetBuilder builder) {
  return StatefulShellBranch(
    routes: [
      GoRoute(path: path, builder: (context, state) => builder(context)),
    ],
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  // Per router: a key cannot be shared by two live routers (tests).
  final rootNavigatorKey = GlobalKey<NavigatorState>();
  final appRedirect = AppRedirect();
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(authStateProvider, (_, _) => refresh.value++)
    ..listen(splashDoneProvider, (_, _) => refresh.value++)
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.loading,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      return appRedirect(
        uri: state.uri,
        path: state.matchedLocation,
        authLoading: auth.isLoading,
        splashDone: ref.read(splashDoneProvider),
        user: auth.value,
      );
    },
    routes: [
      GoRoute(
        path: AppRoutes.loading,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        builder: (context, state) => const AuthScreen(mode: AuthMode.signUp),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        builder: (context, state) => const AuthScreen(mode: AuthMode.signIn),
      ),
      GoRoute(
        path: AppRoutes.editProfile,
        builder: (context, state) => const EditProfileScreen(),
      ),
      // Outside the shell: the logger is a full page without the nav bar.
      GoRoute(
        path: AppRoutes.exerciseLog,
        builder: (context, state) {
          final now = DateTime.now();
          final day =
              tryParseDayKey(state.uri.queryParameters['day']) ??
              DateTime(now.year, now.month, now.day);
          return ExerciseLogScreen(
            exerciseId: state.pathParameters['exerciseId']!,
            day: day,
            routineId: state.uri.queryParameters['routine'],
          );
        },
      ),
      GoRoute(
        path: AppRoutes.exercise,
        builder: (context, state) {
          final id = state.pathParameters['exerciseId']!;
          return ExerciseDetailScreen(
            exerciseId: id,
            showLogButton: state.uri.queryParameters['from'] != 'log',
            history: ExerciseHistoryView(exerciseId: id),
            progress: ExerciseProgressView(exerciseId: id),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.muscle,
        builder: (context, state) => MuscleExercisesScreen(
          initial: MuscleGroup.values
              .where((g) => g.name == state.pathParameters['group'])
              .firstOrNull,
        ),
      ),
      GoRoute(
        path: AppRoutes.exerciseProgress,
        builder: (context, state) => ExerciseProgressScreen(
          exerciseId: state.pathParameters['exerciseId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.daySummary,
        builder: (context, state) {
          final now = DateTime.now();
          final day =
              tryParseDayKey(state.uri.queryParameters['day']) ??
              DateTime(now.year, now.month, now.day);
          return DaySummaryScreen(day: day);
        },
      ),
      GoRoute(
        path: AppRoutes.program,
        builder: (context, state) => ProgramDetailScreen(
          programId: state.pathParameters['programId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.routine,
        builder: (context, state) => RoutineDetailScreen(
          routineId: state.pathParameters['routineId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.routineEdit,
        builder: (context, state) => RoutineEditorScreen(
          routineId: state.pathParameters['routineId'],
        ),
      ),
      GoRoute(
        path: AppRoutes.routineNew,
        builder: (context, state) => RoutineEditorScreen(
          initial: state.extra is RoutineDraft
              ? state.extra! as RoutineDraft
              : null,
        ),
      ),
      GoRoute(
        path: AppRoutes.customProgram,
        builder: (context, state) => CustomProgramDetailScreen(
          programId: state.pathParameters['programId']!,
        ),
      ),
      GoRoute(
        path: AppRoutes.customProgramEdit,
        builder: (context, state) => CustomProgramEditorScreen(
          programId: state.pathParameters['programId'],
        ),
      ),
      GoRoute(
        path: AppRoutes.customProgramNew,
        builder: (context, state) => const CustomProgramEditorScreen(),
      ),
      // Only redirected (an invalid code lands on Home).
      GoRoute(
        path: AppRoutes.programLink,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: AppRoutes.reminders,
        builder: (context, state) => const RemindersScreen(),
      ),
      GoRoute(
        path: AppRoutes.badges,
        builder: (context, state) => const BadgesScreen(),
      ),
      GoRoute(
        path: AppRoutes.health,
        builder: (context, state) => const HealthSyncScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeWorkout,
        builder: (context, state) => const HomeWorkoutScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeEquipment,
        builder: (context, state) => const HomeEquipmentScreen(),
      ),
      StatefulShellRoute.indexedStack(
        // While the app is in use: reminders stay scheduled, the home-screen
        // widget and the health app stay up to date, a new store release is
        // announced.
        builder: (context, state, shell) => ReminderHost(
          child: GoalWidgetHost(
            child: HealthSyncHost(
              child: UpdateHost(child: MainShell(navigationShell: shell)),
            ),
          ),
        ),
        branches: [
          _branch(AppRoutes.home, (_) => const HomeScreen()),
          _branch(AppRoutes.explore, (_) => const ExploreScreen()),
          _branch(AppRoutes.workout, (_) => const WorkoutScreen()),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.library,
                builder: (context, state) => const LibraryScreen(),
                routes: [
                  GoRoute(
                    path: AppRoutes.sharedProgram,
                    parentNavigatorKey: rootNavigatorKey,
                    builder: (context, state) => SharedProgramScreen(
                      code: state.pathParameters['code']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          _branch(AppRoutes.you, (_) => const YouScreen()),
        ],
      ),
    ],
  );
  final stopTracking = trackScreens(router, ref.read(analyticsProvider));
  ref
    ..onDispose(stopTracking)
    ..onDispose(router.dispose);
  return router;
});
