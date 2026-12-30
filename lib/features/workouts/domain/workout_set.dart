import 'package:freezed_annotation/freezed_annotation.dart';

part 'workout_set.freezed.dart';

/// One logged set: [reps] repetitions at [weightKg] (0 = bodyweight).
@freezed
abstract class WorkoutSet with _$WorkoutSet {
  const factory WorkoutSet({
    required String id,
    required String exerciseId,

    /// Training day at local midnight.
    required DateTime day,

    /// Position in the session, from 1.
    required int setIndex,
    required double weightKg,
    required int reps,

    /// When the set was last saved; null when unknown. The app does
    /// not time workouts: this is the closest thing to when it was done.
    DateTime? savedAt,
  }) = _WorkoutSet;
}

/// The sets of one exercise on one day, in order.
class ExerciseSession {
  ExerciseSession({
    required this.exerciseId,
    required this.day,
    required List<WorkoutSet> sets,
  }) : sets = List.unmodifiable(sets);

  final String exerciseId;
  final DateTime day;
  final List<WorkoutSet> sets;

  /// Heaviest set (most reps on a tie), used as the session's headline.
  WorkoutSet get bestSet => sets.reduce(
    (a, b) =>
        b.weightKg > a.weightKg || (b.weightKg == a.weightKg && b.reps > a.reps)
        ? b
        : a,
  );
}

/// Groups [sets] of one day by exercise, keeping the order in which each
/// exercise was first logged.
List<ExerciseSession> groupByExercise(List<WorkoutSet> sets) {
  final byExercise = <String, List<WorkoutSet>>{};
  for (final set in sets) {
    byExercise.putIfAbsent(set.exerciseId, () => []).add(set);
  }
  return [
    for (final entry in byExercise.entries)
      ExerciseSession(
        exerciseId: entry.key,
        day: entry.value.first.day,
        sets: entry.value..sort((a, b) => a.setIndex.compareTo(b.setIndex)),
      ),
  ];
}

/// `yyyy-MM-dd` key of a local calendar day.
String dayKey(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

/// Inverse of [dayKey]; local midnight.
DateTime parseDayKey(String key) {
  final parts = key.split('-').map(int.parse).toList();
  return DateTime(parts[0], parts[1], parts[2]);
}

/// [parseDayKey] for untrusted input (e.g. a deep link); null when invalid.
DateTime? tryParseDayKey(String? key) {
  if (key == null || !RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(key)) return null;
  final day = parseDayKey(key);
  return dayKey(day) == key ? day : null;
}
