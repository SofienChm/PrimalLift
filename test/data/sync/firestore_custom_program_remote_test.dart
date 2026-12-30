import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/custom_program_remote.dart';
import 'package:primallift/data/sync/firestore_custom_program_remote.dart';

void main() {
  test('a program survives the round trip to Firestore fields', () {
    final program = RemoteCustomProgram(
      id: 'p1',
      userId: 'u1',
      name: 'Split',
      routineIds: const ['r1', 'r2'],
      createdAt: DateTime.utc(2026, 12, 30, 10),
      updatedAt: DateTime.utc(2026, 12, 30, 11),
      deletedAt: DateTime.utc(2026, 12, 30, 12),
    );

    final map = customProgramToMap(program);
    final back = customProgramFromMap(map);

    expect(map.keys, {
      'id',
      'userId',
      'name',
      'routineIds',
      'createdAt',
      'updatedAt',
      'deletedAt',
    }, reason: 'must match firestore.rules (plus serverUpdatedAt)');
    expect(back.id, 'p1');
    expect(back.userId, 'u1');
    expect(back.name, 'Split');
    expect(back.routineIds, ['r1', 'r2']);
    expect(back.createdAt, program.createdAt);
    expect(back.updatedAt, program.updatedAt);
    expect(back.deletedAt, program.deletedAt);
    expect(back.updatedAt.isUtc, isTrue);
  });

  test('a live program has a null deletedAt; bad ids are skipped', () {
    final map = customProgramToMap(
      RemoteCustomProgram(
        id: 'p1',
        userId: 'u1',
        name: 'Split',
        routineIds: const [],
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    );
    expect(map.containsKey('deletedAt'), isTrue);
    expect(map['deletedAt'], isNull);

    final back = customProgramFromMap({
      ...map,
      'routineIds': ['r1', 3, null],
      'createdAt': Timestamp.fromDate(DateTime.utc(2026)),
    });
    expect(back.routineIds, ['r1']);
  });
}
