import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';

import 'fake_routine_repository.dart';

void main() {
  final routines = [
    FakeRoutineRepository.routine('a', 'Day A', ['bench', 'pushup']),
    FakeRoutineRepository.routine('b', 'Day B', ['row']),
  ];
  CustomProgram program(List<String> ids) => CustomProgram(
    id: 'p1',
    name: 'Split',
    routineIds: ids,
    createdAt: DateTime.utc(2026, 12, 30),
    updatedAt: DateTime.utc(2026, 12, 30),
  );
  SharedProgram snapshot({List<String> ids = const ['b', 'a'], String? by}) =>
      SharedProgram.snapshot(
        code: 'K7Q2XM',
        program: program(ids),
        routines: routines,
        sharerName: by,
      );

  group('snapshot', () {
    test('copies the live routines in the program order', () {
      final shared = snapshot(ids: ['b', 'gone', 'a']);
      expect(shared.code, 'K7Q2XM');
      expect(shared.name, 'Split');
      expect([for (final r in shared.routines) r.name], ['Day B', 'Day A']);
      expect(
        [for (final e in shared.routines.last.exercises) e.exerciseId],
        ['bench', 'pushup'],
      );
      expect(shared.isValid, isTrue);
    });

    test('the sharer name is trimmed, cut, or left out when blank', () {
      expect(snapshot(by: '  Coach Sam ').sharerName, 'Coach Sam');
      expect(snapshot(by: '   ').sharerName, isNull);
      expect(snapshot().sharerName, isNull);
      expect(
        snapshot(by: 'x' * 60).sharerName,
        hasLength(SharedProgram.maxSharerNameLength),
      );
    });

    test('a program without live routines cannot be shared', () {
      expect(snapshot(ids: ['gone']).isValid, isFalse);
    });
  });

  test('isValid refuses routines without exercises or too many', () {
    const empty = SharedRoutine(name: 'Empty', exercises: []);
    expect(
      const SharedProgram(code: 'K', name: 'X', routines: [empty]).isValid,
      isFalse,
    );
    final day = SharedRoutine(
      name: 'Day',
      exercises: [RoutineDraft.defaultTarget('bench')],
    );
    expect(
      SharedProgram(code: 'K', name: 'X', routines: [day]).isValid,
      isTrue,
    );
    expect(
      SharedProgram(code: 'K', name: ' ', routines: [day]).isValid,
      isFalse,
    );
    expect(
      SharedProgram(
        code: 'K',
        name: 'X',
        routines: List.filled(11, day),
      ).isValid,
      isFalse,
    );
  });

  test('the fingerprint follows content, not the code or the sharer', () {
    final base = snapshot();
    final otherCode = SharedProgram(
      code: 'ZZZZZZ',
      name: base.name,
      routines: base.routines,
      sharerName: 'Someone',
    );
    expect(otherCode.fingerprint, base.fingerprint);
    expect(snapshot(ids: ['a', 'b']).fingerprint, isNot(base.fingerprint));

    final retargeted = SharedProgram(
      code: base.code,
      name: base.name,
      routines: [
        base.routines.first,
        SharedRoutine(
          name: 'Day A',
          exercises: [
            const ProgramExercise('bench', sets: 5, min: 5, max: 5),
            base.routines.last.exercises.last,
          ],
        ),
      ],
    );
    expect(retargeted.fingerprint, isNot(base.fingerprint));
  });

  test('import drafts keep the routines within the editor limits', () {
    final shared = SharedProgram(
      code: 'K7Q2XM',
      name: 'Imported',
      routines: [
        SharedRoutine(
          name: 'Long ${'x' * 50}',
          exercises: [
            for (var i = 0; i < 25; i++) RoutineDraft.defaultTarget('e$i'),
            RoutineDraft.defaultTarget('e0'),
          ],
        ),
      ],
    );

    final draft = shared.routineDrafts().single;
    expect(draft.isNew, isTrue);
    expect(draft.name, hasLength(RoutineDraft.maxNameLength));
    expect(draft.exercises, hasLength(RoutineDraft.maxExercises));
    expect(draft.exerciseIds, hasLength(RoutineDraft.maxExercises));

    final programDraft = shared.programDraft(['r1', 'r2']);
    expect(programDraft.isNew, isTrue);
    expect(programDraft.name, 'Imported');
    expect(programDraft.routineIds, ['r1', 'r2']);
  });
}
