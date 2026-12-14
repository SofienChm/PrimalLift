import 'dart:math' as math;

import 'package:primallift/features/workouts/domain/workout_set.dart';

/// What a progress chart plots, one value per training day.
enum ProgressMetric {
  /// Heaviest weight lifted, in kg.
  bestWeight,

  /// Sum of weight × reps, in kg.
  volume,

  /// Most reps in one set (bodyweight exercises).
  bestReps,

  /// Sum of reps (bodyweight exercises).
  totalReps;

  /// Whether values are weights in kg (converted for display).
  bool get isWeight => this == bestWeight || this == volume;
}

/// How far back a chart looks.
enum ProgressRange { oneMonth, threeMonths, all }

/// One value of a chart.
typedef ProgressPoint = ({DateTime day, double value});

/// The history of one exercise, ready to chart.
class ExerciseProgress {
  ExerciseProgress._(this._days);

  /// Builds the progress from every logged set of one exercise.
  factory ExerciseProgress.from(Iterable<WorkoutSet> sets) {
    final byDay = <String, List<WorkoutSet>>{};
    for (final set in sets) {
      byDay.putIfAbsent(dayKey(set.day), () => []).add(set);
    }
    final keys = byDay.keys.toList()..sort();
    return ExerciseProgress._([
      for (final key in keys) (day: parseDayKey(key), sets: byDay[key]!),
    ]);
  }

  final List<({DateTime day, List<WorkoutSet> sets})> _days;

  /// Training days with this exercise.
  int get sessionCount => _days.length;

  /// No set ever had a weight: weight charts would be flat at zero.
  bool get isBodyweight =>
      _days.every((d) => d.sets.every((s) => s.weightKg == 0));

  /// Metrics worth showing for this exercise, the default first.
  List<ProgressMetric> get metrics => isBodyweight
      ? const [ProgressMetric.bestReps, ProgressMetric.totalReps]
      : const [ProgressMetric.bestWeight, ProgressMetric.volume];

  /// One point per training day within [range] of [today], oldest first.
  List<ProgressPoint> series(
    ProgressMetric metric,
    ProgressRange range,
    DateTime today,
  ) {
    final from = switch (range) {
      // Calendar months, not 30-day blocks. DateTime normalizes overflow:
      // one month before 31 March is "31 February", i.e. 3 March.
      ProgressRange.oneMonth => DateTime(
        today.year,
        today.month - 1,
        today.day,
      ),
      ProgressRange.threeMonths => DateTime(
        today.year,
        today.month - 3,
        today.day,
      ),
      ProgressRange.all => null,
    };
    return [
      for (final d in _days)
        if (from == null || !d.day.isBefore(from))
          (day: d.day, value: _value(metric, d.sets)),
    ];
  }

  static double _value(ProgressMetric metric, List<WorkoutSet> sets) =>
      switch (metric) {
        ProgressMetric.bestWeight =>
          sets.map((s) => s.weightKg).reduce(math.max),
        ProgressMetric.volume => sets.fold(
          0,
          (sum, s) => sum + s.weightKg * s.reps,
        ),
        ProgressMetric.bestReps =>
          sets.map((s) => s.reps).reduce(math.max).toDouble(),
        ProgressMetric.totalReps =>
          sets.fold(0, (sum, s) => sum + s.reps).toDouble(),
      };
}
