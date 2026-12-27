import 'package:drift/drift.dart';
import 'package:primallift/core/ids/uuid.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/routines/data/routine_codec.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

/// [RoutineRepository] on the local Drift database. Every query is scoped to
/// one user and skips soft-deleted rows. Every write marks the row pending,
/// so the sync engine uploads it.
class DriftRoutineRepository implements RoutineRepository {
  DriftRoutineRepository(this._db, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  SimpleSelectStatement<$RoutinesTable, RoutineRow> _live(String userId) =>
      _db.select(_db.routines)
        ..where((r) => r.userId.equals(userId) & r.deletedAt.isNull());

  @override
  Stream<List<Routine>> watchAll(String userId) {
    final query = _live(userId)
      ..orderBy([
        (r) => OrderingTerm(expression: r.createdAt),
        (r) => OrderingTerm(expression: r.id),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<Routine?> watch(String userId, String id) {
    final query = _live(userId)..where((r) => r.id.equals(id));
    return query.watchSingleOrNull().map(
      (row) => row == null ? null : _toDomain(row),
    );
  }

  @override
  Future<String> save(String userId, RoutineDraft draft) async {
    final now = _clock().toUtc();
    final name = draft.cleanName;
    final exercises = encodeRoutineExercises(draft.exercises);
    final id = draft.id;
    if (id == null) {
      final newId = uuidV4();
      await _db
          .into(_db.routines)
          .insert(
            RoutinesCompanion.insert(
              id: newId,
              userId: userId,
              name: name,
              exercises: exercises,
              createdAt: now,
              updatedAt: now,
            ),
          );
      return newId;
    }
    await (_db.update(
      _db.routines,
    )..where((r) => r.id.equals(id) & r.userId.equals(userId))).write(
      RoutinesCompanion(
        name: Value(name),
        exercises: Value(exercises),
        updatedAt: Value(now),
        pendingSync: const Value(true),
      ),
    );
    return id;
  }

  @override
  Future<void> delete(String userId, String id) async {
    final now = _clock().toUtc();
    await (_db.update(_db.routines)..where(
          (r) =>
              r.id.equals(id) & r.userId.equals(userId) & r.deletedAt.isNull(),
        ))
        .write(
          RoutinesCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
            pendingSync: const Value(true),
          ),
        );
  }

  Routine _toDomain(RoutineRow row) => Routine(
    id: row.id,
    name: row.name,
    exercises: decodeRoutineExercises(row.exercises),
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
}
