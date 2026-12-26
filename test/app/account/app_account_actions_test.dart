import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/account/app_account_actions.dart';
import 'package:primallift/app/account/local_data_wiper.dart';
import 'package:primallift/data/database/app_database.dart';
import 'package:primallift/data/sync/sync_scheduler.dart';
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/fake_auth_repository.dart';
import '../../features/profile/fake_profile_photo_store.dart';

void main() {
  late AppDatabase db;
  late SharedPreferences prefs;
  late FakeAuthRepository auth;
  late FakeProfilePhotoStore photos;
  late List<String> synced;
  late SyncScheduler scheduler;
  late List<(String, String)> written;
  late List<String> shared;
  late int afterWipeCalls;
  late AppAccountActions actions;

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 20));

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    SharedPreferences.setMockInitialValues({
      'profile_u1': '{"displayName":"Sam"}',
      'app_settings': '{"analyticsConsent":true}',
    });
    prefs = await SharedPreferences.getInstance();
    auth = FakeAuthRepository(
      initial: const AuthUser(uid: 'u1', isAnonymous: false, email: 'a@b.c'),
    );
    photos = FakeProfilePhotoStore();
    synced = [];
    scheduler = SyncScheduler(
      sync: (uid) async => synced.add(uid),
      pendingCount: (_) => const Stream.empty(),
      debounce: const Duration(milliseconds: 1),
    );
    written = [];
    shared = [];
    afterWipeCalls = 0;
    actions = AppAccountActions(
      auth: auth,
      scheduler: scheduler,
      wiper: LocalDataWiper(db: db, prefs: prefs, photos: photos),
      exportSource: () async => {'hello': 'world'},
      writer: (name, contents) async {
        written.add((name, contents));
        return '/tmp/$name';
      },
      share: (path) async => shared.add(path),
      clock: () => DateTime(2026, 12, 26, 9),
      afterWipe: () async => afterWipeCalls++,
    );
    await db
        .into(db.workoutSets)
        .insert(
          WorkoutSetsCompanion.insert(
            id: 's1',
            userId: 'u1',
            exerciseId: 'bench',
            day: '2026-12-20',
            setIndex: 1,
            weightKg: 60,
            reps: 8,
            createdAt: DateTime.utc(2026, 12, 20),
            updatedAt: DateTime.utc(2026, 12, 20),
          ),
        );
  });
  tearDown(() async {
    scheduler.dispose();
    await db.close();
  });

  group('deleteAccount', () {
    test('confirms the password, deletes, then wipes the device', () async {
      await actions.deleteAccount(password: 'secret');

      expect(auth.reauthPasswords, ['secret']);
      expect(auth.deleteCalls, 1);
      expect(await db.select(db.workoutSets).get(), isEmpty);
      expect(prefs.getKeys(), isEmpty);
      expect(photos.deleteAllCalls, 1);
      expect(afterWipeCalls, 1);
    });

    test('a guest deletes without a password', () async {
      await actions.deleteAccount();

      expect(auth.reauthPasswords, isEmpty);
      expect(auth.deleteCalls, 1);
    });

    test('a wrong password deletes nothing', () async {
      auth.failNextWith = AuthFailureCode.wrongCredentials;

      await expectLater(
        actions.deleteAccount(password: 'nope'),
        throwsA(
          isA<AuthFailure>().having(
            (f) => f.code,
            'code',
            AuthFailureCode.wrongCredentials,
          ),
        ),
      );
      expect(auth.deleteCalls, 0);
      expect(await db.select(db.workoutSets).get(), hasLength(1));
      expect(prefs.getString('profile_u1'), isNotNull);
    });

    test('a server failure keeps local data and resumes sync', () async {
      scheduler.setUser('u1');
      await settle();
      auth.failNextWith = AuthFailureCode.network;

      await expectLater(actions.deleteAccount(), throwsA(isA<AuthFailure>()));

      expect(await db.select(db.workoutSets).get(), hasLength(1));
      await settle();
      expect(synced, ['u1', 'u1'], reason: 'sync runs again after release');
    });

    test('no sync runs while the account is being deleted', () async {
      scheduler.setUser('u1');
      await settle();
      synced.clear();

      await actions.deleteAccount();
      await settle();

      expect(synced, isEmpty, reason: 'the held user was cleared on delete');
    });
  });

  test('exportData writes dated, indented JSON and shares it', () async {
    await actions.exportData();

    final (name, contents) = written.single;
    expect(name, 'primallift-export-2026-12-26.json');
    expect(jsonDecode(contents), {'hello': 'world'});
    expect(contents, contains('\n  '));
    expect(shared, ['/tmp/primallift-export-2026-12-26.json']);
  });
}
