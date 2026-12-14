import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

/// A progressive overload suggestion for today's session. Advice only: it
/// never fills the logger's fields.
sealed class OverloadAdvice {
  const OverloadAdvice();
}

/// Every working set reached the top of the range: go heavier.
class AddWeightAdvice extends OverloadAdvice {
  const AddWeightAdvice({required this.reps, required this.weight});

  /// The top of the target range that was reached.
  final int reps;

  /// Suggested weight, in the display unit.
  final double weight;
}

/// Not there yet: same weight, one more rep per set.
class MoreRepsAdvice extends OverloadAdvice {
  const MoreRepsAdvice({required this.weight});

  /// Weight to keep, in the display unit; null for bodyweight.
  final double? weight;
}

/// Weight added once the top of the range is reached, per display unit
/// (decided by the product owner: +2.5 kg, i.e. +5 lb).
const Map<WeightUnit, double> overloadIncrement = {
  WeightUnit.kg: 2.5,
  WeightUnit.lb: 5,
};

const double _epsilon = 1e-6;

/// Suggests how to progress on an exercise of the user's program, from its
/// [last] session and its program [target]. Null when there is nothing
/// useful to say: not in a program, timed target, no previous session, or a
/// bodyweight exercise already at the top of its range.
///
/// Working sets are the sets at the heaviest weight of the last session, so
/// lighter warm-up sets never block progress.
OverloadAdvice? adviseOverload({
  required ExerciseSession? last,
  required ProgramExercise? target,
  required WeightUnit unit,
}) {
  if (last == null || last.sets.isEmpty) return null;
  if (target == null || target.unit != TargetUnit.reps) return null;

  final top = last.sets.map((s) => s.weightKg).reduce((a, b) => a > b ? a : b);
  final atTop = last.sets
      .where((s) => (s.weightKg - top).abs() < _epsilon)
      .where((s) => s.reps >= target.max)
      .length;
  final reachedTop = atTop >= target.sets;

  if (top == 0) return reachedTop ? null : const MoreRepsAdvice(weight: null);

  // Round to a loadable value first: lb entries are not round in kg.
  final current = _roundToHalf(unit.fromKg(top));
  return reachedTop
      ? AddWeightAdvice(
          reps: target.max,
          weight: current + overloadIncrement[unit]!,
        )
      : MoreRepsAdvice(weight: current);
}

double _roundToHalf(double value) => (value * 2).round() / 2;
