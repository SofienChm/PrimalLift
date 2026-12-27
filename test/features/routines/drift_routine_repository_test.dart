import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/data/drift_routine_repository.dart';
import 'package:primallift/features/routines/data/routine_codec.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

void main() {
  late AppDatabase db;
  late DriftRoutineRepository repo;
  late DateTime now;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 12, 27, 10);
    repo = DriftRoutineRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  final draft = const RoutineDraft(name: ' Legs ').addAll(['squat', 'lunge']);

  test('creates a routine, pending upload, for its user only', () async {
    final id = await repo.save('u1', draft);

    final mine = await repo.watchAll('u1').first;
    expect(mine.single.id, id);
    expect(mine.single.name, 'Legs');
    expect(
      [for (final e in mine.single.exercises) e.exerciseId],
      [
        'squat',
        'lunge',
      ],
    );
    expect(await repo.watchAll('u2').first, isEmpty);
    final row = (await db.select(db.routines).get()).single;
    expect(row.pendingSync, isTrue);
    expect(row.createdAt, now);
  });

  test('saving an edited draft replaces it and bumps updatedAt', () async {
    final id = await repo.save('u1', draft);
    final routine = (await repo.watch('u1', id).first)!;
    now = now.add(const Duration(minutes: 5));
    final edited =
        RoutineDraft.of(
              routine,
            )
            .rename('Leg day')
            .reorder(1, 0)
            .replaceAt(
              0,
              const ProgramExercise('lunge', sets: 4, min: 10, max: 10),
            );

    expect(await repo.save('u1', edited), id);
    final saved = (await repo.watch('u1', id).first)!;
    expect(saved.name, 'Leg day');
    expect(saved.exercises.first.exerciseId, 'lunge');
    expect(saved.exercises.first.sets, 4);
    expect(saved.updatedAt, now);
    expect(saved.createdAt, DateTime.utc(2026, 12, 27, 10));
  });

  test('lists oldest first', () async {
    await repo.save('u1', draft.rename('First'));
    now = now.add(const Duration(hours: 1));
    await repo.save('u1', draft.rename('Second'));

    final names = [for (final r in await repo.watchAll('u1').first) r.name];
    expect(names, ['First', 'Second']);
  });

  test('delete is soft and pending, and hides the routine', () async {
    final id = await repo.save('u1', draft);
    await db
        .update(db.routines)
        .write(
          const RoutinesCompanion(pendingSync: Value(false)),
        );
    now = now.add(const Duration(minutes: 1));

    await repo.delete('u1', id);

    expect(await repo.watchAll('u1').first, isEmpty);
    expect(await repo.watch('u1', id).first, isNull);
    final row = (await db.select(db.routines).get()).single;
    expect(row.deletedAt, now);
    expect(row.updatedAt, now);
    expect(row.pendingSync, isTrue);
  });

  test('another user cannot delete or edit the routine', () async {
    final id = await repo.save('u1', draft);
    await repo.delete('u2', id);
    await repo.save('u2', RoutineDraft(id: id, name: 'Hacked'));
    expect((await repo.watch('u1', id).first)!.name, 'Legs');
  });

  group('codec', () {
    test('round-trips targets in order', () {
      const list = [
        ProgramExercise('a', sets: 3, min: 8, max: 12),
        ProgramExercise(
          'b',
          sets: 2,
          min: 30,
          max: 30,
          unit: TargetUnit.seconds,
        ),
      ];
      final back = decodeRoutineExercises(encodeRoutineExercises(list));
      expect(back, hasLength(2));
      expect(
        (back[1].exerciseId, back[1].unit, back[1].max),
        ('b', TargetUnit.seconds, 30),
      );
      expect((back[0].sets, back[0].min, back[0].max), (3, 8, 12));
    });

    test('skips broken entries and repairs out-of-range values', () {
      const json = '''
        [{"exerciseId": "a", "sets": 99, "min": 12, "max": 8, "unit": "reps"},
         {"exerciseId": "", "sets": 3, "min": 8, "max": 12},
         {"sets": 3},
         "nope",
         {"exerciseId": "a", "sets": 1, "min": 1, "max": 1},
         {"exerciseId": "b", "sets": 3.0, "min": 8, "max": 12, "unit": "??"}]
      ''';
      final back = decodeRoutineExercises(json);
      expect([for (final e in back) e.exerciseId], ['a', 'b']);
      expect((back[0].sets, back[0].min, back[0].max), (10, 12, 12));
      expect(back[1].unit, TargetUnit.reps);
    });

    test('unreadable text gives an empty list', () {
      expect(decodeRoutineExercises('not json'), isEmpty);
      expect(decodeRoutineExercises('{"a": 1}'), isEmpty);
    });
  });
}
