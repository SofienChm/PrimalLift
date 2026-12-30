import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';

import 'fake_routine_repository.dart';

void main() {
  CustomProgram program(List<String> ids) => CustomProgram(
    id: 'p1',
    name: 'Split',
    routineIds: ids,
    createdAt: DateTime.utc(2026, 12, 30),
    updatedAt: DateTime.utc(2026, 12, 30),
  );

  group('CustomProgramDraft', () {
    test('needs a name and at least one routine to save', () {
      const empty = CustomProgramDraft();
      expect(empty.isNew, isTrue);
      expect(empty.canSave, isFalse);
      expect(empty.rename('  ').addAll(['a']).canSave, isFalse);
      expect(empty.rename(' Split ').canSave, isFalse);
      final ready = empty.rename(' Split ').addAll(['a']);
      expect(ready.canSave, isTrue);
      expect(ready.cleanName, 'Split');
    });

    test('rename cuts the name at the limit', () {
      final draft = const CustomProgramDraft().rename('x' * 50);
      expect(draft.name.length, CustomProgramDraft.maxNameLength);
    });

    test('addAll skips repeats and stops at the limit', () {
      final draft = const CustomProgramDraft().addAll(['a', 'b', 'a']);
      expect(draft.routineIds, ['a', 'b']);

      final full = draft.addAll([for (var i = 0; i < 20; i++) 'r$i']);
      expect(full.routineIds, hasLength(CustomProgramDraft.maxRoutines));
      expect(full.isFull, isTrue);
      expect(full.routineIds.take(3), ['a', 'b', 'r0']);
    });

    test('removes and reorders with ReorderableListView indexes', () {
      final draft = const CustomProgramDraft().addAll(['a', 'b', 'c']);
      expect(draft.removeAt(1).routineIds, ['a', 'c']);
      expect(draft.reorder(0, 3).routineIds, ['b', 'c', 'a']);
      expect(draft.reorder(2, 0).routineIds, ['c', 'a', 'b']);
    });

    test('editing drops routines deleted since', () {
      final draft = CustomProgramDraft.of(program(['a', 'gone', 'b']), {
        'a',
        'b',
      });
      expect(draft.id, 'p1');
      expect(draft.name, 'Split');
      expect(draft.routineIds, ['a', 'b']);
    });
  });

  test('routinesFrom keeps the program order and skips missing ones', () {
    final routines = [
      FakeRoutineRepository.routine('a', 'Day A', const []),
      FakeRoutineRepository.routine('b', 'Day B', const []),
    ];
    final found = program(['b', 'gone', 'a']).routinesFrom(routines);
    expect([for (final r in found) r.name], ['Day B', 'Day A']);
  });
}
