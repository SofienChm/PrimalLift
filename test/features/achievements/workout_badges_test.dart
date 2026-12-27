import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/achievements/domain/workout_badges.dart';

Set<DateTime> _days(int count) => {
  for (var i = 0; i < count; i++) DateTime(2026, 1, 1 + i),
};

void main() {
  test('no training day: every badge locked at 0', () {
    final badges = workoutBadges(const {});
    expect(badges.map((b) => b.milestone), workoutMilestones);
    expect(badges.every((b) => !b.earned && b.progress == 0), isTrue);
  });

  test('first day earns the first badge on that day', () {
    final badges = workoutBadges({DateTime(2026, 3, 9)});
    expect(badges.first.earned, isTrue);
    expect(badges.first.earnedOn, DateTime(2026, 3, 9));
    expect(badges[1].earned, isFalse);
    expect(badges[1].progress, 1);
  });

  test('a badge is dated by the day that reached it, in date order', () {
    // Unordered input: the 10th day by date is 10 January.
    final days = _days(12).toList().reversed.toSet();
    final ten = workoutBadges(days)[1];
    expect(ten.milestone, 10);
    expect(ten.earnedOn, DateTime(2026, 1, 10));
    expect(ten.progress, 10);
  });

  test('progress is capped at the milestone and counts every day', () {
    final badges = workoutBadges(_days(30));
    expect(badges.where((b) => b.earned).map((b) => b.milestone), [1, 10, 25]);
    expect(badges[3].progress, 30);
    expect(badges[2].progress, 25);
  });
}
