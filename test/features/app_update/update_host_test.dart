import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/core/constants/store_links.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/app_update/domain/app_update.dart';
import 'package:primallift/features/app_update/presentation/app_update_providers.dart';
import 'package:primallift/features/app_update/presentation/update_host.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../../helpers/fake_analytics.dart';

class _FakeUpdateRepository implements AppUpdateRepository {
  _FakeUpdateRepository({this.latest, this.shown, this.fails = false});

  final AvailableUpdate? latest;
  String? shown;
  final bool fails;

  @override
  Future<String> installedVersion() async => '1.2.0';

  @override
  Future<AvailableUpdate?> latestRelease() async {
    if (fails) throw Exception('offline');
    return latest;
  }

  @override
  String? shownVersion() => shown;

  @override
  Future<void> markShown(String version) async => shown = version;
}

const _release = AvailableUpdate(
  version: '1.3.0',
  notes: {'en': 'Progress charts', 'fr': 'Graphiques de progression'},
);

Future<List<Uri>> _pump(
  WidgetTester tester,
  _FakeUpdateRepository repository, {
  Locale locale = const Locale('en'),
  FakeAnalytics? analytics,
}) async {
  final opened = <Uri>[];
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appUpdateRepositoryProvider.overrideWithValue(repository),
        analyticsProvider.overrideWithValue(analytics ?? FakeAnalytics()),
        storeOpenerProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ],
      child: MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: const UpdateHost(child: Scaffold(body: Text('Home'))),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return opened;
}

void main() {
  testWidgets('announces a newer release once, Later closes it', (
    tester,
  ) async {
    final repository = _FakeUpdateRepository(latest: _release);
    final analytics = FakeAnalytics();
    final opened = await _pump(tester, repository, analytics: analytics);

    expect(find.text('A new version is available'), findsOneWidget);
    expect(find.text('Version 1.3.0 is ready to install.'), findsOneWidget);
    expect(find.text("What's new"), findsOneWidget);
    expect(find.text('Progress charts'), findsOneWidget);
    expect(repository.shown, '1.3.0');

    await tester.tap(find.text('Later'));
    await tester.pumpAndSettle();
    expect(find.text('A new version is available'), findsNothing);
    expect(opened, isEmpty);
    expect(analytics.events, [
      'update_popup_shown {version: 1.3.0}',
      'update_popup_later {version: 1.3.0}',
    ]);

    // Coming back to the app does not show it again.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('A new version is available'), findsNothing);
  });

  testWidgets('Update opens the store page', (tester) async {
    final analytics = FakeAnalytics();
    final opened = await _pump(
      tester,
      _FakeUpdateRepository(latest: _release),
      analytics: analytics,
    );

    await tester.tap(find.text('Update'));
    await tester.pumpAndSettle();
    expect(opened, [StoreLinks.current]);
    expect(analytics.events.last, 'update_popup_update {version: 1.3.0}');
    expect(find.text('A new version is available'), findsNothing);
  });

  testWidgets('French texts and notes', (tester) async {
    await _pump(
      tester,
      _FakeUpdateRepository(latest: _release),
      locale: const Locale('fr'),
    );

    expect(find.text('Une nouvelle version est disponible'), findsOneWidget);
    expect(find.text('Nouveautés'), findsOneWidget);
    expect(find.text('Graphiques de progression'), findsOneWidget);
    expect(find.text('Plus tard'), findsOneWidget);
    expect(find.text('Mettre à jour'), findsOneWidget);
  });

  testWidgets('no notes: no "What\'s new" heading', (tester) async {
    await _pump(
      tester,
      _FakeUpdateRepository(latest: const AvailableUpdate(version: '1.3.0')),
    );

    expect(find.text('A new version is available'), findsOneWidget);
    expect(find.text("What's new"), findsNothing);
  });

  testWidgets('already shown, up to date or offline: no popup', (
    tester,
  ) async {
    for (final repository in [
      _FakeUpdateRepository(latest: _release, shown: '1.3.0'),
      _FakeUpdateRepository(latest: const AvailableUpdate(version: '1.2.0')),
      _FakeUpdateRepository(fails: true),
    ]) {
      await _pump(tester, repository);
      expect(find.text('Home'), findsOneWidget);
      expect(find.byType(AppDialog), findsNothing);
    }
  });
}
