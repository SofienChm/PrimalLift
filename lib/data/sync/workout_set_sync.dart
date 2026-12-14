import 'package:drift/drift.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/workout_set_remote.dart';

/// Two-way sync of one user's workout sets between the device (source of
/// truth) and the cloud. Conflicts: last write wins on `updatedAt`.
class WorkoutSetSync {
  WorkoutSetSync({
    required AppDatabase db,
    required WorkoutSetRemote remote,
    this.batchSize = 500,
  }) : _db = db,
       _remote = remote;

  final AppDatabase _db;
  final WorkoutSetRemote _remote;

  /// Sets per push and per pulled page.
  final int batchSize;

  static const _collection = 'workout_sets';

  /// Downloads the cloud's changes, then uploads local ones. Downloading
  /// first means a device back online never overwrites a newer cloud
  /// version: that version replaces the older local edit instead.
  Future<void> sync(String uid) async {
    await pull(uid);
    await push(uid);
  }

  /// Number of local changes not uploaded yet, live-updated.
  Stream<int> watchPendingCount(String uid) {
    final count = _db.workoutSets.id.count();
    final query = _db.selectOnly(_db.workoutSets)
      ..addColumns([count])
      ..where(
        _db.workoutSets.userId.equals(uid) &
            _db.workoutSets.pendingSync.equals(true),
      );
    return query.map((row) => row.read(count) ?? 0).watchSingle();
  }

  /// Uploads every pending set of [uid].
  Future<void> push(String uid) async {
    final pending = await (_db.select(
      _db.workoutSets,
    )..where((s) => s.userId.equals(uid) & s.pendingSync.equals(true))).get();

    for (var i = 0; i < pending.length; i += batchSize) {
      final end = i + batchSize < pending.length
          ? i + batchSize
          : pending.length;
      final chunk = pending.sublist(i, end);
      await _remote.push(uid, [for (final row in chunk) _toRemote(row)]);
      await _markPushed(chunk);
    }
  }

  /// Clears the pending flag, unless the row changed again during the upload
  /// (then it stays pending for the next push).
  Future<void> _markPushed(List<WorkoutSet> pushed) {
    return _db.transaction(() async {
      final current = await (_db.select(
        _db.workoutSets,
      )..where((s) => s.id.isIn(pushed.map((r) => r.id)))).get();
      final pushedAt = {for (final row in pushed) row.id: row.updatedAt};
      final unchanged = [
        for (final row in current)
          if (row.updatedAt.isAtSameMomentAs(pushedAt[row.id]!)) row.id,
      ];
      await (_db.update(_db.workoutSets)..where((s) => s.id.isIn(unchanged)))
          .write(const WorkoutSetsCompanion(pendingSync: Value(false)));
    });
  }

  /// Downloads the cloud changes of [uid] since the last pull.
  Future<void> pull(String uid) async {
    var cursor = await _readCursor(uid);
    while (true) {
      final page = await _remote.pull(uid, cursor: cursor, limit: batchSize);
      if (page.sets.isEmpty) return;
      cursor = page.cursor;
      await _apply(uid, page.sets, cursor!);
      if (page.sets.length < batchSize) return;
    }
  }

  /// Stores the sets that are newer than the local copy, and the cursor, in
  /// one transaction so an interrupted pull resumes at the right place.
  Future<void> _apply(
    String uid,
    List<RemoteWorkoutSet> sets,
    String cursor,
  ) {
    return _db.transaction(() async {
      final local = {
        for (final row in await (_db.select(
          _db.workoutSets,
        )..where((s) => s.id.isIn(sets.map((r) => r.id)))).get())
          row.id: row,
      };
      for (final remote in sets) {
        // The cloud path is per user; never let a foreign row in.
        if (remote.userId != uid) continue;
        final mine = local[remote.id];
        if (mine != null && !remote.updatedAt.isAfter(mine.updatedAt)) {
          continue;
        }
        await _db
            .into(_db.workoutSets)
            .insertOnConflictUpdate(_toCompanion(remote));
      }
      await _db
          .into(_db.syncCursors)
          .insertOnConflictUpdate(
            SyncCursorsCompanion.insert(
              userId: uid,
              collection: _collection,
              cursor: cursor,
            ),
          );
    });
  }

  Future<String?> _readCursor(String uid) async {
    final row =
        await (_db.select(_db.syncCursors)..where(
              (c) => c.userId.equals(uid) & c.collection.equals(_collection),
            ))
            .getSingleOrNull();
    return row?.cursor;
  }

  RemoteWorkoutSet _toRemote(WorkoutSet row) => RemoteWorkoutSet(
    id: row.id,
    userId: row.userId,
    exerciseId: row.exerciseId,
    day: row.day,
    setIndex: row.setIndex,
    weightKg: row.weightKg,
    reps: row.reps,
    createdAt: row.createdAt.toUtc(),
    updatedAt: row.updatedAt.toUtc(),
    deletedAt: row.deletedAt?.toUtc(),
  );

  WorkoutSetsCompanion _toCompanion(RemoteWorkoutSet set) =>
      WorkoutSetsCompanion.insert(
        id: set.id,
        userId: set.userId,
        exerciseId: set.exerciseId,
        day: set.day,
        setIndex: set.setIndex,
        weightKg: set.weightKg,
        reps: set.reps,
        createdAt: set.createdAt,
        updatedAt: set.updatedAt,
        deletedAt: Value(set.deletedAt),
        pendingSync: const Value(false),
      );
}
