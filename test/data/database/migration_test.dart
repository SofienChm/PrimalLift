import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';

void main() {
  test('v1 to v2 keeps the sets and marks them for upload', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE "workout_sets" (
              "id" TEXT NOT NULL, "user_id" TEXT NOT NULL,
              "exercise_id" TEXT NOT NULL, "day" TEXT NOT NULL,
              "set_index" INTEGER NOT NULL, "weight_kg" REAL NOT NULL,
              "reps" INTEGER NOT NULL, "created_at" TEXT NOT NULL,
              "updated_at" TEXT NOT NULL, "deleted_at" TEXT NULL,
              PRIMARY KEY ("id"));
          ''')
          ..execute('''
            INSERT INTO workout_sets VALUES ('a', 'u1', 'bench-press',
              '2026-12-09', 1, 60.0, 8, '2026-12-09T10:00:00.000Z',
              '2026-12-09T10:00:00.000Z', NULL);
          ''')
          ..execute('PRAGMA user_version = 1;'),
      ),
    );
    addTearDown(db.close);

    final row = (await db.select(db.workoutSets).get()).single;
    expect(row.id, 'a');
    expect(row.weightKg, 60);
    expect(row.pendingSync, isTrue);
    expect(await db.select(db.syncCursors).get(), isEmpty);
  });

  test('v2 to v3 adds the routines table and keeps the rest', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE "workout_sets" (
              "id" TEXT NOT NULL, "user_id" TEXT NOT NULL,
              "exercise_id" TEXT NOT NULL, "day" TEXT NOT NULL,
              "set_index" INTEGER NOT NULL, "weight_kg" REAL NOT NULL,
              "reps" INTEGER NOT NULL, "created_at" TEXT NOT NULL,
              "updated_at" TEXT NOT NULL, "deleted_at" TEXT NULL,
              "pending_sync" INTEGER NOT NULL DEFAULT 1,
              PRIMARY KEY ("id"));
          ''')
          ..execute('''
            CREATE TABLE "sync_cursors" ("user_id" TEXT NOT NULL,
              "collection" TEXT NOT NULL, "cursor" TEXT NOT NULL,
              PRIMARY KEY ("user_id", "collection"));
          ''')
          ..execute('''
            INSERT INTO workout_sets VALUES ('a', 'u1', 'bench-press',
              '2026-12-09', 1, 60.0, 8, '2026-12-09T10:00:00.000Z',
              '2026-12-09T10:00:00.000Z', NULL, 0);
          ''')
          ..execute('PRAGMA user_version = 2;'),
      ),
    );
    addTearDown(db.close);

    expect((await db.select(db.workoutSets).get()).single.pendingSync, isFalse);
    await db
        .into(db.routines)
        .insert(
          RoutinesCompanion.insert(
            id: 'r1',
            userId: 'u1',
            name: 'Legs',
            exercises: '[]',
            createdAt: DateTime.utc(2026, 12, 27),
            updatedAt: DateTime.utc(2026, 12, 27),
          ),
        );
    final routine = (await db.select(db.routines).get()).single;
    expect(routine.pendingSync, isTrue);
    final indexes = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'index'")
        .get();
    expect(
      indexes.map((r) => r.read<String>('name')),
      contains('idx_routines_user'),
    );
  });

  test('v3 to v4 adds the custom programs table and keeps routines', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) => raw
          ..execute('''
            CREATE TABLE "workout_sets" (
              "id" TEXT NOT NULL, "user_id" TEXT NOT NULL,
              "exercise_id" TEXT NOT NULL, "day" TEXT NOT NULL,
              "set_index" INTEGER NOT NULL, "weight_kg" REAL NOT NULL,
              "reps" INTEGER NOT NULL, "created_at" TEXT NOT NULL,
              "updated_at" TEXT NOT NULL, "deleted_at" TEXT NULL,
              "pending_sync" INTEGER NOT NULL DEFAULT 1,
              PRIMARY KEY ("id"));
          ''')
          ..execute('''
            CREATE TABLE "sync_cursors" ("user_id" TEXT NOT NULL,
              "collection" TEXT NOT NULL, "cursor" TEXT NOT NULL,
              PRIMARY KEY ("user_id", "collection"));
          ''')
          ..execute('''
            CREATE TABLE "routines" ("id" TEXT NOT NULL,
              "user_id" TEXT NOT NULL, "name" TEXT NOT NULL,
              "exercises" TEXT NOT NULL, "created_at" TEXT NOT NULL,
              "updated_at" TEXT NOT NULL, "deleted_at" TEXT NULL,
              "pending_sync" INTEGER NOT NULL DEFAULT 1,
              PRIMARY KEY ("id"));
          ''')
          ..execute(
            'CREATE INDEX "idx_routines_user" ON "routines" ("user_id");',
          )
          ..execute('''
            INSERT INTO routines VALUES ('r1', 'u1', 'Legs', '[]',
              '2026-12-27T10:00:00.000Z', '2026-12-27T10:00:00.000Z',
              NULL, 0);
          ''')
          ..execute('PRAGMA user_version = 3;'),
      ),
    );
    addTearDown(db.close);

    expect((await db.select(db.routines).get()).single.name, 'Legs');
    await db
        .into(db.customPrograms)
        .insert(
          CustomProgramsCompanion.insert(
            id: 'p1',
            userId: 'u1',
            name: 'Split',
            routineIds: '["r1"]',
            createdAt: DateTime.utc(2026, 12, 30),
            updatedAt: DateTime.utc(2026, 12, 30),
          ),
        );
    final program = (await db.select(db.customPrograms).get()).single;
    expect(program.pendingSync, isTrue);
    final indexes = await db
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'index'")
        .get();
    expect(
      indexes.map((r) => r.read<String>('name')),
      contains('idx_custom_programs_user'),
    );
  });
}
