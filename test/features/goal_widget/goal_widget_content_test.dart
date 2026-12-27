import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/goal_widget/domain/goal_widget_content.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';

final GoalWidgetTexts _texts = (
  title: 'Weekly goal',
  progress: (days, goal) => '$days / $goal',
  streak: (weeks) => '$weeks weeks',
);

GoalWidgetContent _content(int days, int streak, {int goal = 3}) =>
    goalWidgetContent(
      progress: GoalProgress(
        goal: goal,
        daysThisWeek: days,
        streakWeeks: streak,
      ),
      // Thursday 31 December 2026.
      today: DateTime(2026, 12, 31),
      texts: _texts,
    );

void main() {
  test('this week: days, goal, streak, and the Monday', () {
    final c = _content(2, 4);
    expect(c.weekStart, '2026-12-28');
    expect(c.title, 'Weekly goal');
    expect(c.progressNow, '2 / 3');
    expect(c.streakNow, '4 weeks');
    expect(c.progressNext, '0 / 3');
    expect(c.progressLater, '0 / 3');
  });

  test('goal met: the streak lives on next week', () {
    expect(_content(3, 5).streakNext, '5 weeks');
  });

  test('goal not met: the streak ends next week', () {
    expect(_content(2, 4).streakNext, isEmpty);
  });

  test('no streak: empty text', () {
    final c = _content(0, 0);
    expect(c.streakNow, isEmpty);
    expect(c.streakNext, isEmpty);
  });

  test('data uses the native keys, and keys lists them all', () {
    final data = _content(1, 1).toData();
    expect(data.keys, unorderedEquals(GoalWidgetContent.keys));
    expect(data['goal_progress_now'], '1 / 3');
  });
}
