import 'package:drift/drift.dart';
import 'package:primallift/core/ids/uuid.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/workouts/domain/workout_repository.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart' as domain;

/// [WorkoutRepository] on the local Drift database. Every query is scoped to
/// one user and skips soft-deleted rows.
class DriftWorkoutRepository implements WorkoutRepository {
  DriftWorkoutRepository(this._db, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _clock;

  SimpleSelectStatement<$WorkoutSetsTable, WorkoutSet> _live(String userId) =>
      _db.select(_db.workoutSets)
        ..where((s) => s.userId.equals(userId) & s.deletedAt.isNull());

  @override
  Stream<List<domain.WorkoutSet>> watchDay(String userId, DateTime day) {
    final query = _live(userId)
      ..where((s) => s.day.equals(domain.dayKey(day)))
      ..orderBy([
        (s) => OrderingTerm(expression: s.createdAt),
        (s) => OrderingTerm(expression: s.setIndex),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<List<domain.WorkoutSet>> watchRange(
    String userId,
    DateTime from,
    DateTime to,
  ) {
    // `yyyy-MM-dd` strings sort like dates.
    final query = _live(userId)
      ..where(
        (s) => s.day.isBetweenValues(domain.dayKey(from), domain.dayKey(to)),
      )
      ..orderBy([
        (s) => OrderingTerm(expression: s.day),
        (s) => OrderingTerm(expression: s.createdAt),
        (s) => OrderingTerm(expression: s.setIndex),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<List<domain.WorkoutSet>> watchExercisesUpTo(
    String userId,
    Set<String> exerciseIds,
    DateTime day,
  ) {
    if (exerciseIds.isEmpty) return Stream.value(const []);
    // `yyyy-MM-dd` strings sort like dates.
    final query = _live(userId)
      ..where(
        (s) =>
            s.exerciseId.isIn(exerciseIds) &
            s.day.isSmallerOrEqualValue(domain.dayKey(day)),
      )
      ..orderBy([
        (s) => OrderingTerm(expression: s.day),
        (s) => OrderingTerm(expression: s.setIndex),
      ]);
    return query.watch().map((rows) => rows.map(_toDomain).toList());
  }

  @override
  Stream<Set<DateTime>> watchTrainingDays(String userId) {
    final day = _db.workoutSets.day;
    final query = _db.selectOnly(_db.workoutSets, distinct: true)
      ..addColumns([day])
      ..where(
        _db.workoutSets.userId.equals(userId) &
            _db.workoutSets.deletedAt.isNull(),
      );
    return query.watch().map(
      (rows) => {for (final row in rows) domain.parseDayKey(row.read(day)!)},
    );
  }

  @override
  Future<List<domain.WorkoutSet>> exerciseDay(
    String userId,
    String exerciseId,
    DateTime day,
  ) async {
    final rows =
        await (_live(userId)
              ..where(
                (s) =>
                    s.exerciseId.equals(exerciseId) &
                    s.day.equals(domain.dayKey(day)),
              )
              ..orderBy([(s) => OrderingTerm(expression: s.setIndex)]))
            .get();
    return rows.map(_toDomain).toList();
  }

  @override
  Future<domain.ExerciseSession?> lastSessionBefore(
    String userId,
    String exerciseId,
    DateTime day,
  ) async {
    // `yyyy-MM-dd` strings sort like dates.
    final latest =
        await (_live(userId)
              ..where(
                (s) =>
                    s.exerciseId.equals(exerciseId) &
                    s.day.isSmallerThanValue(domain.dayKey(day)),
              )
              ..orderBy([
                (s) => OrderingTerm(expression: s.day, mode: OrderingMode.desc),
              ])
              ..limit(1))
            .getSingleOrNull();
    if (latest == null) return null;
    final sets = await exerciseDay(
      userId,
      exerciseId,
      domain.parseDayKey(latest.day),
    );
    return domain.ExerciseSession(
      exerciseId: exerciseId,
      day: domain.parseDayKey(latest.day),
      sets: sets,
    );
  }

  @override
  Future<void> saveSession(
    String userId,
    String exerciseId,
    DateTime day,
    List<NewSet> sets,
  ) {
    final key = domain.dayKey(day);
    return _db.transaction(() async {
      final now = _clock().toUtc();
      // Soft-delete the previous version of the session, then insert the
      // new one, so the sync engine uploads both the deletions and the new
      // sets (new rows are pending by default).
      await (_db.update(_db.workoutSets)..where(
            (s) =>
                s.userId.equals(userId) &
                s.exerciseId.equals(exerciseId) &
                s.day.equals(key) &
                s.deletedAt.isNull(),
          ))
          .write(
            WorkoutSetsCompanion(
              deletedAt: Value(now),
              updatedAt: Value(now),
              pendingSync: const Value(true),
            ),
          );
      await _db.batch((batch) {
        batch.insertAll(_db.workoutSets, [
          for (var i = 0; i < sets.length; i++)
            WorkoutSetsCompanion.insert(
              id: uuidV4(),
              userId: userId,
              exerciseId: exerciseId,
              day: key,
              setIndex: i + 1,
              weightKg: sets[i].weightKg,
              reps: sets[i].reps,
              createdAt: now,
              updatedAt: now,
            ),
        ]);
      });
    });
  }

  domain.WorkoutSet _toDomain(WorkoutSet row) => domain.WorkoutSet(
    id: row.id,
    exerciseId: row.exerciseId,
    day: domain.parseDayKey(row.day),
    setIndex: row.setIndex,
    weightKg: row.weightKg,
    reps: row.reps,
    savedAt: row.updatedAt,
  );
}
