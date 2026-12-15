import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/auth/presentation/auth_screen.dart';
import 'package:primallift/features/explore/presentation/explore_screen.dart';
import 'package:primallift/features/explore/presentation/program_detail_screen.dart';
import 'package:primallift/features/home/presentation/home_screen.dart';
import 'package:primallift/features/home_workout/presentation/home_equipment_screen.dart';
import 'package:primallift/features/home_workout/presentation/home_workout_screen.dart';
import 'package:primallift/features/library/presentation/library_screen.dart';
import 'package:primallift/features/onboarding/presentation/loading_screen.dart';
import 'package:primallift/features/onboarding/presentation/welcome_screen.dart';
import 'package:primallift/features/profile/presentation/edit_profile_screen.dart';
import 'package:primallift/features/profile/presentation/you_screen.dart';
import 'package:primallift/features/settings/presentation/language_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/shell/presentation/main_shell.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/day_summary_screen.dart';
import 'package:primallift/features/workouts/presentation/exercise_log_screen.dart';
import 'package:primallift/features/workouts/presentation/exercise_progress_screen.dart';
import 'package:primallift/features/workouts/presentation/workout_screen.dart';

abstract final class AppRoutes {
  static const String loading = '/loading';

  /// First launch only: the user picks the app language.
  static const String language = '/language';
  static const String welcome = '/';
  static const String signUp = '/sign-up';
  static const String signIn = '/sign-in';
  static const String home = '/home';
  static const String explore = '/explore';
  static const String workout = '/workout';
  static const String library = '/library';
  static const String you = '/you';
  static const String editProfile = '/profile/edit';

  /// `/exercise-log/{exerciseId}?day=yyyy-MM-dd`; day defaults to today.
  static const String exerciseLog = '/exercise-log/:exerciseId';

  /// `/exercise-progress/{exerciseId}`: charts of one exercise.
  static const String exerciseProgress = '/exercise-progress/:exerciseId';

  /// `/day-summary?day=yyyy-MM-dd`; day defaults to today.
  static const String daySummary = '/day-summary';

  /// `/program/{programId}`: one program of the Explore tab.
  static const String program = '/program/:programId';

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
  final refresh = ValueNotifier<int>(0);
  ref
    ..listen(authStateProvider, (_, _) => refresh.value++)
    ..listen(
      settingsProvider.select((s) => s.languageCode == null),
      (_, _) => refresh.value++,
    )
    ..onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: AppRoutes.loading,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authStateProvider);
      final path = state.matchedLocation;

      // The language comes first, before welcome or the app, and only once.
      final languageChosen = ref.read(settingsProvider).languageCode != null;
      if (!languageChosen) {
        return path == AppRoutes.language ? null : AppRoutes.language;
      }

      // Wait for Firebase to restore a saved session before choosing between
      // the welcome screen and the app, so a signed-in user never sees welcome.
      if (auth.isLoading) {
        return path == AppRoutes.loading ? null : AppRoutes.loading;
      }

      final user = auth.value;
      final isEntry =
          path == AppRoutes.loading ||
          path == AppRoutes.language ||
          path == AppRoutes.welcome ||
          path == AppRoutes.signIn ||
          path == AppRoutes.signUp;

      if (user == null) {
        if (path == AppRoutes.loading || path == AppRoutes.language) {
          return AppRoutes.welcome;
        }
        return isEntry ? null : AppRoutes.welcome;
      }
      // A guest may open sign-up to upgrade their account.
      final guestUpgrading = user.isAnonymous && path == AppRoutes.signUp;
      if (isEntry && !guestUpgrading) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.loading,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: AppRoutes.language,
        builder: (context, state) => const LanguageScreen(),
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
          );
        },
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
        path: AppRoutes.homeWorkout,
        builder: (context, state) => const HomeWorkoutScreen(),
      ),
      GoRoute(
        path: AppRoutes.homeEquipment,
        builder: (context, state) => const HomeEquipmentScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => MainShell(navigationShell: shell),
        branches: [
          _branch(AppRoutes.home, (_) => const HomeScreen()),
          _branch(AppRoutes.explore, (_) => const ExploreScreen()),
          _branch(AppRoutes.workout, (_) => const WorkoutScreen()),
          _branch(AppRoutes.library, (_) => const LibraryScreen()),
          _branch(AppRoutes.you, (_) => const YouScreen()),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
