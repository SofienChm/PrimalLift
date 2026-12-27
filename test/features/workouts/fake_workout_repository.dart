import 'dart:async';

import 'package:primallift/features/workouts/domain/workout_repository.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

/// In-memory [WorkoutRepository] for widget tests (no timers, no database).
class FakeWorkoutRepository implements WorkoutRepository {
  final Map<String, List<WorkoutSet>> _sessions = {};
  final _changes = StreamController<void>.broadcast();
  int _ids = 0;

  /// Sessions passed to [saveSession], for assertions.
  final List<List<NewSet>> saved = [];

  String _key(String userId, String exerciseId, DateTime day) =>
      '$userId|$exerciseId|${dayKey(day)}';

  @override
  Stream<List<WorkoutSet>> watchDay(String userId, DateTime day) async* {
    List<WorkoutSet> current() => [
      for (final entry in _sessions.entries)
        if (entry.key.startsWith('$userId|') &&
            entry.key.endsWith('|${dayKey(day)}'))
          ...entry.value,
    ];
    yield current();
    await for (final _ in _changes.stream) {
      yield current();
    }
  }

  @override
  Stream<List<WorkoutSet>> watchRange(
    String userId,
    DateTime from,
    DateTime to,
  ) async* {
    final last = DateTime(to.year, to.month, to.day + 1);
    List<WorkoutSet> current() => [
      for (final entry in _sessions.entries)
        if (entry.key.startsWith('$userId|'))
          for (final set in entry.value)
            if (!set.day.isBefore(from) && set.day.isBefore(last)) set,
    ];
    yield current();
    await for (final _ in _changes.stream) {
      yield current();
    }
  }

  @override
  Stream<Set<DateTime>> watchTrainingDays(String userId) async* {
    Set<DateTime> current() => {
      for (final entry in _sessions.entries)
        if (entry.key.startsWith('$userId|'))
          for (final set in entry.value)
            DateTime(set.day.year, set.day.month, set.day.day),
    };
    yield current();
    await for (final _ in _changes.stream) {
      yield current();
    }
  }

  @override
  Stream<List<WorkoutSet>> watchExercisesUpTo(
    String userId,
    Set<String> exerciseIds,
    DateTime day,
  ) async* {
    final last = DateTime(day.year, day.month, day.day + 1);
    List<WorkoutSet> current() => [
      for (final entry in _sessions.entries)
        if (entry.key.startsWith('$userId|'))
          for (final set in entry.value)
            if (exerciseIds.contains(set.exerciseId) && set.day.isBefore(last))
              set,
    ];
    yield current();
    await for (final _ in _changes.stream) {
      yield current();
    }
  }

  @override
  Future<List<WorkoutSet>> exerciseDay(
    String userId,
    String exerciseId,
    DateTime day,
  ) async => _sessions[_key(userId, exerciseId, day)] ?? const [];

  @override
  Future<ExerciseSession?> lastSessionBefore(
    String userId,
    String exerciseId,
    DateTime day,
  ) async {
    final earlier =
        _sessions.entries
            .where(
              (e) =>
                  e.key.startsWith('$userId|$exerciseId|') &&
                  e.value.first.day.isBefore(day),
            )
            .toList()
          ..sort((a, b) => b.value.first.day.compareTo(a.value.first.day));
    if (earlier.isEmpty) return null;
    final sets = earlier.first.value;
    return ExerciseSession(
      exerciseId: exerciseId,
      day: sets.first.day,
      sets: sets,
    );
  }

  @override
  Future<void> saveSession(
    String userId,
    String exerciseId,
    DateTime day,
    List<NewSet> sets,
  ) async {
    saved.add(sets);
    final key = _key(userId, exerciseId, day);
    if (sets.isEmpty) {
      _sessions.remove(key);
    } else {
      _sessions[key] = [
        for (final (i, s) in sets.indexed)
          WorkoutSet(
            id: '${_ids++}',
            exerciseId: exerciseId,
            day: day,
            setIndex: i + 1,
            weightKg: s.weightKg,
            reps: s.reps,
          ),
      ];
    }
    _changes.add(null);
  }
}
