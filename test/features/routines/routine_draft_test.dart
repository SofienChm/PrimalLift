import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

List<String> _ids(RoutineDraft d) => [
  for (final e in d.exercises) e.exerciseId,
];

void main() {
  group('RoutineDraft', () {
    test('needs a name and an exercise to be saved', () {
      const empty = RoutineDraft();
      expect(empty.canSave, isFalse);
      expect(empty.rename('  ').addAll(['squat']).canSave, isFalse);
      expect(empty.rename(' Legs ').canSave, isFalse);
      final ready = empty.rename(' Legs ').addAll(['squat']);
      expect(ready.canSave, isTrue);
      expect(ready.cleanName, 'Legs');
    });

    test('cuts names at the maximum length', () {
      final draft = const RoutineDraft().rename('x' * 60);
      expect(draft.name.length, RoutineDraft.maxNameLength);
    });

    test('adds exercises once, with the default target, up to the max', () {
      final draft = const RoutineDraft().addAll(['a', 'b', 'a']);
      expect(_ids(draft), ['a', 'b']);
      final first = draft.exercises.first;
      expect((first.sets, first.min, first.max), (3, 8, 12));
      expect(first.unit, TargetUnit.reps);

      final full = draft.addAll([for (var i = 0; i < 30; i++) 'x$i']);
      expect(full.exercises, hasLength(RoutineDraft.maxExercises));
      expect(full.isFull, isTrue);
      expect(full.addAll(['late']).exercises, hasLength(20));
    });

    test('reorders with ReorderableListView indexes', () {
      final draft = const RoutineDraft().addAll(['a', 'b', 'c']);
      // Dragging "a" below "c": newIndex counts "a" still in the list.
      expect(_ids(draft.reorder(0, 3)), ['b', 'c', 'a']);
      expect(_ids(draft.reorder(2, 0)), ['c', 'a', 'b']);
      expect(_ids(draft.reorder(1, 1)), ['a', 'b', 'c']);
    });

    test('removes and replaces without touching the original', () {
      final draft = const RoutineDraft().addAll(['a', 'b']);
      expect(_ids(draft.removeAt(0)), ['b']);
      final edited = draft.replaceAt(
        1,
        const ProgramExercise('b', sets: 5, min: 5, max: 5),
      );
      expect(edited.exercises[1].sets, 5);
      expect(draft.exercises[1].sets, 3);
      expect(_ids(draft), ['a', 'b']);
    });

    test('keeps the id of an edited routine', () {
      const draft = RoutineDraft(id: 'r1', name: 'A');
      expect(draft.isNew, isFalse);
      expect(draft.rename('B').addAll(['x']).id, 'r1');
    });
  });

  group('TargetEdits', () {
    const base = ProgramExercise('a', sets: 3, min: 8, max: 12);

    test('sets stay between 1 and 10', () {
      expect(base.withSets(0).sets, 1);
      expect(base.withSets(11).sets, 10);
      expect(base.withSets(4).sets, 4);
    });

    test('the rep range never inverts', () {
      final upMin = base.withMinReps(14);
      expect((upMin.min, upMin.max), (14, 14));
      final downMax = base.withMaxReps(6);
      expect((downMax.min, downMax.max), (6, 6));
      expect(base.withMinReps(0).min, 1);
      expect(base.withMaxReps(99).max, 50);
    });

    test('switching unit resets to that unit default', () {
      final hold = base.withUnit(TargetUnit.seconds);
      expect(
        (hold.unit, hold.min, hold.max, hold.sets),
        (TargetUnit.seconds, 30, 30, 3),
      );
      final back = hold.withUnit(TargetUnit.reps);
      expect((back.min, back.max), (8, 12));
      expect(identical(base.withUnit(TargetUnit.reps), base), isTrue);
    });

    test('holds round to 5 s and stay between 5 s and 10 min', () {
      final hold = base.withUnit(TargetUnit.seconds);
      expect(hold.withSeconds(33).max, 35);
      expect(hold.withSeconds(1).max, 5);
      expect(hold.withSeconds(900).max, 600);
      expect(hold.withSeconds(45).min, 45);
    });
  });
}
