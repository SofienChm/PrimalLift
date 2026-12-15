import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/units/weight_unit.dart';
import 'package:primallift/data/sync/doc_sync.dart';
import 'package:primallift/data/sync/doc_sync_marks.dart';
import 'package:primallift/data/sync/synced_doc.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/explore/data/active_program_synced_doc.dart';
import 'package:primallift/features/explore/data/local_active_program_repository.dart';
import 'package:primallift/features/explore/domain/active_program.dart';
import 'package:primallift/features/profile/data/local_profile_repository.dart';
import 'package:primallift/features/profile/data/profile_synced_doc.dart';
import 'package:primallift/features/profile/domain/user_profile.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/data/settings_synced_doc.dart';
import 'package:primallift/features/settings/domain/app_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// In-memory cloud; each write gets the next "server time".
class _FakeDocRemote implements DocRemote {
  final docs = <String, ({int serverTime, RemoteDoc doc})>{};
  int _clock = 0;
  int pushes = 0;
  int pulledDocs = 0;
  Future<void> Function()? duringPush;

  void serverWrite(RemoteDoc doc) =>
      docs[doc.kind] = (serverTime: ++_clock, doc: doc);

  @override
  Future<void> push(String uid, RemoteDoc doc) async {
    pushes++;
    await duringPush?.call();
    serverWrite(doc);
  }

  @override
  Future<DocPullPage> pull(String uid, {String? cursor}) async {
    final after = cursor == null ? 0 : int.parse(cursor);
    final changes = docs.values.where((d) => d.serverTime > after).toList()
      ..sort((a, b) => a.serverTime.compareTo(b.serverTime));
    pulledDocs += changes.length;
    return DocPullPage(
      [for (final c in changes) c.doc],
      changes.isEmpty ? null : '${changes.last.serverTime}',
    );
  }
}

/// One phone: its preferences, repositories and sync engine.
class _Device {
  _Device(this.prefs, this.remote, DateTime Function() clock)
    : marks = DocSyncMarks(prefs, clock: clock) {
    profiles = LocalProfileRepository(prefs, marks: marks);
    settings = LocalSettingsRepository(prefs, marks: marks);
    programs = LocalActiveProgramRepository(prefs, marks: marks);
    sync = DocSync(
      docs: [
        ProfileSyncedDoc(profiles),
        SettingsSyncedDoc(settings),
        ActiveProgramSyncedDoc(programs),
      ],
      marks: marks,
      remote: remote,
      clock: clock,
    );
  }

  final SharedPreferences prefs;
  final _FakeDocRemote remote;
  final DocSyncMarks marks;
  late final LocalProfileRepository profiles;
  late final LocalSettingsRepository settings;
  late final LocalActiveProgramRepository programs;
  late final DocSync sync;
}

