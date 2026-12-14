import 'package:primallift/features/workouts/domain/workout_set.dart';

/// What kind of personal record a set beat.
enum PrType {
  /// Heaviest weight ever lifted on the exercise.
  weight,

  /// More reps than ever before at this weight or heavier.
  reps,
}

/// A set that beat everything logged on earlier days.
class PersonalRecord {
  const PersonalRecord({
    required this.type,
    required this.set,
    required this.previousBest,
  });

  final PrType type;
  final WorkoutSet set;

  /// The earlier set it beat.
  final WorkoutSet previousBest;

  String get exerciseId => set.exerciseId;
}

// Weights converted from lb are not round in kg; never let float noise
// create or hide a record.
const double _epsilon = 1e-6;

/// Personal records set on [day], at most one of each [PrType] per exercise.
///
/// [sets] holds the sets of the exercises to check, on [day] and on any
/// earlier day (later days are ignored). Sets of the same day never beat each
/// other, and an exercise's first session sets no record: there is nothing
/// to beat yet.
List<PersonalRecord> detectPrs(Iterable<WorkoutSet> sets, DateTime day) {
  final byExercise =
      <String, ({List<WorkoutSet> before, List<WorkoutSet> on})>{};
  for (final set in sets) {
    final group = byExercise.putIfAbsent(
      set.exerciseId,
      () => (before: [], on: []),
    );
    if (set.day.isBefore(day)) {
      group.before.add(set);
    } else if (_sameDay(set.day, day)) {
      group.on.add(set);
    }
  }

  return [
    for (final group in byExercise.values)
      if (group.before.isNotEmpty && group.on.isNotEmpty) ...[
        ?_weightPr(group.before, group.on),
        ?_repsPr(group.before, group.on),
      ],
  ];
}

PersonalRecord? _weightPr(List<WorkoutSet> before, List<WorkoutSet> on) {
  final best = before.reduce(_heavier);
  final top = on.reduce(_heavier);
  if (top.weightKg <= best.weightKg + _epsilon) return null;
  return PersonalRecord(type: PrType.weight, set: top, previousBest: best);
}

PersonalRecord? _repsPr(List<WorkoutSet> before, List<WorkoutSet> on) {
  PersonalRecord? record;
  for (final set in on) {
    // Earlier sets at this weight or heavier; none means a new weight,
    // which is a weight record, not a reps one.
    final comparable = before.where(
      (b) => b.weightKg >= set.weightKg - _epsilon,
    );
    if (comparable.isEmpty) continue;
    final best = comparable.reduce((a, b) => b.reps > a.reps ? b : a);
    if (set.reps <= best.reps) continue;
    // Keep the most impressive one: heaviest, then most reps.
    if (record == null || _heavier(record.set, set) == set) {
      record = PersonalRecord(type: PrType.reps, set: set, previousBest: best);
    }
  }
  return record;
}

/// The heavier of two sets, most reps on a tie, the first on a full tie.
WorkoutSet _heavier(WorkoutSet a, WorkoutSet b) {
  if (b.weightKg > a.weightKg + _epsilon) return b;
  if (b.weightKg < a.weightKg - _epsilon) return a;
  return b.reps > a.reps ? b : a;
}

bool _sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;
