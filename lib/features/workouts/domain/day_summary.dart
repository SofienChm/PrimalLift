import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

/// How an exercise went compared with its previous session.
enum Trend { up, down, same, firstTime }

/// One exercise of a day, compared with its previous session.
class ExerciseDayLine {
  ExerciseDayLine._({
    required this.exerciseId,
    required this.sets,
    required this.previous,
  });

  final String exerciseId;
  final List<WorkoutSet> sets;

  /// Sets of the latest earlier session of this exercise; null if none.
  final List<WorkoutSet>? previous;

  /// Sum of weight × reps, in kilograms.
  double get volumeKg => _volume(sets);
  int get reps => _reps(sets);

  /// Weighted exercises compare volume; bodyweight ones (no volume on
  /// either side) compare total reps.
  Trend get trend {
    final previous = this.previous;
    if (previous == null) return Trend.firstTime;
    final weighted = volumeKg > 0 || _volume(previous) > 0;
    final now = weighted ? volumeKg : reps.toDouble();
    final before = weighted ? _volume(previous) : _reps(previous).toDouble();
    if ((now - before).abs() < _epsilon) return Trend.same;
    return now > before ? Trend.up : Trend.down;
  }

  /// Change vs the previous session in percent, rounded; null when there is
  /// nothing to compare against (first time, or nothing before).
  int? get changePercent {
    final previous = this.previous;
    if (previous == null) return null;
    final weighted = volumeKg > 0 || _volume(previous) > 0;
    final before = weighted ? _volume(previous) : _reps(previous).toDouble();
    if (before <= 0) return null;
    final now = weighted ? volumeKg : reps.toDouble();
    return ((now - before) / before * 100).round();
  }
}

/// Totals and highlights of one training day.
class DaySummary {
  DaySummary._({
    required this.day,
    required this.exercises,
    required this.prs,
  });

  /// Builds the summary of [day] from [history]: the sets of the day's
  /// exercises on [day] and earlier (later days are ignored).
  factory DaySummary.from(Iterable<WorkoutSet> history, DateTime day) {
    final key = dayKey(day);
    final onDay = <String, List<WorkoutSet>>{};
    final earlier = <String, List<WorkoutSet>>{};
    for (final set in history) {
      final setKey = dayKey(set.day);
      if (setKey == key) {
        onDay.putIfAbsent(set.exerciseId, () => []).add(set);
      } else if (setKey.compareTo(key) < 0) {
        earlier.putIfAbsent(set.exerciseId, () => []).add(set);
      }
    }

    return DaySummary._(
      day: day,
      exercises: [
        for (final MapEntry(key: id, value: sets) in onDay.entries)
          ExerciseDayLine._(
            exerciseId: id,
            sets: List.unmodifiable(
              sets..sort((a, b) => a.setIndex.compareTo(b.setIndex)),
            ),
            previous: _latestSession(earlier[id]),
          ),
      ],
      prs: detectPrs(history, day),
    );
  }

  final DateTime day;
  final List<ExerciseDayLine> exercises;
  final List<PersonalRecord> prs;

  bool get isEmpty => exercises.isEmpty;
  int get setCount => exercises.fold(0, (sum, e) => sum + e.sets.length);
  int get reps => exercises.fold(0, (sum, e) => sum + e.reps);
  double get volumeKg => exercises.fold(0, (sum, e) => sum + e.volumeKg);
}

const double _epsilon = 1e-6;

double _volume(List<WorkoutSet> sets) =>
    sets.fold(0, (sum, s) => sum + s.weightKg * s.reps);

int _reps(List<WorkoutSet> sets) => sets.fold(0, (sum, s) => sum + s.reps);

/// The sets of the most recent day among [sets], or null.
List<WorkoutSet>? _latestSession(List<WorkoutSet>? sets) {
  if (sets == null || sets.isEmpty) return null;
  final latest = sets
      .map((s) => dayKey(s.day))
      .reduce(
        (a, b) => a.compareTo(b) >= 0 ? a : b,
      );
  return [
    for (final s in sets)
      if (dayKey(s.day) == latest) s,
  ];
}
