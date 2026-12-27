import 'dart:async';

import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

/// In-memory [RoutineRepository] for widget tests (one user).
class FakeRoutineRepository implements RoutineRepository {
  FakeRoutineRepository([List<Routine> initial = const []])
    : _routines = [...initial];

  final List<Routine> _routines;
  final _changes = StreamController<void>.broadcast();
  int _nextId = 1;

  List<Routine> get routines => List.unmodifiable(_routines);

  static Routine routine(
    String id,
    String name,
    List<String> exerciseIds,
  ) => Routine(
    id: id,
    name: name,
    exercises: [
      for (final e in exerciseIds) RoutineDraft.defaultTarget(e),
    ],
    createdAt: DateTime.utc(2026, 12, 27),
    updatedAt: DateTime.utc(2026, 12, 27),
  );

  Stream<T> _live<T>(T Function() read) async* {
    yield read();
    yield* _changes.stream.map((_) => read());
  }

  @override
  Stream<List<Routine>> watchAll(String userId) =>
      _live(() => List.of(_routines));

  @override
  Stream<Routine?> watch(String userId, String id) =>
      _live(() => _routines.where((r) => r.id == id).firstOrNull);

  @override
  Future<String> save(String userId, RoutineDraft draft) async {
    final id = draft.id ?? 'new${_nextId++}';
    final routine = Routine(
      id: id,
      name: draft.cleanName,
      exercises: List<ProgramExercise>.of(draft.exercises),
      createdAt: DateTime.utc(2026, 12, 27),
      updatedAt: DateTime.utc(2026, 12, 27),
    );
    final index = _routines.indexWhere((r) => r.id == id);
    if (index < 0) {
      _routines.add(routine);
    } else {
      _routines[index] = routine;
    }
    _changes.add(null);
    return id;
  }

  @override
  Future<void> delete(String userId, String id) async {
    _routines.removeWhere((r) => r.id == id);
    _changes.add(null);
  }
}
