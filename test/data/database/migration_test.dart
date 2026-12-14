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
}
