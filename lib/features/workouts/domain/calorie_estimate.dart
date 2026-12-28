import 'package:primallift/features/workouts/domain/workout_set.dart';

/// MET of a day with at least one weighted set (resistance training).
const metWeighted = 5.0;

/// MET of a bodyweight-only day (lighter effort).
const metBodyweight = 3.5;

/// Time under effort counted per set, on top of the rest between sets.
const workPerSet = Duration(seconds: 45);

/// A day's workout as estimated from its sets: the app does not time
/// workouts, so the duration comes from the number of sets.
class WorkoutEstimate {
  const WorkoutEstimate({
    required this.duration,
    required this.kcal,
    required this.end,
  });

  /// Sets × ([workPerSet] + the rest between sets).
  final Duration duration;

  /// Active calories burned by the workout.
  final double kcal;

  /// When the last set was saved; null when unknown (sets saved before the
  /// app kept save times, or from tests).
  final DateTime? end;

  /// The workout is assumed to end at the last save.
  DateTime? get start => end?.subtract(duration);
}

/// Estimates the workout of one day from its [sets], with the usual
/// formula kcal = MET × body weight (kg) × hours. Null when there is no set
/// or the body weight is unknown: the estimate never guesses a weight.
WorkoutEstimate? estimateWorkout({
  required List<WorkoutSet> sets,
  required double? bodyWeightKg,
  required Duration rest,
}) {
  if (sets.isEmpty || bodyWeightKg == null || bodyWeightKg <= 0) return null;
  final duration = (workPerSet + rest) * sets.length;
  final met = sets.any((s) => s.weightKg > 0) ? metWeighted : metBodyweight;
  final hours = duration.inSeconds / Duration.secondsPerHour;
  DateTime? end;
  for (final set in sets) {
    final saved = set.savedAt;
    if (saved != null && (end == null || saved.isAfter(end))) end = saved;
  }
  return WorkoutEstimate(
    duration: duration,
    kcal: met * bodyWeightKg * hours,
    end: end,
  );
}
