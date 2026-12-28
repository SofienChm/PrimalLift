import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/calorie_estimate.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

final _day = DateTime(2026, 12, 28);

WorkoutSet _set(int index, double weightKg, {DateTime? savedAt}) => WorkoutSet(
  id: 's$index',
  exerciseId: 'bench',
  day: _day,
  setIndex: index,
  weightKg: weightKg,
  reps: 8,
  savedAt: savedAt,
);

void main() {
  const rest = Duration(seconds: 90);

  test('weighted day: MET 5 × weight × (45 s + rest) per set', () {
    final estimate = estimateWorkout(
      sets: [_set(1, 40), _set(2, 40), _set(3, 0)],
      bodyWeightKg: 70,
      rest: rest,
    )!;
    // 3 × 135 s = 405 s = 0.1125 h.
    expect(estimate.duration, const Duration(seconds: 405));
    expect(estimate.kcal, closeTo(5 * 70 * 0.1125, 1e-9));
  });

  test('bodyweight-only day uses the lighter MET', () {
    final estimate = estimateWorkout(
      sets: [_set(1, 0), _set(2, 0), _set(3, 0)],
      bodyWeightKg: 70,
      rest: rest,
    )!;
    expect(estimate.kcal, closeTo(3.5 * 70 * 0.1125, 1e-9));
  });

  test('a longer rest setting means a longer, costlier workout', () {
    final short = estimateWorkout(
      sets: [_set(1, 40)],
      bodyWeightKg: 70,
      rest: const Duration(seconds: 60),
    )!;
    final long = estimateWorkout(
      sets: [_set(1, 40)],
      bodyWeightKg: 70,
      rest: const Duration(seconds: 180),
    )!;
    expect(long.kcal, greaterThan(short.kcal));
  });

  test('ends at the last save and starts one duration before', () {
    final first = DateTime(2026, 12, 28, 10);
    final last = DateTime(2026, 12, 28, 10, 40);
    final estimate = estimateWorkout(
      sets: [
        _set(1, 40, savedAt: last),
        _set(2, 40, savedAt: first),
      ],
      bodyWeightKg: 70,
      rest: rest,
    )!;
    expect(estimate.end, last);
    expect(estimate.start, last.subtract(const Duration(seconds: 270)));
  });

  test('no save time: no window', () {
    final estimate = estimateWorkout(
      sets: [_set(1, 40)],
      bodyWeightKg: 70,
      rest: rest,
    )!;
    expect(estimate.end, isNull);
    expect(estimate.start, isNull);
  });

  test('no set or no body weight: no estimate', () {
    expect(
      estimateWorkout(sets: const [], bodyWeightKg: 70, rest: rest),
      isNull,
    );
    expect(
      estimateWorkout(sets: [_set(1, 40)], bodyWeightKg: null, rest: rest),
      isNull,
    );
    expect(
      estimateWorkout(sets: [_set(1, 40)], bodyWeightKg: 0, rest: rest),
      isNull,
    );
  });
}
