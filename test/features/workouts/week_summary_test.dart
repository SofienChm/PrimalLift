import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/week_summary.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

WorkoutSet _set(String exercise, DateTime day, double kg, int reps) =>
    WorkoutSet(
      id: '$exercise$day$kg',
      exerciseId: exercise,
      day: day,
      setIndex: 1,
      weightKg: kg,
      reps: reps,
    );

void main() {
  final mon = DateTime(2026, 12, 7);
  final wed = DateTime(2026, 12, 9);
  final sets = [
    _set('bench', mon, 60, 8),
    _set('bench', mon, 60, 6),
    _set('pushup', wed, 0, 20),
    _set('row', wed, 50, 10),
  ];

  test('summarize counts trained days, sets and volume', () {
    final summary = summarize(sets);
    expect(summary.trainedDays, {mon, wed});
    expect(summary.setCount, 4);
    // Bodyweight sets add no volume.
    expect(summary.volumeKg, 60 * 8 + 60 * 6 + 50 * 10);
  });

  test('summarize of nothing is empty', () {
    final summary = summarize(const []);
    expect(summary.trainedDays, isEmpty);
    expect(summary.setCount, 0);
    expect(summary.volumeKg, 0);
  });

  test('exercisesOn lists the exercises logged that day', () {
    expect(TrainingSummary.exercisesOn(sets, wed), {'pushup', 'row'});
    expect(TrainingSummary.exercisesOn(sets, DateTime(2026, 12, 8)), isEmpty);
  });
}
