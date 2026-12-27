import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/firestore_routine_remote.dart';
import 'package:primallift/data/sync/routine_remote.dart';

void main() {
  test('a routine survives the round trip to Firestore fields', () {
    final routine = RemoteRoutine(
      id: 'r1',
      userId: 'u1',
      name: 'Legs',
      exercises: const [
        {'exerciseId': 'squat', 'sets': 3, 'min': 8, 'max': 12, 'unit': 'reps'},
      ],
      createdAt: DateTime.utc(2026, 12, 27, 10, 0, 0, 123, 456),
      updatedAt: DateTime.utc(2026, 12, 27, 11),
      deletedAt: DateTime.utc(2026, 12, 27, 12),
    );

    final map = routineToMap(routine);
    final back = routineFromMap(map);

    expect(map.keys, {
      'id',
      'userId',
      'name',
      'exercises',
      'createdAt',
      'updatedAt',
      'deletedAt',
    }, reason: 'must match firestore.rules (plus serverUpdatedAt)');
    expect(back.id, 'r1');
    expect(back.userId, 'u1');
    expect(back.name, 'Legs');
    expect(back.exercises, routine.exercises);
    expect(back.createdAt, routine.createdAt);
    expect(back.updatedAt, routine.updatedAt);
    expect(back.deletedAt, routine.deletedAt);
    expect(back.updatedAt.isUtc, isTrue);
  });

  test('a live routine has a null deletedAt field', () {
    final map = routineToMap(
      RemoteRoutine(
        id: 'r1',
        userId: 'u1',
        name: 'Legs',
        exercises: const [],
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
    );
    expect(map.containsKey('deletedAt'), isTrue);
    expect(map['deletedAt'], isNull);
    expect(routineFromMap(map).deletedAt, isNull);
  });
}
