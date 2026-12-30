import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:primallift/core/ids/uuid.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';

/// [CustomProgramRepository] on the local Drift database. Every query is
/// scoped to one user and skips soft-deleted rows. Every write marks the row
/// pending, so the sync engine uploads it.
class DriftCustomProgramRepository implements CustomProgramRepository {
  DriftCustomProgramRepository(this._db, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  SimpleSelectStatement<$CustomProgramsTable, CustomProgramRow> _live(
    String userId,
  ) =>
      _db.select(_db.customPrograms)
        ..where((p) => p.userId.equals(userId) & p.deletedAt.isNull());

  @override
  Stream<List<CustomProgram>> watchAll(String userId) {
    final query = _live(userId)
      ..orderBy([
        (p) => OrderingTerm(expression: p.createdAt),
        (p) => OrderingTerm(expression: p.id),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<CustomProgram?> watch(String userId, String id) {
    final query = _live(userId)..where((p) => p.id.equals(id));
    return query.watchSingleOrNull().map(
      (row) => row == null ? null : _toDomain(row),
    );
  }

  @override
  Future<String> save(String userId, CustomProgramDraft draft) async {
    final now = _clock().toUtc();
    final name = draft.cleanName;
    final routineIds = encodeRoutineIds(draft.routineIds);
    final id = draft.id;
    if (id == null) {
      final newId = uuidV4();
      await _db
          .into(_db.customPrograms)
          .insert(
            CustomProgramsCompanion.insert(
              id: newId,
              userId: userId,
              name: name,
              routineIds: routineIds,
              createdAt: now,
              updatedAt: now,
            ),
          );
      return newId;
    }
    await (_db.update(
      _db.customPrograms,
    )..where((p) => p.id.equals(id) & p.userId.equals(userId))).write(
      CustomProgramsCompanion(
        name: Value(name),
        routineIds: Value(routineIds),
        updatedAt: Value(now),
        pendingSync: const Value(true),
      ),
    );
    return id;
  }

  @override
  Future<void> delete(String userId, String id) async {
    final now = _clock().toUtc();
    await (_db.update(_db.customPrograms)..where(
          (p) =>
              p.id.equals(id) & p.userId.equals(userId) & p.deletedAt.isNull(),
        ))
        .write(
          CustomProgramsCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
            pendingSync: const Value(true),
          ),
        );
  }

  CustomProgram _toDomain(CustomProgramRow row) => CustomProgram(
    id: row.id,
    name: row.name,
    routineIds: decodeRoutineIds(row.routineIds),
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}

/// JSON of a program's routine ids, as stored in the database column.
String encodeRoutineIds(List<String> ids) => jsonEncode(ids);

/// Inverse of [encodeRoutineIds]. Lenient, because the text may come from
/// another app version through the cloud: non-text entries and repeats are
/// skipped.
List<String> decodeRoutineIds(String json) {
  final Object? data;
  try {
    data = jsonDecode(json);
  } on FormatException {
    return const [];
  }
  if (data is! List) return const [];
  final seen = <String>{};
  return [
    for (final item in data)
      if (item is String && item.isNotEmpty && seen.add(item)) item,
  ];
}
