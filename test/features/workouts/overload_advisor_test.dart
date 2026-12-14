import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/workouts/domain/overload_advisor.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

const _target = ProgramExercise('bench', sets: 3, min: 8, max: 12);

ExerciseSession _session(List<(double, int)> sets) => ExerciseSession(
  exerciseId: 'bench',
  day: DateTime(2026, 12, 7),
  sets: [
    for (final (i, (weight, reps)) in sets.indexed)
      WorkoutSet(
        id: '$i',
        exerciseId: 'bench',
        day: DateTime(2026, 12, 7),
        setIndex: i + 1,
        weightKg: weight,
        reps: reps,
      ),
  ],
);

OverloadAdvice? _advise(
  ExerciseSession? last, {
  ProgramExercise? target = _target,
  WeightUnit unit = WeightUnit.kg,
}) => adviseOverload(last: last, target: target, unit: unit);

void main() {
  test('top of the range on every set: add 2.5 kg', () {
    final advice = _advise(_session([(60, 12), (60, 12), (60, 13)]));

    final add = advice! as AddWeightAdvice;
    expect(add.reps, 12);
    expect(add.weight, 62.5);
  });

  test('a set below the top: one more rep at the same weight', () {
    final advice = _advise(_session([(60, 12), (60, 11), (60, 10)]));

    expect(advice, isA<MoreRepsAdvice>());
    expect((advice! as MoreRepsAdvice).weight, 60);
  });

  test('fewer working sets than the program asks: not there yet', () {
    final advice = _advise(_session([(60, 12), (60, 12)]));
    expect(advice, isA<MoreRepsAdvice>());
  });

  test('lighter warm-up sets are ignored', () {
    final advice = _advise(
      _session([(40, 8), (60, 12), (60, 12), (60, 12)]),
    );
    expect(advice, isA<AddWeightAdvice>());
    expect((advice! as AddWeightAdvice).weight, 62.5);
  });

  test('in lb: rounded current weight plus 5 lb', () {
    // 135 lb typed by the user, stored in kg.
    final kg = WeightUnit.lb.toKg(135);
    final add = _advise(
      _session([(kg, 12), (kg, 12), (kg, 12)]),
      unit: WeightUnit.lb,
    );
    expect((add! as AddWeightAdvice).weight, 140);

    final more = _advise(_session([(kg, 9)]), unit: WeightUnit.lb);
    expect((more! as MoreRepsAdvice).weight, 135);
  });

  test('bodyweight: more reps, or nothing once at the top', () {
    final more = _advise(_session([(0, 10), (0, 9), (0, 8)]));
    expect(more, isA<MoreRepsAdvice>());
    expect((more! as MoreRepsAdvice).weight, isNull);

    expect(_advise(_session([(0, 12), (0, 12), (0, 12)])), isNull);
  });

  test('no advice without a program target, for timed targets, or without '
      'a previous session', () {
    final session = _session([(60, 12), (60, 12), (60, 12)]);

    expect(_advise(session, target: null), isNull);
    expect(
      _advise(
        session,
        target: const ProgramExercise(
          'plank',
          sets: 3,
          min: 30,
          max: 45,
          unit: TargetUnit.seconds,
        ),
      ),
      isNull,
    );
    expect(_advise(null), isNull);
  });

  test('the increment is 2.5 kg / 5 lb', () {
    expect(overloadIncrement, {WeightUnit.kg: 2.5, WeightUnit.lb: 5});
  });
}
