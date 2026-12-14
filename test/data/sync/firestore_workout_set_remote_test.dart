import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/sync/firestore_workout_set_remote.dart';
import 'package:primallift/data/sync/workout_set_remote.dart';

void main() {
  final set = RemoteWorkoutSet(
    id: '0b6c3f0e-1d2a-4c55-9a7e-2f1e3d4c5b6a',
    userId: 'u1',
    exerciseId: 'bench-press',
    day: '2026-12-09',
    setIndex: 2,
    weightKg: 62.5,
    reps: 6,
    createdAt: DateTime.utc(2026, 12, 9, 10, 0, 0, 123, 456),
    updatedAt: DateTime.utc(2026, 12, 9, 11),
    deletedAt: DateTime.utc(2026, 12, 9, 12),
  );

  test('a set survives the round trip to Firestore fields', () {
    final back = workoutSetFromMap(workoutSetToMap(set));

    expect(back.id, set.id);
    expect(back.userId, 'u1');
    expect(back.exerciseId, 'bench-press');
    expect(back.day, '2026-12-09');
    expect(back.setIndex, 2);
    expect(back.weightKg, 62.5);
    expect(back.reps, 6);
    expect(back.createdAt, set.createdAt, reason: 'microseconds are kept');
    expect(back.updatedAt, set.updatedAt);
    expect(back.deletedAt, set.deletedAt);
    expect(back.updatedAt.isUtc, isTrue);
  });

  test('a live set has a null deletedAt field', () {
    final live = RemoteWorkoutSet(
      id: 'a',
      userId: 'u1',
      exerciseId: 'push-up',
      day: '2026-12-09',
      setIndex: 1,
      weightKg: 0,
      reps: 12,
      createdAt: DateTime.utc(2026, 12, 9),
      updatedAt: DateTime.utc(2026, 12, 9),
    );
    final map = workoutSetToMap(live);

    expect(map.containsKey('deletedAt'), isTrue, reason: 'rules require it');
    expect(map['deletedAt'], isNull);
    expect(workoutSetFromMap(map).deletedAt, isNull);
  });

  test('whole weights read back as ints are converted to doubles', () {
    final map = {...workoutSetToMap(set), 'weightKg': 60};

    expect(workoutSetFromMap(map).weightKg, 60.0);
  });

  test('cursor round trip', () {
    final cursor = encodeCursor(Timestamp(1765276800, 123000), set.id);
    final back = decodeCursor(cursor)!;

    expect(back.time, Timestamp(1765276800, 123000));
    expect(back.id, set.id);
  });

  test('a null or malformed cursor reads from the start', () {
    expect(decodeCursor(null), isNull);
    expect(decodeCursor('garbage'), isNull);
    expect(decodeCursor('1.x.id'), isNull);
    expect(decodeCursor('1.2.'), isNull);
  });
}
