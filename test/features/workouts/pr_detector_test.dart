import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

final _mon = DateTime(2026, 12, 7);
final _wed = DateTime(2026, 12, 9);
final _fri = DateTime(2026, 12, 11);

var _ids = 0;

WorkoutSet _set(
  DateTime day,
  double weightKg,
  int reps, {
  String exercise = 'bench',
  int index = 1,
}) => WorkoutSet(
  id: '${_ids++}',
  exerciseId: exercise,
  day: day,
  setIndex: index,
  weightKg: weightKg,
  reps: reps,
);

void main() {
  test('first session of an exercise sets no record', () {
    expect(detectPrs([_set(_wed, 60, 8)], _wed), isEmpty);
  });

  test('heaviest weight ever is a weight record', () {
    final prs = detectPrs([
      _set(_mon, 60, 8),
      _set(_wed, 60, 8),
      _set(_wed, 62.5, 5, index: 2),
    ], _wed);

    final pr = prs.single;
    expect(pr.type, PrType.weight);
    expect(pr.set.weightKg, 62.5);
    expect(pr.previousBest.weightKg, 60);
  });

  test('ties are not records', () {
    expect(detectPrs([_set(_mon, 60, 8), _set(_wed, 60, 8)], _wed), isEmpty);
  });

  test('more reps at the same or a lighter weight than ever is a reps '
      'record', () {
    final prs = detectPrs([
      _set(_mon, 60, 8),
      _set(_mon, 70, 3, index: 2),
      _set(_wed, 60, 9),
    ], _wed);

    final pr = prs.single;
    expect(pr.type, PrType.reps);
    expect(pr.set.reps, 9);
    expect(pr.previousBest.reps, 8);
  });

  test('more reps than a heavier earlier set also counts', () {
    // 9 reps at 60 beats 8 reps at 65.
    final prs = detectPrs([_set(_mon, 65, 8), _set(_wed, 60, 9)], _wed);
    expect(prs.single.type, PrType.reps);
  });

  test('a heavier set with fewer reps is no reps record', () {
    final prs = detectPrs([_set(_mon, 60, 10), _set(_wed, 55, 10)], _wed);
    expect(prs, isEmpty);
  });

  test('keeps one record per type: the heaviest qualifying set', () {
    final prs = detectPrs([
      _set(_mon, 60, 8),
      _set(_mon, 50, 10, index: 2),
      _set(_wed, 50, 12),
      _set(_wed, 60, 9, index: 2),
      _set(_wed, 65, 3, index: 3),
    ], _wed);

    expect(prs.map((p) => (p.type, p.set.weightKg, p.set.reps)), [
      (PrType.weight, 65.0, 3),
      (PrType.reps, 60.0, 9),
    ]);
  });

  test('sets of the same day never beat each other', () {
    final prs = detectPrs([
      _set(_mon, 60, 8),
      _set(_wed, 60, 8),
      _set(_wed, 60, 8, index: 2),
    ], _wed);
    expect(prs, isEmpty);
  });

  test('later days are ignored', () {
    final prs = detectPrs([
      _set(_mon, 60, 8),
      _set(_wed, 62.5, 8),
      _set(_fri, 100, 8),
    ], _wed);
    expect(prs.single.set.weightKg, 62.5);
  });

  test('exercises are compared only with themselves', () {
    final prs = detectPrs([
      _set(_mon, 100, 5, exercise: 'squat'),
      _set(_mon, 60, 8),
      _set(_wed, 80, 5, exercise: 'squat'),
      _set(_wed, 62.5, 8),
    ], _wed);
    expect(prs.single.exerciseId, 'bench');
  });

  test('bodyweight sets get reps records only', () {
    final prs = detectPrs([_set(_mon, 0, 15), _set(_wed, 0, 18)], _wed);
    expect(prs.single.type, PrType.reps);
  });

  test('the same weight typed in lb is not a record from float noise', () {
    final kg = WeightUnit.lb.toKg(135);
    final prs = detectPrs([
      _set(_mon, kg, 5),
      _set(_wed, WeightUnit.lb.toKg(135), 5),
    ], _wed);
    expect(prs, isEmpty);
  });
}
