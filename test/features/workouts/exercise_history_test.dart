import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/exercise_history.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

WorkoutSet _set(String id, DateTime day, int index, double kg, int reps) =>
    WorkoutSet(
      id: id,
      exerciseId: 'bench',
      day: day,
      setIndex: index,
      weightKg: kg,
      reps: reps,
    );

void main() {
  final monday = DateTime(2026, 12, 7);
  final wednesday = DateTime(2026, 12, 9);

  test('no sets: no history', () {
    expect(exerciseHistory(const []), isEmpty);
  });

  test('groups by day, newest first, sets in logging order', () {
    final history = exerciseHistory([
      _set('m2', monday, 2, 60, 8),
      _set('w1', wednesday, 1, 60, 8),
      _set('m1', monday, 1, 60, 10),
    ]);

    expect(history.map((d) => d.day), [wednesday, monday]);
    expect(history.last.sets.map((s) => s.id), ['m1', 'm2']);
  });

  test('marks the sets that beat every earlier day', () {
    final history = exerciseHistory([
      _set('m1', monday, 1, 60, 8),
      _set('w1', wednesday, 1, 62.5, 8),
      _set('w2', wednesday, 2, 60, 8),
    ]);

    expect(history.first.prSetIds, {'w1'});
    // The first session has nothing to beat.
    expect(history.last.prSetIds, isEmpty);
  });
}