void main() {
  late DateTime now;
  late _FakeDocRemote remote;

  DateTime clock() => now;

  Future<_Device> device([Map<String, Object> values = const {}]) async {
    SharedPreferences.setMockInitialValues(values);
    return _Device(await SharedPreferences.getInstance(), remote, clock);
  }

  setUp(() {
    now = DateTime.utc(2026, 12, 10, 9);
    remote = _FakeDocRemote();
  });

  test('a new account uploads profile, settings and program', () async {
    final phone = await device();
    await phone.profiles.save(
      'u1',
      const UserProfile(
        displayName: 'Sam',
        heightCm: 180,
        photoFile: 'u1-1.jpg',
      ),
    );
    await phone.settings.save(
      const AppSettings(weightUnit: WeightUnit.lb, analyticsConsent: true),
    );
    await phone.programs.save(
      'u1',
      ActiveProgram(programId: 'fullBody', startedOn: DateTime(2026, 12, 7)),
    );

    final changed = await phone.sync.sync('u1');

    expect(changed, isEmpty);
    final profile = remote.docs['profile']!.doc.data!;
    expect(profile['displayName'], 'Sam');
    expect(profile.containsKey('photoFile'), isFalse, reason: 'device only');
    final settings = remote.docs['settings']!.doc.data!;
    expect(settings['weightUnit'], 'lb');
    expect(settings.containsKey('analyticsConsent'), isFalse);
    expect(remote.docs['program']!.doc.data!['programId'], 'fullBody');

    await phone.sync.sync('u1');
    expect(remote.pushes, 3, reason: 'nothing left to upload');
  });

  test(
    'a new phone gets everything back, keeping device-only fields',
    () async {
      final first = await device();
      await first.profiles.save(
        'u1',
        UserProfile(displayName: 'Sam', birthDate: DateTime(1995, 4, 2)),
      );
      await first.settings.save(
        const AppSettings(
          weightUnit: WeightUnit.lb,
          restSeconds: 120,
          homeEquipment: [Equipment.dumbbells],
        ),
      );
      await first.programs.save(
        'u1',
        ActiveProgram(
          programId: 'upperLower',
          startedOn: DateTime(2026, 12, 7),
        ),
      );
      await first.sync.sync('u1');

      now = now.add(const Duration(days: 1));
      final second = await device();
      await second.settings.save(const AppSettings(crashReportsConsent: true));

      final changed = await second.sync.sync('u1');

      expect(changed, {'profile', 'settings', 'program'});
      expect(second.profiles.load('u1').displayName, 'Sam');
      expect(second.profiles.load('u1').birthDate, DateTime(1995, 4, 2));
      final settings = second.settings.load();
      expect(settings.weightUnit, WeightUnit.lb);
      expect(settings.restSeconds, 120);
      expect(settings.homeEquipment, [Equipment.dumbbells]);
      expect(
        settings.crashReportsConsent,
        isTrue,
        reason: 'consent per device',
      );
      expect(second.programs.load('u1')!.programId, 'upperLower');
      expect(remote.pushes, 3, reason: 'downloaded values are not re-uploaded');
    },
  );

  test(
    'the photo file name stays on the device when a profile arrives',
    () async {
      final phone = await device();
      await phone.profiles.save(
        'u1',
        const UserProfile(displayName: 'Old', photoFile: 'u1-1.jpg'),
      );
      await phone.sync.sync('u1');
      remote.serverWrite(
        RemoteDoc(
          kind: 'profile',
          data: const {'displayName': 'New'},
          updatedAt: now.add(const Duration(hours: 1)),
        ),
      );

      await phone.sync.sync('u1');

      final profile = phone.profiles.load('u1');
      expect(profile.displayName, 'New');
      expect(profile.photoFile, 'u1-1.jpg');
    },
  );

  test('a cloud copy without language keeps the one chosen here', () async {
    final first = await device();
    await first.settings.save(const AppSettings(weightUnit: WeightUnit.lb));
    await first.sync.sync('u1');

    now = now.add(const Duration(days: 1));
    final second = await device();
    await second.settings.save(const AppSettings(languageCode: 'it'));
    await second.sync.sync('u1');

    final settings = second.settings.load();
    expect(settings.weightUnit, WeightUnit.lb);
    expect(settings.languageCode, 'it');
  });

  test('last write wins on updatedAt', () async {
    final phone = await device();
    await phone.profiles.save('u1', const UserProfile(displayName: 'A'));
    await phone.sync.sync('u1');

    // Edited offline at 10:00; another phone wrote at 9:30: ours wins.
    now = DateTime.utc(2026, 12, 10, 10);
    await phone.profiles.save('u1', const UserProfile(displayName: 'Mine'));
    remote.serverWrite(
      RemoteDoc(
        kind: 'profile',
        data: const {'displayName': 'Older'},
        updatedAt: DateTime.utc(2026, 12, 10, 9, 30),
      ),
    );
    await phone.sync.sync('u1');
    expect(phone.profiles.load('u1').displayName, 'Mine');
    expect(remote.docs['profile']!.doc.data!['displayName'], 'Mine');

    // Another phone writes later: theirs replaces ours.
    remote.serverWrite(
      RemoteDoc(
        kind: 'profile',
        data: const {'displayName': 'Newer'},
        updatedAt: DateTime.utc(2026, 12, 10, 11),
      ),
    );
    expect(await phone.sync.sync('u1'), {'profile'});
    expect(phone.profiles.load('u1').displayName, 'Newer');
  });

  test('stopping a program syncs as no program', () async {
    final first = await device();
    await first.programs.save(
      'u1',
      ActiveProgram(programId: 'fullBody', startedOn: DateTime(2026, 12, 7)),
    );
    await first.sync.sync('u1');
    now = now.add(const Duration(hours: 1));
    await first.programs.save('u1', null);
    await first.sync.sync('u1');

    expect(remote.docs['program']!.doc.data, isNull);
    // Another phone that chose a program before the stop, while offline.
    now = DateTime.utc(2026, 12, 10, 9, 30);
    final second = await device();
    await second.programs.save(
      'u1',
      ActiveProgram(programId: 'stale', startedOn: DateTime(2026, 3, 2)),
    );
    await second.sync.sync('u1');
    expect(second.programs.load('u1'), isNull);
  });

  test(
    'device settings never overwrite another account’s cloud copy',
    () async {
      final phone = await device();
      await phone.settings.save(const AppSettings(weightUnit: WeightUnit.lb));
      await phone.sync.sync('a');
      expect(remote.docs['settings']!.doc.data!['weightUnit'], 'lb');

      // Account b, with its own settings in the cloud from long ago.
      final cloudB = _FakeDocRemote()
        ..serverWrite(
          RemoteDoc(
            kind: 'settings',
            data: const {'weightUnit': 'kg', 'restSeconds': 60},
            updatedAt: DateTime.utc(2025),
          ),
        );
      final phoneForB = _Device(phone.prefs, cloudB, clock);
      await phoneForB.sync.sync('b');

      expect(phone.settings.load().weightUnit, WeightUnit.kg);
      expect(phone.settings.load().restSeconds, 60);
      expect(cloudB.pushes, 0);
    },
  );

  test('an edit during the upload stays pending', () async {
    final phone = await device();
    await phone.profiles.save('u1', const UserProfile(displayName: 'A'));
    remote.duringPush = () async {
      remote.duringPush = null;
      now = now.add(const Duration(minutes: 1));
      await phone.profiles.save('u1', const UserProfile(displayName: 'B'));
    };

    await phone.sync.push('u1');
    expect(phone.marks.read('profile', uid: 'u1')!.pending, isTrue);

    await phone.sync.push('u1');
    expect(remote.docs['profile']!.doc.data!['displayName'], 'B');
    expect(phone.marks.read('profile', uid: 'u1')!.pending, isFalse);
  });

  test('unknown kinds and unreadable data are ignored', () async {
    final phone = await device();
    await phone.profiles.save('u1', const UserProfile(displayName: 'Sam'));
    await phone.sync.sync('u1');
    remote
      ..serverWrite(
        RemoteDoc(
          kind: 'futureThing',
          data: const {'x': 1},
          updatedAt: now.add(const Duration(hours: 1)),
        ),
      )
      ..serverWrite(
        RemoteDoc(
          kind: 'profile',
          data: const {'gender': 'notAGender'},
          updatedAt: now.add(const Duration(hours: 1)),
        ),
      );

    await phone.sync.sync('u1');

    expect(phone.profiles.load('u1').displayName, 'Sam');
  });

  test('pulls resume from the cursor', () async {
    final phone = await device();
    await phone.profiles.save('u1', const UserProfile(displayName: 'Sam'));
    await phone.sync.sync('u1');
    await phone.sync.sync('u1'); // reads back its own upload once
    final read = remote.pulledDocs;

    await phone.sync.sync('u1');

    expect(remote.pulledDocs, read, reason: 'no change, nothing read');
  });
}
