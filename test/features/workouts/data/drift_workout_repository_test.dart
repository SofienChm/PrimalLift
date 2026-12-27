import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/workouts/data/drift_workout_repository.dart';

void main() {
  late AppDatabase db;
  late DriftWorkoutRepository repo;
  final monday = DateTime(2026, 12, 7);
  final wednesday = DateTime(2026, 12, 9);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftWorkoutRepository(db, clock: () => DateTime.utc(2026, 12, 9));
  });
  tearDown(() => db.close());

  test('saves a session and reads it back in order', () async {
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 60, reps: 8),
      (weightKg: 62.5, reps: 6),
    ]);

    final sets = await repo.exerciseDay('u1', 'bench-press', wednesday);
    expect(sets.map((s) => (s.setIndex, s.weightKg, s.reps)), [
      (1, 60.0, 8),
      (2, 62.5, 6),
    ]);
    expect(sets.first.day, wednesday);
  });

  test('saving again replaces the session; empty deletes it', () async {
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 60, reps: 8),
      (weightKg: 60, reps: 8),
    ]);
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 70, reps: 5),
    ]);
    expect(
      (await repo.exerciseDay('u1', 'bench-press', wednesday)).single.weightKg,
      70,
    );

    await repo.saveSession('u1', 'bench-press', wednesday, const []);
    expect(await repo.exerciseDay('u1', 'bench-press', wednesday), isEmpty);
    // Deleted rows are kept (soft delete) and marked for upload, so the
    // deletion reaches the cloud.
    final rows = await db.select(db.workoutSets).get();
    expect(rows, hasLength(3));
    expect(rows.every((r) => r.pendingSync), isTrue);
  });

  test('watchDay lists only that day and that user', () async {
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 60, reps: 8),
    ]);
    await repo.saveSession('u1', 'pull-up', monday, [(weightKg: 0, reps: 10)]);
    await repo.saveSession('u2', 'pull-up', wednesday, [
      (weightKg: 0, reps: 12),
    ]);

    final day = await repo.watchDay('u1', wednesday).first;
    expect(day.map((s) => s.exerciseId), ['bench-press']);
  });

  test('lastSessionBefore returns the latest earlier session', () async {
    await repo.saveSession('u1', 'bench-press', DateTime(2026, 11, 30), [
      (weightKg: 50, reps: 10),
    ]);
    await repo.saveSession('u1', 'bench-press', monday, [
      (weightKg: 55, reps: 8),
      (weightKg: 57.5, reps: 6),
    ]);
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 60, reps: 5),
    ]);

    final last = await repo.lastSessionBefore('u1', 'bench-press', wednesday);
    expect(last!.day, monday);
    expect(last.sets.map((s) => s.weightKg), [55, 57.5]);
    expect(last.bestSet.weightKg, 57.5);

    expect(
      await repo.lastSessionBefore('u1', 'bench-press', DateTime(2026, 11, 2)),
      isNull,
    );
  });

  test('watchTrainingDays lists each day with live sets once', () async {
    await repo.saveSession('u1', 'bench-press', monday, [
      (weightKg: 60, reps: 8),
      (weightKg: 60, reps: 8),
    ]);
    await repo.saveSession('u1', 'squat', monday, [(weightKg: 80, reps: 5)]);
    await repo.saveSession('u1', 'squat', wednesday, [(weightKg: 80, reps: 5)]);
    await repo.saveSession('u2', 'squat', DateTime(2026, 12, 8), [
      (weightKg: 80, reps: 5),
    ]);
    // A day whose only session was deleted does not count.
    await repo.saveSession('u1', 'row', DateTime(2026, 12, 10), [
      (weightKg: 40, reps: 10),
    ]);
    await repo.saveSession('u1', 'row', DateTime(2026, 12, 10), []);

    expect(await repo.watchTrainingDays('u1').first, {monday, wednesday});
  });

  test('watchRange returns live sets of the days in range only', () async {
    await repo.saveSession('u1', 'bench-press', monday, [
      (weightKg: 60, reps: 8),
    ]);
    await repo.saveSession('u1', 'squat', wednesday, [
      (weightKg: 80, reps: 5),
    ]);
    await repo.saveSession('u1', 'squat', DateTime(2026, 12, 14), [
      (weightKg: 80, reps: 5),
    ]);
    await repo.saveSession('u2', 'squat', wednesday, [
      (weightKg: 80, reps: 5),
    ]);

    final sets = await repo
        .watchRange('u1', monday, DateTime(2026, 12, 13))
        .first;
    expect(sets.map((s) => s.exerciseId), ['bench-press', 'squat']);
  });

  test('watchExercisesUpTo returns live sets of those exercises up to the '
      'day, skipping deleted ones', () async {
    await repo.saveSession('u1', 'bench-press', monday, [
      (weightKg: 60, reps: 8),
    ]);
    await repo.saveSession('u1', 'squat', monday, [(weightKg: 80, reps: 5)]);
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 70, reps: 5),
    ]);
    await repo.saveSession('u1', 'bench-press', DateTime(2026, 12, 10), [
      (weightKg: 99, reps: 1),
    ]);
    await repo.saveSession('u2', 'bench-press', monday, [
      (weightKg: 50, reps: 5),
    ]);
    // Replaced session: the old version is soft-deleted.
    await repo.saveSession('u1', 'bench-press', wednesday, [
      (weightKg: 65, reps: 5),
    ]);

    final sets = await repo.watchExercisesUpTo('u1', {
      'bench-press',
    }, wednesday).first;
    expect(sets.map((s) => (s.day, s.weightKg)), [
      (monday, 60.0),
      (wednesday, 65.0),
    ]);

    expect(await repo.watchExercisesUpTo('u1', {}, wednesday).first, isEmpty);
  });
}
