import 'package:primallift/features/workouts/domain/workout_set.dart';

/// Totals of a period of training, e.g. the current week.
class TrainingSummary {
  const TrainingSummary({
    required this.trainedDays,
    required this.setCount,
    required this.volumeKg,
  });

  /// Days with at least one logged set, at local midnight.
  final Set<DateTime> trainedDays;
  final int setCount;

  /// Sum of weight × reps, in kilograms. Bodyweight sets count as 0.
  final double volumeKg;

  /// Exercises logged on [day].
  static Set<String> exercisesOn(List<WorkoutSet> sets, DateTime day) => {
    for (final s in sets)
      if (dayKey(s.day) == dayKey(day)) s.exerciseId,
  };
}

/// Summarizes [sets].
TrainingSummary summarize(List<WorkoutSet> sets) => TrainingSummary(
  trainedDays: {
    for (final s in sets) DateTime(s.day.year, s.day.month, s.day.day),
  },
  setCount: sets.length,
  volumeKg: sets.fold(0, (sum, s) => sum + s.weightKg * s.reps),
);
