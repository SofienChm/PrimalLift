import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/routine_remote.dart';
import 'package:primallift/data/sync/routine_sync.dart';
import 'package:primallift/features/routines/data/drift_routine_repository.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

import 'fake_routine_remote.dart';

RemoteRoutine _remote(
  String id, {
  required DateTime updatedAt,
  String userId = 'u1',
  String name = 'Cloud',
  DateTime? deletedAt,
}) => RemoteRoutine(
  id: id,
  userId: userId,
  name: name,
  exercises: const [
    {'exerciseId': 'squat', 'sets': 3, 'min': 5, 'max': 5, 'unit': 'reps'},
  ],
  createdAt: DateTime.utc(2026, 12, 27, 9),
  updatedAt: updatedAt,
  deletedAt: deletedAt,
);

void main() {
  late AppDatabase db;
  late DriftRoutineRepository repo;
  late FakeRoutineRemote remote;
  late RoutineSync sync;
  late DateTime now;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 12, 27, 10);
    repo = DriftRoutineRepository(db, clock: () => now);
    remote = FakeRoutineRemote();
    sync = RoutineSync(db: db, remote: remote, batchSize: 2);
  });
  tearDown(() => db.close());

  final draft = const RoutineDraft(name: 'Legs').addAll(['squat']);

  test(
    'uploads the pending routines of the user, then clears the flag',
    () async {
      await repo.save('u1', draft);
      await repo.save('u1', draft.rename('Arms'));
      await repo.save('u1', draft.rename('Back'));
      await repo.save('guest', draft);

      expect(await sync.watchPendingCount('u1').first, 3);
      await sync.sync('u1');

      expect(remote.routines, hasLength(3));
      expect(remote.pushCalls, 2, reason: 'batches of 2');
      expect(await sync.watchPendingCount('u1').first, 0);
      expect(await sync.watchPendingCount('guest').first, 1);
      final legs = remote.routines.firstWhere((r) => r.name == 'Legs');
      expect(legs.exercises, [
        {'exerciseId': 'squat', 'sets': 3, 'min': 8, 'max': 12, 'unit': 'reps'},
      ]);
    },
  );

  test('a routine edited during the upload stays pending', () async {
    final id = await repo.save('u1', draft);
    remote.duringPush = () async {
      now = now.add(const Duration(seconds: 1));
      await repo.save('u1', RoutineDraft(id: id, name: 'Edited').addAll(['x']));
    };

    await sync.push('u1');

    expect(await sync.watchPendingCount('u1').first, 1);
  });

  test('downloads newer cloud versions, keeps newer local ones', () async {
    final id = await repo.save('u1', draft);
    remote
      ..serverWrite(
        _remote(id, updatedAt: now.subtract(const Duration(hours: 1))),
      )
      ..serverWrite(_remote('other', updatedAt: now));

    await sync.pull('u1');

    final routines = {for (final r in await repo.watchAll('u1').first) r.id: r};
    expect(routines[id]!.name, 'Legs', reason: 'local edit is newer');
    expect(routines['other']!.name, 'Cloud');
    expect(routines['other']!.exercises.single.min, 5);

    remote.serverWrite(
      _remote(id, updatedAt: now.add(const Duration(hours: 1)), name: 'New'),
    );
    await sync.pull('u1');
    expect((await repo.watch('u1', id).first)!.name, 'New');
  });

  test('a deletion from another device hides the routine', () async {
    final id = await repo.save('u1', draft);
    await sync.sync('u1');
    final later = now.add(const Duration(hours: 1));
    remote.serverWrite(_remote(id, updatedAt: later, deletedAt: later));

    await sync.sync('u1');

    expect(await repo.watchAll('u1').first, isEmpty);
    expect(await sync.watchPendingCount('u1').first, 0);
  });

  test('ignores rows of another user and resumes from the cursor', () async {
    remote
      ..serverWrite(_remote('a', updatedAt: now, userId: 'u2'))
      ..serverWrite(_remote('b', updatedAt: now))
      ..serverWrite(_remote('c', updatedAt: now));

    await sync.pull('u1');
    expect([for (final r in await repo.watchAll('u1').first) r.id], ['b', 'c']);

    final cursor = await db.select(db.syncCursors).getSingle();
    expect(cursor.collection, 'routines');
    expect(cursor.cursor, '3');
  });
}
