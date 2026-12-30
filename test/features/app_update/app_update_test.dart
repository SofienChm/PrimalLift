import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/app_update/data/remote_app_update_repository.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('compareVersions', () {
    test('orders by each number, not as text', () {
      expect(compareVersions('1.10.0', '1.9.0'), greaterThan(0));
      expect(compareVersions('1.2.0', '1.2.1'), lessThan(0));
      expect(compareVersions('2.0.0', '1.99.99'), greaterThan(0));
    });

    test('missing parts count as 0, build numbers are ignored', () {
      expect(compareVersions('1.2', '1.2.0'), 0);
      expect(compareVersions('1.2.0+40', '1.2.0+3'), 0);
    });

    test('a malformed value gives null', () {
      expect(compareVersions('', '1.0.0'), isNull);
      expect(compareVersions('v1.2', '1.0.0'), isNull);
      expect(compareVersions('1.x.0', '1.0.0'), isNull);
      expect(compareVersions('1..0', '1.0.0'), isNull);
    });
  });

  group('updateToShow', () {
    const latest = AvailableUpdate(version: '1.3.0');

    test('a newer release not shown yet is announced', () {
      expect(
        updateToShow(installed: '1.2.0', latest: latest, shown: null),
        latest,
      );
      expect(
        updateToShow(installed: '1.2.0', latest: latest, shown: '1.2.5'),
        latest,
      );
    });

    test('same, older, or already shown: nothing', () {
      expect(
        updateToShow(installed: '1.3.0', latest: latest, shown: null),
        isNull,
      );
      expect(
        updateToShow(installed: '1.4.0', latest: latest, shown: null),
        isNull,
      );
      expect(
        updateToShow(installed: '1.2.0', latest: latest, shown: '1.3.0'),
        isNull,
      );
    });

    test('no release or a malformed version: nothing', () {
      expect(
        updateToShow(installed: '1.2.0', latest: null, shown: null),
        isNull,
      );
      expect(
        updateToShow(
          installed: '1.2.0',
          latest: const AvailableUpdate(version: 'latest'),
          shown: null,
        ),
        isNull,
      );
    });
  });

  test('notesFor falls back to English, then to nothing', () {
    const update = AvailableUpdate(
      version: '1.3.0',
      notes: {'en': ' New charts \n', 'fr': ''},
    );
    expect(update.notesFor('en'), 'New charts');
    expect(update.notesFor('fr'), '');
    expect(update.notesFor('de'), 'New charts');
    expect(const AvailableUpdate(version: '1').notesFor('fr'), '');
  });

  group('RemoteAppUpdateRepository', () {
    Future<RemoteAppUpdateRepository> make(
      Future<Map<String, String>> Function() readRemote,
    ) async {
      SharedPreferences.setMockInitialValues({});
      return RemoteAppUpdateRepository(
        await SharedPreferences.getInstance(),
        readRemote: readRemote,
        readInstalled: () async => '1.2.0',
      );
    }

    test('maps the Remote Config values', () async {
      final repository = await make(
        () async => {
          UpdateConfigKeys.latestVersion: ' 1.3.0 ',
          UpdateConfigKeys.notesEn: 'Charts',
          UpdateConfigKeys.notesFr: 'Graphiques',
        },
      );
      final update = await repository.latestRelease();
      expect(update?.version, '1.3.0');
      expect(update?.notes, {'en': 'Charts', 'fr': 'Graphiques'});
      expect(await repository.installedVersion(), '1.2.0');
    });

    test('empty version or a failed fetch: no release', () async {
      expect(
        await (await make(() async => {})).latestRelease(),
        isNull,
      );
      expect(
        await (await make(() => throw Exception('offline'))).latestRelease(),
        isNull,
      );
    });

    test('remembers the shown version', () async {
      final repository = await make(() async => {});
      expect(repository.shownVersion(), isNull);
      await repository.markShown('1.3.0');
      expect(repository.shownVersion(), '1.3.0');
    });
  });
}
