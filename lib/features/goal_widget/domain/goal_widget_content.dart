import 'package:primallift/features/workouts/domain/week.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';

/// Localized texts of the home-screen widget, from the app's l10n.
typedef GoalWidgetTexts = ({
  String title,
  String Function(int days, int goal) progress,
  String Function(int weeks) streak,
});

/// What the home-screen widget shows. The widget cannot compute the goal
/// itself, so the app also gives the texts for next week (no day yet; the
/// streak lives on only if this week's goal is met) and for any later week
/// (no day, no streak), in case the app is not opened in between. The
/// native side picks one from [weekStart].
class GoalWidgetContent {
  const GoalWidgetContent({
    required this.weekStart,
    required this.title,
    required this.progressNow,
    required this.streakNow,
    required this.progressNext,
    required this.streakNext,
    required this.progressLater,
  });

  /// Monday of the current week, `yyyy-MM-dd` (local).
  final String weekStart;
  final String title;
  final String progressNow;

  /// Empty when there is no streak.
  final String streakNow;
  final String progressNext;
  final String streakNext;
  final String progressLater;

  /// Keys read by the native widgets (Android `GoalWidgetProvider`, iOS
  /// `PrimalLiftGoalWidget`): keep them in sync.
  Map<String, String> toData() => {
    'goal_week_start': weekStart,
    'goal_title': title,
    'goal_progress_now': progressNow,
    'goal_streak_now': streakNow,
    'goal_progress_next': progressNext,
    'goal_streak_next': streakNext,
    'goal_progress_later': progressLater,
  };

  /// Every key, to clear the widget.
  static const keys = [
    'goal_week_start',
    'goal_title',
    'goal_progress_now',
    'goal_streak_now',
    'goal_progress_next',
    'goal_streak_next',
    'goal_progress_later',
  ];
}

GoalWidgetContent goalWidgetContent({
  required GoalProgress progress,
  required DateTime today,
  required GoalWidgetTexts texts,
}) {
  final monday = weekDaysOf(today).first;
  String streak(int weeks) => weeks > 0 ? texts.streak(weeks) : '';
  return GoalWidgetContent(
    weekStart:
        '${monday.year.toString().padLeft(4, '0')}-'
        '${monday.month.toString().padLeft(2, '0')}-'
        '${monday.day.toString().padLeft(2, '0')}',
    title: texts.title,
    progressNow: texts.progress(progress.daysThisWeek, progress.goal),
    streakNow: streak(progress.streakWeeks),
    progressNext: texts.progress(0, progress.goal),
    streakNext: streak(progress.met ? progress.streakWeeks : 0),
    progressLater: texts.progress(0, progress.goal),
  );
}

/// The home-screen widget of the platform.
abstract interface class GoalWidgetGateway {
  Future<void> publish(GoalWidgetContent content);

  /// Back to the "open the app" state, e.g. after the data was erased.
  Future<void> clear();
}
