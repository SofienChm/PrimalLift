import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/custom_program_remote.dart';
import 'package:primallift/data/sync/custom_program_sync.dart';
import 'package:primallift/features/routines/data/drift_custom_program_repository.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';

import 'fake_custom_program_remote.dart';

RemoteCustomProgram _remote(
  String id, {
  required DateTime updatedAt,
  String userId = 'u1',
  String name = 'Cloud',
  DateTime? deletedAt,
}) => RemoteCustomProgram(
  id: id,
  userId: userId,
  name: name,
  routineIds: const ['r1', 'r2'],
  createdAt: DateTime.utc(2026, 12, 30, 9),
  updatedAt: updatedAt,
  deletedAt: deletedAt,
);

void main() {
  late AppDatabase db;
  late DriftCustomProgramRepository repo;
  late FakeCustomProgramRemote remote;
  late CustomProgramSync sync;
  late DateTime now;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    now = DateTime.utc(2026, 12, 30, 10);
    repo = DriftCustomProgramRepository(db, clock: () => now);
    remote = FakeCustomProgramRemote();
    sync = CustomProgramSync(db: db, remote: remote, batchSize: 2);
  });
  tearDown(() => db.close());

  final draft = const CustomProgramDraft(name: 'Split').addAll(['r1']);

  test(
    'uploads the pending programs of the user, then clears the flag',
    () async {
      await repo.save('u1', draft);
      await repo.save('u1', draft.rename('Two'));
      await repo.save('u1', draft.rename('Three'));
      await repo.save('guest', draft);

      expect(await sync.watchPendingCount('u1').first, 3);
      await sync.sync('u1');

      expect(remote.programs, hasLength(3));
      expect(remote.pushCalls, 2, reason: 'batches of 2');
      expect(remote.programs.first.routineIds, ['r1']);
      expect(await sync.watchPendingCount('u1').first, 0);
      expect(await sync.watchPendingCount('guest').first, 1);
    },
  );

  test('a program edited during the upload stays pending', () async {
    final id = await repo.save('u1', draft);
    remote.duringPush = () async {
      now = now.add(const Duration(seconds: 1));
      await repo.save(
        'u1',
        CustomProgramDraft(
          id: id,
          name: 'Edited',
          routineIds: const ['r1'],
        ),
      );
    };

    await sync.push('u1');

    expect(await sync.watchPendingCount('u1').first, 1);
  });

  test('downloads programs from another device', () async {
    remote.serverWrite(_remote('p1', updatedAt: DateTime.utc(2026, 12, 30, 9)));

    await sync.sync('u1');

    final programs = await repo.watchAll('u1').first;
    expect(programs.single.name, 'Cloud');
    expect(programs.single.routineIds, ['r1', 'r2']);
    expect(await sync.watchPendingCount('u1').first, 0);
  });

  test('last write wins on updatedAt', () async {
    final id = await repo.save('u1', draft.rename('Local'));
    await sync.sync('u1');

    // An older cloud copy loses.
    remote.serverWrite(_remote(id, updatedAt: DateTime.utc(2026, 12, 30, 8)));
    await sync.sync('u1');
    expect((await repo.watch('u1', id).first)!.name, 'Local');

    // A newer one wins.
    remote.serverWrite(
      _remote(id, name: 'Newer', updatedAt: DateTime.utc(2026, 12, 30, 11)),
    );
    await sync.sync('u1');
    expect((await repo.watch('u1', id).first)!.name, 'Newer');
  });

  test('a deletion from another device hides the program', () async {
    final id = await repo.save('u1', draft);
    await sync.sync('u1');

    remote.serverWrite(
      _remote(
        id,
        updatedAt: DateTime.utc(2026, 12, 30, 11),
        deletedAt: DateTime.utc(2026, 12, 30, 11),
      ),
    );
    await sync.sync('u1');

    expect(await repo.watchAll('u1').first, isEmpty);
  });

  test('pulls page by page and resumes from the saved cursor', () async {
    for (var i = 0; i < 5; i++) {
      remote.serverWrite(
        _remote('p$i', updatedAt: DateTime.utc(2026, 12, 30, 9, i)),
      );
    }
    await sync.pull('u1');
    expect(await repo.watchAll('u1').first, hasLength(5));

    remote.serverWrite(_remote('p9', updatedAt: DateTime.utc(2026, 12, 30, 9)));
    await sync.pull('u1');
    expect(await repo.watchAll('u1').first, hasLength(6));
  });

  test("never stores another user's program", () async {
    remote.serverWrite(
      _remote('p1', userId: 'u2', updatedAt: DateTime.utc(2026, 12, 30)),
    );
    await sync.pull('u2');

    expect(await repo.watchAll('u1').first, isEmpty);
  });
}
