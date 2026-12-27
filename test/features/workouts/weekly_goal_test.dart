import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/weekly_goal.dart';

/// Days of December 2026; the 21st and 28th are Mondays.
Set<DateTime> _days(List<int> days) => {
  for (final d in days) DateTime(2026, 12, d),
};

void main() {
  // Wednesday of the week of Monday 28.
  final today = DateTime(2026, 12, 30);

  test('counts the days of the current week only', () {
    final p = goalProgress(
      trainedDays: _days([27, 28, 29]),
      goal: 3,
      today: today,
    );
    expect(p.daysThisWeek, 2, reason: 'the 27th is the Sunday before');
    expect(p.met, isFalse);
    expect(p.remaining, 1);
  });

  test('no training: no streak', () {
    final p = goalProgress(trainedDays: const {}, goal: 3, today: today);
    expect((p.daysThisWeek, p.streakWeeks, p.remaining), (0, 0, 3));
  });

  test('a week in progress does not break the streak', () {
    final p = goalProgress(
      // Weeks of the 14th and the 21st met (2 days each); this week: 1.
      trainedDays: _days([14, 16, 21, 23, 28]),
      goal: 2,
      today: today,
    );
    expect(p.streakWeeks, 2);
    expect(p.met, isFalse);
  });

  test('the current week counts once the goal is met', () {
    final p = goalProgress(
      trainedDays: _days([21, 23, 28, 29]),
      goal: 2,
      today: today,
    );
    expect(p.met, isTrue);
    expect(p.remaining, 0);
    expect(p.streakWeeks, 2);
  });

  test('a missed week ends the streak', () {
    final p = goalProgress(
      // Week of the 7th met, week of the 14th missed, week of the 21st met.
      trainedDays: _days([7, 9, 14, 21, 22]),
      goal: 2,
      today: today,
    );
    expect(p.streakWeeks, 1);
  });

  test('extra days in a week still count once', () {
    final p = goalProgress(
      trainedDays: _days([21, 22, 23, 24, 25, 26, 27]),
      goal: 1,
      today: today,
    );
    expect(p.streakWeeks, 1);
  });

  test('goal outside 1-7 is clamped', () {
    expect(goalProgress(trainedDays: const {}, goal: 0, today: today).goal, 1);
    expect(goalProgress(trainedDays: const {}, goal: 9, today: today).goal, 7);
  });

  test('streaks cross the new year', () {
    final p = goalProgress(
      trainedDays: {
        ..._days([28]),
        DateTime(2027, 1, 4),
      },
      goal: 1,
      today: DateTime(2027, 1, 5),
    );
    expect(p.streakWeeks, 2);
  });
}
