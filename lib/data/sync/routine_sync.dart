import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/routine_remote.dart';

/// Two-way sync of one user's routines between the device (source of truth)
/// and the cloud. Same rules as the workout sets: download first, then
/// upload; last write wins on `updatedAt`; deletions are soft.
class RoutineSync {
  RoutineSync({
    required AppDatabase db,
    required RoutineRemote remote,
    this.batchSize = 200,
  }) : _db = db,
       _remote = remote;

  final AppDatabase _db;
  final RoutineRemote _remote;

  /// Routines per push and per pulled page.
  final int batchSize;

  static const _collection = 'routines';

  Future<void> sync(String uid) async {
    await pull(uid);
    await push(uid);
  }

  /// Number of local changes not uploaded yet, live-updated.
  Stream<int> watchPendingCount(String uid) {
    final count = _db.routines.id.count();
    final query = _db.selectOnly(_db.routines)
      ..addColumns([count])
      ..where(
        _db.routines.userId.equals(uid) & _db.routines.pendingSync.equals(true),
      );
    return query.map((row) => row.read(count) ?? 0).watchSingle();
  }

  /// Uploads every pending routine of [uid].
  Future<void> push(String uid) async {
    final pending = await (_db.select(
      _db.routines,
    )..where((r) => r.userId.equals(uid) & r.pendingSync.equals(true))).get();

    for (var i = 0; i < pending.length; i += batchSize) {
      final end = i + batchSize < pending.length
          ? i + batchSize
          : pending.length;
      final chunk = pending.sublist(i, end);
      await _remote.push(uid, [for (final row in chunk) _toRemote(row)]);
      await _markPushed(chunk);
    }
  }

  /// Clears the pending flag, unless the routine changed again during the
  /// upload (then it stays pending for the next push).
  Future<void> _markPushed(List<RoutineRow> pushed) {
    return _db.transaction(() async {
      final current = await (_db.select(
        _db.routines,
      )..where((r) => r.id.isIn(pushed.map((p) => p.id)))).get();
      final pushedAt = {for (final row in pushed) row.id: row.updatedAt};
      final unchanged = [
        for (final row in current)
          if (row.updatedAt.isAtSameMomentAs(pushedAt[row.id]!)) row.id,
      ];
      await (_db.update(_db.routines)..where((r) => r.id.isIn(unchanged)))
          .write(const RoutinesCompanion(pendingSync: Value(false)));
    });
  }

  /// Downloads the cloud changes of [uid] since the last pull.
  Future<void> pull(String uid) async {
    var cursor = await _readCursor(uid);
    while (true) {
      final page = await _remote.pull(uid, cursor: cursor, limit: batchSize);
      if (page.routines.isEmpty) return;
      cursor = page.cursor;
      await _apply(uid, page.routines, cursor!);
      if (page.routines.length < batchSize) return;
    }
  }

  /// Stores the routines newer than the local copy, and the cursor, in one
  /// transaction so an interrupted pull resumes at the right place.
  Future<void> _apply(String uid, List<RemoteRoutine> routines, String cursor) {
    return _db.transaction(() async {
      final local = {
        for (final row in await (_db.select(
          _db.routines,
        )..where((r) => r.id.isIn(routines.map((p) => p.id)))).get())
          row.id: row,
      };
      for (final remote in routines) {
        // The cloud path is per user; never let a foreign row in.
        if (remote.userId != uid) continue;
        final mine = local[remote.id];
        if (mine != null && !remote.updatedAt.isAfter(mine.updatedAt)) {
          continue;
        }
        await _db
            .into(_db.routines)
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

  RemoteRoutine _toRemote(RoutineRow row) => RemoteRoutine(
    id: row.id,
    userId: row.userId,
    name: row.name,
    exercises: _decodeList(row.exercises),
    createdAt: row.createdAt.toUtc(),
    updatedAt: row.updatedAt.toUtc(),
    deletedAt: row.deletedAt?.toUtc(),
  );

  RoutinesCompanion _toCompanion(RemoteRoutine routine) =>
      RoutinesCompanion.insert(
        id: routine.id,
        userId: routine.userId,
        name: routine.name,
        exercises: jsonEncode(routine.exercises),
        createdAt: routine.createdAt,
        updatedAt: routine.updatedAt,
        deletedAt: Value(routine.deletedAt),
        pendingSync: const Value(false),
      );

  /// The column is written by the app, so it is valid JSON; an unreadable
  /// one is uploaded as an empty list rather than blocking the sync.
  static List<Object?> _decodeList(String json) {
    try {
      final data = jsonDecode(json);
      return data is List ? data : const [];
    } on FormatException {
      return const [];
    }
  }
}
