import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/exercise_progress.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

var _ids = 0;

WorkoutSet _set(DateTime day, double weightKg, int reps, {int index = 1}) =>
    WorkoutSet(
      id: '${_ids++}',
      exerciseId: 'bench',
      day: day,
      setIndex: index,
      weightKg: weightKg,
      reps: reps,
    );

final _today = DateTime(2026, 12, 9);

void main() {
  test('one point per day, oldest first, whatever the input order', () {
    final progress = ExerciseProgress.from([
      _set(DateTime(2026, 12, 7), 60, 8),
      _set(DateTime(2026, 11, 30), 55, 10),
      _set(DateTime(2026, 12, 7), 65, 5, index: 2),
    ]);

    expect(progress.sessionCount, 2);
    expect(
      progress.series(ProgressMetric.bestWeight, ProgressRange.all, _today),
      [
        (day: DateTime(2026, 11, 30), value: 55.0),
        (day: DateTime(2026, 12, 7), value: 65.0),
      ],
    );
    expect(
      progress
          .series(ProgressMetric.volume, ProgressRange.all, _today)
          .map((p) => p.value),
      [550.0, 60 * 8 + 65 * 5],
    );
  });

  test('weighted exercises chart weight and volume', () {
    final progress = ExerciseProgress.from([_set(_today, 60, 8)]);
    expect(progress.isBodyweight, isFalse);
    expect(progress.metrics, [
      ProgressMetric.bestWeight,
      ProgressMetric.volume,
    ]);
    expect(ProgressMetric.bestWeight.isWeight, isTrue);
  });

  test('bodyweight exercises chart reps instead', () {
    final progress = ExerciseProgress.from([
      _set(DateTime(2026, 12, 7), 0, 12),
      _set(_today, 0, 15),
      _set(_today, 0, 10, index: 2),
    ]);

    expect(progress.isBodyweight, isTrue);
    expect(progress.metrics, [
      ProgressMetric.bestReps,
      ProgressMetric.totalReps,
    ]);
    expect(ProgressMetric.bestReps.isWeight, isFalse);
    expect(
      progress
          .series(ProgressMetric.bestReps, ProgressRange.all, _today)
          .map((p) => p.value),
      [12.0, 15.0],
    );
    expect(
      progress
          .series(ProgressMetric.totalReps, ProgressRange.all, _today)
          .map((p) => p.value),
      [12.0, 25.0],
    );
  });

  test('ranges cut by calendar months, boundary day included', () {
    final progress = ExerciseProgress.from([
      _set(DateTime(2026, 6, 2), 40, 8),
      _set(DateTime(2026, 9, 8), 45, 8),
      _set(DateTime(2026, 9, 9), 50, 8),
      _set(DateTime(2026, 11, 9), 55, 8),
      _set(_today, 60, 8),
    ]);
    List<double> values(ProgressRange r) => progress
        .series(ProgressMetric.bestWeight, r, _today)
        .map((p) => p.value)
        .toList();

    expect(values(ProgressRange.oneMonth), [55, 60]);
    expect(values(ProgressRange.threeMonths), [50, 55, 60]);
    expect(values(ProgressRange.all), [40, 45, 50, 55, 60]);
  });

  test('one month before the 31st normalizes like DateTime does', () {
    final progress = ExerciseProgress.from([
      _set(DateTime(2026, 3, 2), 40, 8),
      _set(DateTime(2026, 3, 3), 45, 8),
    ]);
    final points = progress.series(
      ProgressMetric.bestWeight,
      ProgressRange.oneMonth,
      DateTime(2026, 3, 31),
    );
    // "31 February 2026" is 3 March.
    expect(points.map((p) => p.value), [45]);
  });

  test('no history', () {
    final progress = ExerciseProgress.from(const []);
    expect(progress.sessionCount, 0);
    expect(
      progress.series(ProgressMetric.bestWeight, ProgressRange.all, _today),
      isEmpty,
    );
  });
}
