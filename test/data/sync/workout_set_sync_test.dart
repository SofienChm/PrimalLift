import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/workout_set_remote.dart';
import 'package:primallift/data/sync/workout_set_sync.dart';
import 'package:primallift/features/workouts/data/drift_workout_repository.dart';

import 'fake_workout_set_remote.dart';

final _wednesday = DateTime(2026, 12, 9);

RemoteWorkoutSet _remoteSet(
  String id, {
  required DateTime updatedAt,
  String userId = 'u1',
  double weightKg = 60,
  DateTime? deletedAt,
}) => RemoteWorkoutSet(
  id: id,
  userId: userId,
  exerciseId: 'bench-press',
  day: '2026-12-09',
  setIndex: 1,
  weightKg: weightKg,
  reps: 8,
  createdAt: DateTime.utc(2026, 12, 9, 10),
  updatedAt: updatedAt,
  deletedAt: deletedAt,
);

void main() {
  late AppDatabase db;
  late DriftWorkoutRepository repo;
  late FakeWorkoutSetRemote remote;
  late WorkoutSetSync sync;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftWorkoutRepository(db, clock: () => DateTime.utc(2026, 12, 9));
    remote = FakeWorkoutSetRemote();
    sync = WorkoutSetSync(db: db, remote: remote, batchSize: 2);
  });
  tearDown(() => db.close());

  Future<List<WorkoutSet>> pendingRows() => (db.select(
    db.workoutSets,
  )..where((s) => s.pendingSync.equals(true))).get();

  group('push', () {
    test(
      'uploads only the pending sets of the user, then clears the flag',
      () async {
        await repo.saveSession('u1', 'bench-press', _wednesday, [
          (weightKg: 60, reps: 8),
          (weightKg: 60, reps: 8),
          (weightKg: 62.5, reps: 6),
        ]);
        await repo.saveSession('guest', 'squat', _wednesday, [
          (weightKg: 80, reps: 5),
        ]);

        await sync.push('u1');

        expect(remote.sets, hasLength(3));
        expect(remote.sets.every((s) => s.userId == 'u1'), isTrue);
        expect(remote.pushCalls, 2, reason: 'batches of 2');
        // The other user's set is still waiting for its own account.
        expect((await pendingRows()).single.userId, 'guest');

        await sync.push('u1');
        expect(remote.pushCalls, 2, reason: 'nothing left to upload');
      },
    );

    test('uploads soft deletions', () async {
      await repo.saveSession('u1', 'bench-press', _wednesday, [
        (weightKg: 60, reps: 8),
      ]);
      await sync.push('u1');
      await repo.saveSession('u1', 'bench-press', _wednesday, const []);

      await sync.push('u1');

      expect(remote.sets.single.deletedAt, isNotNull);
    });

    test('a failed upload leaves the sets pending', () async {
      await repo.saveSession('u1', 'bench-press', _wednesday, [
        (weightKg: 60, reps: 8),
      ]);
      remote.failNextPush = Exception('offline');

      await expectLater(sync.push('u1'), throwsException);

      expect(await pendingRows(), hasLength(1));
      await sync.push('u1');
      expect(await pendingRows(), isEmpty);
    });

    test('a set changed during the upload stays pending', () async {
      await repo.saveSession('u1', 'bench-press', _wednesday, [
        (weightKg: 60, reps: 8),
      ]);
      final row = (await db.select(db.workoutSets).get()).single;
      remote.duringPush = () async {
        remote.duringPush = null;
        await (db.update(
          db.workoutSets,
        )..where((s) => s.id.equals(row.id))).write(
          WorkoutSetsCompanion(
            weightKg: const Value(65),
            updatedAt: Value(DateTime.utc(2026, 12, 9, 12)),
            pendingSync: const Value(true),
          ),
        );
      };

      await sync.push('u1');

      expect(await pendingRows(), hasLength(1));
      await sync.push('u1');
      expect(remote.sets.single.weightKg, 65);
    });
  });

  group('pull', () {
    test('stores cloud sets as synced and shows them', () async {
      remote.serverWrite(
        _remoteSet('a', updatedAt: DateTime.utc(2026, 12, 9, 10)),
      );

      await sync.pull('u1');

      final sets = await repo.exerciseDay('u1', 'bench-press', _wednesday);
      expect(sets.single.id, 'a');
      expect(await pendingRows(), isEmpty);
    });

    test('pages through changes and resumes from the cursor', () async {
      for (final id in ['a', 'b', 'c', 'd', 'e']) {
        remote.serverWrite(
          _remoteSet(id, updatedAt: DateTime.utc(2026, 12, 9, 10)),
        );
      }

      await sync.pull('u1');
      expect(await db.select(db.workoutSets).get(), hasLength(5));
      expect(remote.pulledSets, 5);

      remote.serverWrite(
        _remoteSet('f', updatedAt: DateTime.utc(2026, 12, 9, 11)),
      );
      await sync.pull('u1');

      expect(remote.pulledSets, 6, reason: 'only the new change is read');
      expect(await db.select(db.workoutSets).get(), hasLength(6));
    });

    test('last write wins on updatedAt', () async {
      await repo.saveSession('u1', 'bench-press', _wednesday, [
        (weightKg: 60, reps: 8),
        (weightKg: 60, reps: 8),
      ]);
      final rows = await (db.select(
        db.workoutSets,
      )..orderBy([(s) => OrderingTerm(expression: s.setIndex)])).get();
      // Local rows were written at 2026-12-09 00:00 UTC.
      remote
        ..serverWrite(
          _remoteSet(
            rows[0].id,
            weightKg: 100,
            updatedAt: DateTime.utc(2026, 12, 9, 1),
          ),
        )
        ..serverWrite(
          _remoteSet(
            rows[1].id,
            weightKg: 10,
            updatedAt: DateTime.utc(2026, 12, 8),
          ),
        );

      await sync.pull('u1');

      final byId = {
        for (final row in await db.select(db.workoutSets).get()) row.id: row,
      };
      expect(byId[rows[0].id]!.weightKg, 100, reason: 'cloud is newer');
      expect(byId[rows[0].id]!.pendingSync, isFalse);
      expect(byId[rows[1].id]!.weightKg, 60, reason: 'device is newer');
      expect(byId[rows[1].id]!.pendingSync, isTrue);
    });

    test('a deletion from another device hides the set', () async {
      remote.serverWrite(
        _remoteSet('a', updatedAt: DateTime.utc(2026, 12, 9, 10)),
      );
      await sync.pull('u1');
      remote.serverWrite(
        _remoteSet(
          'a',
          updatedAt: DateTime.utc(2026, 12, 9, 11),
          deletedAt: DateTime.utc(2026, 12, 9, 11),
        ),
      );

      await sync.pull('u1');

      expect(await repo.exerciseDay('u1', 'bench-press', _wednesday), isEmpty);
    });

    test('ignores sets of another user', () async {
      final foreign = FakeWorkoutSetRemote();
      final sync = WorkoutSetSync(db: db, remote: _LeakyRemote(foreign));
      foreign.serverWrite(
        _remoteSet('x', userId: 'u2', updatedAt: DateTime.utc(2026, 12, 9)),
      );

      await sync.pull('u1');

      expect(await db.select(db.workoutSets).get(), isEmpty);
    });
  });

  test('two devices of one account end up with the same sets', () async {
    // Two separate in-memory databases on purpose: one per device.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
    addTearDown(
      () => driftRuntimeOptions.dontWarnAboutMultipleDatabases = false,
    );
    final otherDb = AppDatabase(NativeDatabase.memory());
    addTearDown(otherDb.close);
    final otherSync = WorkoutSetSync(db: otherDb, remote: remote);
    final otherRepo = DriftWorkoutRepository(
      otherDb,
      clock: () => DateTime.utc(2026, 12, 9, 18),
    );

    await repo.saveSession('u1', 'bench-press', _wednesday, [
      (weightKg: 60, reps: 8),
    ]);
    await sync.sync('u1');
    await otherSync.sync('u1');
    expect(
      (await otherRepo.exerciseDay(
        'u1',
        'bench-press',
        _wednesday,
      )).single.weightKg,
      60,
    );

    // Edited later on the other device: the first one gets the new version.
    await otherRepo.saveSession('u1', 'bench-press', _wednesday, [
      (weightKg: 70, reps: 5),
    ]);
    await otherSync.sync('u1');
    await sync.sync('u1');

    final sets = await repo.exerciseDay('u1', 'bench-press', _wednesday);
    expect(sets.map((s) => (s.weightKg, s.reps)), [(70.0, 5)]);
  });

  test('watchPendingCount follows local changes and uploads', () async {
    final counts = <int>[];
    final sub = sync.watchPendingCount('u1').listen(counts.add);
    addTearDown(sub.cancel);
    await pumpEventQueue();

    await repo.saveSession('u1', 'bench-press', _wednesday, [
      (weightKg: 60, reps: 8),
    ]);
    await pumpEventQueue();
    await sync.push('u1');
    await pumpEventQueue();

    expect(counts, [0, 1, 0]);
  });
}

/// A remote that wrongly returns every user's sets, to check the guard.
class _LeakyRemote implements WorkoutSetRemote {
  _LeakyRemote(this._inner);

  final FakeWorkoutSetRemote _inner;

  @override
  Future<void> push(String uid, List<RemoteWorkoutSet> sets) =>
      _inner.push(uid, sets);

  @override
  Future<PullPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  }) async {
    // Everything on the first page, nothing after.
    if (cursor != null || _inner.sets.isEmpty) return const PullPage([], null);
    return PullPage(_inner.sets, 'end');
  }
}
