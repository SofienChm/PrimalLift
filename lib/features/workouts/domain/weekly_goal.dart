import 'package:primallift/features/workouts/domain/week.dart';

/// Bounds of the weekly goal: training days per week.
abstract final class WeeklyGoal {
  static const min = 1;
  static const max = 7;

  /// Chosen by the product owner.
  static const defaultDays = 3;
}

/// Where the user stands against their weekly goal.
class GoalProgress {
  const GoalProgress({
    required this.goal,
    required this.daysThisWeek,
    required this.streakWeeks,
  });

  /// Training days per week the user aims for.
  final int goal;

  /// Days of the current week (Monday first) with at least one logged set.
  final int daysThisWeek;

  /// Weeks in a row in which the goal was met. The current week counts once
  /// met; until then it does not break the streak, as it is not over.
  final int streakWeeks;

  bool get met => daysThisWeek >= goal;

  /// Training days still needed this week; 0 once met.
  int get remaining => met ? 0 : goal - daysThisWeek;
}

/// Computes [GoalProgress] from every training day of the user. Weeks start
/// on Monday, like program schedules. The current [goal] applies to past
/// weeks too (it is not stored per week).
GoalProgress goalProgress({
  required Set<DateTime> trainedDays,
  required int goal,
  required DateTime today,
}) {
  final target = goal.clamp(WeeklyGoal.min, WeeklyGoal.max);
  final perWeek = <DateTime, int>{};
  for (final day in trainedDays) {
    final monday = weekDaysOf(day).first;
    perWeek[monday] = (perWeek[monday] ?? 0) + 1;
  }
  int daysIn(DateTime monday) => perWeek[monday] ?? 0;
  // Calendar fields, not Durations, so DST never shifts a week.
  DateTime weekBefore(DateTime monday) =>
      DateTime(monday.year, monday.month, monday.day - 7);

  final thisWeek = weekDaysOf(today).first;
  final daysThisWeek = daysIn(thisWeek);
  var streak = 0;
  var week = daysThisWeek >= target ? thisWeek : weekBefore(thisWeek);
  while (daysIn(week) >= target) {
    streak++;
    week = weekBefore(week);
  }
  return GoalProgress(
    goal: target,
    daysThisWeek: daysThisWeek,
    streakWeeks: streak,
  );
}
