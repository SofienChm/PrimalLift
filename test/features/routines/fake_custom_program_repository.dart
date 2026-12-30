import 'dart:async';

import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';

/// In-memory [CustomProgramRepository] for widget tests (one user).
class FakeCustomProgramRepository implements CustomProgramRepository {
  FakeCustomProgramRepository([List<CustomProgram> initial = const []])
    : _programs = [...initial];

  final List<CustomProgram> _programs;
  final _changes = StreamController<void>.broadcast();
  int _nextId = 1;

  List<CustomProgram> get programs => List.unmodifiable(_programs);

  static CustomProgram program(
    String id,
    String name,
    List<String> routineIds,
  ) => CustomProgram(
    id: id,
    name: name,
    routineIds: routineIds,
    createdAt: DateTime.utc(2026, 12, 30),
    updatedAt: DateTime.utc(2026, 12, 30),
  );

  Stream<T> _live<T>(T Function() read) async* {
    yield read();
    yield* _changes.stream.map((_) => read());
  }

  @override
  Stream<List<CustomProgram>> watchAll(String userId) =>
      _live(() => List.of(_programs));

  @override
  Stream<CustomProgram?> watch(String userId, String id) =>
      _live(() => _programs.where((p) => p.id == id).firstOrNull);

  @override
  Future<String> save(String userId, CustomProgramDraft draft) async {
    final id = draft.id ?? 'newp${_nextId++}';
    final program = CustomProgram(
      id: id,
      name: draft.cleanName,
      routineIds: List.of(draft.routineIds),
      createdAt: DateTime.utc(2026, 12, 30),
      updatedAt: DateTime.utc(2026, 12, 30),
    );
    final index = _programs.indexWhere((p) => p.id == id);
    if (index < 0) {
      _programs.add(program);
    } else {
      _programs[index] = program;
    }
    _changes.add(null);
    return id;
  }

  @override
  Future<void> delete(String userId, String id) async {
    _programs.removeWhere((p) => p.id == id);
    _changes.add(null);
  }
}
