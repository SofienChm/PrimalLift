import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// One logged set of one exercise. A "session" of an exercise is all the
/// live sets of a user for that exercise on that day.
@TableIndex(name: 'idx_sets_user_day', columns: {#userId, #day})
@TableIndex(
  name: 'idx_sets_user_exercise_day',
  columns: {#userId, #exerciseId, #day},
)
class WorkoutSets extends Table {
  /// UUID v4, generated on the device.
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get exerciseId => text()();

  /// Training day as a local calendar date, `yyyy-MM-dd`. A calendar day is
  /// not an instant, so it is not stored as UTC.
  TextColumn get day => text()();

  /// Order of the set inside the session, from 1.
  IntColumn get setIndex => integer()();

  /// Always kilograms; converted to the user's unit only for display.
  RealColumn get weightKg => real()();
  IntColumn get reps => integer()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  /// Soft delete, so deletions sync to other devices.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// True while the latest local change has not reached the cloud yet. Guest
  /// rows stay pending until the guest creates an account.
  BoolColumn get pendingSync => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A workout the user built: a name and an ordered list of exercises with
/// their targets. Named `RoutineRow` so it does not clash with the domain type.
@DataClassName('RoutineRow')
@TableIndex(name: 'idx_routines_user', columns: {#userId})
class Routines extends Table {
  /// UUID v4, generated on the device.
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();

  /// JSON list of `{exerciseId, sets, min, max, unit}`, in display order.
  /// One column rather than a child table: a routine is always read and
  /// written whole, and syncs as one cloud document.
  TextColumn get exercises => text()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  /// Soft delete, so deletions sync to other devices.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// True while the latest local change has not reached the cloud yet.
  BoolColumn get pendingSync => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A program the user built: a name and an ordered group of their routines.
/// Named `CustomProgramRow` so it does not clash with the domain type.
@DataClassName('CustomProgramRow')
@TableIndex(name: 'idx_custom_programs_user', columns: {#userId})
class CustomPrograms extends Table {
  /// UUID v4, generated on the device.
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get name => text()();

  /// JSON list of routine ids, in display order. One column for the same
  /// reason as `Routines.exercises`.
  TextColumn get routineIds => text()();

  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  /// Soft delete, so deletions sync to other devices.
  DateTimeColumn get deletedAt => dateTime().nullable()();

  /// True while the latest local change has not reached the cloud yet.
  BoolColumn get pendingSync => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Where the sync engine stopped reading a cloud collection, per user. Kept in
/// the same database as the rows so both are updated in one transaction.
class SyncCursors extends Table {
  TextColumn get userId => text()();

  /// Synced collection, e.g. `workout_sets`.
  TextColumn get collection => text()();

  /// Opaque position given by the remote source.
  TextColumn get cursor => text()();

  @override
  Set<Column<Object>> get primaryKey => {userId, collection};
}

/// The on-device database: the source of truth for user data (offline-first).
@DriftDatabase(tables: [WorkoutSets, SyncCursors, Routines, CustomPrograms])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'primallift'));

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        // Existing rows default to pending, so they are uploaded once.
        await m.addColumn(workoutSets, workoutSets.pendingSync);
        await m.createTable(syncCursors);
      }
      if (from < 3) {
        await m.createTable(routines);
        await m.createIndex(idxRoutinesUser);
      }
      if (from < 4) {
        await m.createTable(customPrograms);
        await m.createIndex(idxCustomProgramsUser);
      }
    },
  );

  /// Deletes every row of every table, e.g. after the account was deleted.
  Future<void> clearAll() => transaction(() async {
    for (final table in allTables) {
      await delete(table).go();
    }
  });
}
