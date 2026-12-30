import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/features/routines/data/drift_custom_program_repository.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';

void main() {
  late AppDatabase db;
  late DriftCustomProgramRepository repo;
  late DateTime now;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 12, 30, 10);
    repo = DriftCustomProgramRepository(db, clock: () => now);
  });
  tearDown(() => db.close());

  final draft = const CustomProgramDraft(name: ' Split ').addAll(['a', 'b']);

  test('creates a program, pending upload, for its user only', () async {
    final id = await repo.save('u1', draft);

    final mine = await repo.watchAll('u1').first;
    expect(mine.single.id, id);
    expect(mine.single.name, 'Split');
    expect(mine.single.routineIds, ['a', 'b']);
    expect(await repo.watchAll('u2').first, isEmpty);
    final row = (await db.select(db.customPrograms).get()).single;
    expect(row.pendingSync, isTrue);
    expect(row.createdAt, now);
  });

  test('updates in place and marks it pending again', () async {
    final id = await repo.save('u1', draft);
    await db
        .update(db.customPrograms)
        .write(
          const CustomProgramsCompanion(pendingSync: Value(false)),
        );
    now = now.add(const Duration(hours: 1));

    final edited = CustomProgramDraft(
      id: id,
      name: 'Renamed',
      routineIds: const ['b'],
    );
    expect(await repo.save('u1', edited), id);

    final program = await repo.watch('u1', id).first;
    expect(program!.name, 'Renamed');
    expect(program.routineIds, ['b']);
    final row = (await db.select(db.customPrograms).get()).single;
    expect(row.pendingSync, isTrue);
    expect(row.updatedAt, now);
  });

  test('another user cannot edit or delete it', () async {
    final id = await repo.save('u1', draft);
    await repo.save(
      'u2',
      CustomProgramDraft(id: id, name: 'Hijack', routineIds: const ['x']),
    );
    await repo.delete('u2', id);

    final program = await repo.watch('u1', id).first;
    expect(program?.name, 'Split');
  });

  test('delete is soft and hides the program', () async {
    final id = await repo.save('u1', draft);
    now = now.add(const Duration(minutes: 5));
    await repo.delete('u1', id);

    expect(await repo.watchAll('u1').first, isEmpty);
    expect(await repo.watch('u1', id).first, isNull);
    final row = (await db.select(db.customPrograms).get()).single;
    expect(row.deletedAt, now);
    expect(row.pendingSync, isTrue);
  });

  test('programs come oldest first', () async {
    await repo.save('u1', draft.rename('First'));
    now = now.add(const Duration(minutes: 1));
    await repo.save('u1', draft.rename('Second'));

    final names = [for (final p in await repo.watchAll('u1').first) p.name];
    expect(names, ['First', 'Second']);
  });

  group('routine ids codec', () {
    test('round trip keeps the order', () {
      expect(decodeRoutineIds(encodeRoutineIds(['b', 'a'])), ['b', 'a']);
    });

    test('is lenient with text from another version', () {
      expect(decodeRoutineIds('not json'), isEmpty);
      expect(decodeRoutineIds('{"a":1}'), isEmpty);
      expect(decodeRoutineIds('["a", 3, "", "a", "b"]'), ['a', 'b']);
    });
  });
}
