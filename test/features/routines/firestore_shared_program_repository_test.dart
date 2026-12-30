import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/data/firestore_shared_program_repository.dart';
import 'package:primallift/features/routines/domain/shared_program.dart';

void main() {
  const program = SharedProgram(
    code: 'K7Q2XM',
    name: 'Split',
    sharerName: 'Coach Sam',
    routines: [
      SharedRoutine(
        name: 'Day A',
        exercises: [
          ProgramExercise('bench', sets: 3, min: 8, max: 12),
          ProgramExercise(
            'plank',
            sets: 2,
            min: 30,
            max: 30,
            unit: TargetUnit.seconds,
          ),
        ],
      ),
    ],
  );

  test('a shared program survives the round trip to Firestore fields', () {
    final map = sharedProgramToMap(program, 'u1');

    expect(map.keys.toSet()..add('createdAt'), {
      'code',
      'ownerId',
      'formatVersion',
      'name',
      'sharerName',
      'routines',
      'createdAt',
    }, reason: 'must match firestore.rules');
    expect(map['ownerId'], 'u1');
    expect(map['code'], 'K7Q2XM');

    final back = sharedProgramFromMap('K7Q2XM', map);
    expect(back.name, 'Split');
    expect(back.sharerName, 'Coach Sam');
    expect(back.fingerprint, program.fingerprint);
    final plank = back.routines.single.exercises.last;
    expect((plank.unit, plank.max), (TargetUnit.seconds, 30));
  });

  test('reading is lenient with documents from another version', () {
    final back = sharedProgramFromMap('K7Q2XM', {
      'name': 'Split',
      'sharerName': '',
      'routines': [
        'not a map',
        {'exercises': <Object>[]},
        {
          'name': 'Day A',
          'exercises': [
            {'exerciseId': 'bench', 'sets': 3, 'min': 8, 'max': 12},
            {'bad': true},
          ],
        },
      ],
    });
    expect(back.sharerName, isNull);
    expect(back.routines.single.name, 'Day A');
    expect(back.routines.single.exercises.single.exerciseId, 'bench');

    final empty = sharedProgramFromMap('K7Q2XM', {});
    expect(empty.name, '');
    expect(empty.routines, isEmpty);
    expect(empty.isValid, isFalse);
  });
}
