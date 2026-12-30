import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/custom_program_remote.dart';

/// Two-way sync of one user's custom programs between the device (source of
/// truth) and the cloud. Same rules as the routines: download first, then
/// upload; last write wins on `updatedAt`; deletions are soft.
class CustomProgramSync {
  CustomProgramSync({
    required AppDatabase db,
    required CustomProgramRemote remote,
    this.batchSize = 200,
  }) : _db = db,
       _remote = remote;

  final AppDatabase _db;
  final CustomProgramRemote _remote;

  /// Programs per push and per pulled page.
  final int batchSize;

  static const _collection = 'custom_programs';

  Future<void> sync(String uid) async {
    await pull(uid);
    await push(uid);
  }

  /// Number of local changes not uploaded yet, live-updated.
  Stream<int> watchPendingCount(String uid) {
    final table = _db.customPrograms;
    final count = table.id.count();
    final query = _db.selectOnly(table)
      ..addColumns([count])
      ..where(table.userId.equals(uid) & table.pendingSync.equals(true));
    return query.map((row) => row.read(count) ?? 0).watchSingle();
  }

  /// Uploads every pending program of [uid].
  Future<void> push(String uid) async {
    final pending = await (_db.select(
      _db.customPrograms,
    )..where((p) => p.userId.equals(uid) & p.pendingSync.equals(true))).get();

    for (var i = 0; i < pending.length; i += batchSize) {
      final end = i + batchSize < pending.length
          ? i + batchSize
          : pending.length;
      final chunk = pending.sublist(i, end);
      await _remote.push(uid, [for (final row in chunk) _toRemote(row)]);
      await _markPushed(chunk);
    }
  }

  /// Clears the pending flag, unless the program changed again during the
  /// upload (then it stays pending for the next push).
  Future<void> _markPushed(List<CustomProgramRow> pushed) {
    return _db.transaction(() async {
      final current = await (_db.select(
        _db.customPrograms,
      )..where((p) => p.id.isIn(pushed.map((r) => r.id)))).get();
      final pushedAt = {for (final row in pushed) row.id: row.updatedAt};
      final unchanged = [
        for (final row in current)
          if (row.updatedAt.isAtSameMomentAs(pushedAt[row.id]!)) row.id,
      ];
      await (_db.update(_db.customPrograms)..where((p) => p.id.isIn(unchanged)))
          .write(const CustomProgramsCompanion(pendingSync: Value(false)));
    });
  }

  /// Downloads the cloud changes of [uid] since the last pull.
  Future<void> pull(String uid) async {
    var cursor = await _readCursor(uid);
    while (true) {
      final page = await _remote.pull(uid, cursor: cursor, limit: batchSize);
      if (page.programs.isEmpty) return;
      cursor = page.cursor;
      await _apply(uid, page.programs, cursor!);
      if (page.programs.length < batchSize) return;
    }
  }

  /// Stores the programs newer than the local copy, and the cursor, in one
  /// transaction so an interrupted pull resumes at the right place.
  Future<void> _apply(
    String uid,
    List<RemoteCustomProgram> programs,
    String cursor,
  ) {
    return _db.transaction(() async {
      final local = {
        for (final row in await (_db.select(
          _db.customPrograms,
        )..where((p) => p.id.isIn(programs.map((r) => r.id)))).get())
          row.id: row,
      };
      for (final remote in programs) {
        // The cloud path is per user; never let a foreign row in.
        if (remote.userId != uid) continue;
        final mine = local[remote.id];
        if (mine != null && !remote.updatedAt.isAfter(mine.updatedAt)) {
          continue;
        }
        await _db
            .into(_db.customPrograms)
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

  RemoteCustomProgram _toRemote(CustomProgramRow row) => RemoteCustomProgram(
    id: row.id,
    userId: row.userId,
    name: row.name,
    routineIds: _decodeIds(row.routineIds),
    createdAt: row.createdAt.toUtc(),
    updatedAt: row.updatedAt.toUtc(),
    deletedAt: row.deletedAt?.toUtc(),
  );

  CustomProgramsCompanion _toCompanion(RemoteCustomProgram program) =>
      CustomProgramsCompanion.insert(
        id: program.id,
        userId: program.userId,
        name: program.name,
        routineIds: jsonEncode(program.routineIds),
        createdAt: program.createdAt,
        updatedAt: program.updatedAt,
        deletedAt: Value(program.deletedAt),
        pendingSync: const Value(false),
      );

  /// The column is written by the app, so it is valid JSON; an unreadable
  /// one is uploaded as an empty list rather than blocking the sync.
  static List<String> _decodeIds(String json) {
    try {
      final data = jsonDecode(json);
      return data is List ? [for (final id in data) '$id'] : const [];
    } on FormatException {
      return const [];
    }
  }
}
