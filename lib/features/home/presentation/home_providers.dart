import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/time/clock_provider.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:primallift/features/workouts/domain/week.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';
import 'package:primallift/features/workouts/presentation/workout_log_providers.dart';

/// Today at local midnight.
final todayProvider = Provider<DateTime>((ref) {
  final now = ref.watch(clockProvider)();
  return DateTime(now.year, now.month, now.day);
});

/// Monday to Sunday of the current week, aligned with program schedules.
final currentWeekProvider = Provider<List<DateTime>>(
  (ref) => weekDaysOf(ref.watch(todayProvider)),
);

/// Every set logged this week, live-updated.
final weekSetsProvider = StreamProvider<List<WorkoutSet>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const []);
  final week = ref.watch(currentWeekProvider);
  return ref
      .watch(workoutRepositoryProvider)
      .watchRange(uid, week.first, week.last);
});

/// Every day the user trained, live-updated.
final trainingDaysProvider = StreamProvider<Set<DateTime>>((ref) {
  final uid = ref.watch(currentUserIdProvider);
  if (uid == null) return Stream.value(const {});
  return ref.watch(workoutRepositoryProvider).watchTrainingDays(uid);
});

/// The weekly goal and streak. Until the first query answers, it counts no
/// training day rather than waiting: the local database answers at once.
final goalProgressProvider = Provider<GoalProgress>(
  (ref) => goalProgress(
    trainedDays: ref.watch(trainingDaysProvider).value ?? const {},
    goal: ref.watch(settingsProvider.select((s) => s.weeklyGoal)),
    today: ref.watch(todayProvider),
  ),
);
