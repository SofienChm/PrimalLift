import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/settings/data/local_settings_repository.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/settings_prefs.dart';
import '../auth/fake_auth_repository.dart';

Future<SharedPreferences> _pumpApp(
  WidgetTester tester, [
  Map<String, Object> prefsValues = const {},
]) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.localesTestValue = const [Locale('en', 'US')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const PrimalLiftApp(),
    ),
  );
  await tester.pumpAndSettle();
  return prefs;
}

void main() {
  testWidgets('first launch asks for the language before welcome', (
    tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Choose your language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Français'), findsOneWidget);
    expect(find.text('Italiano'), findsOneWidget);
    expect(find.text('Get started'), findsNothing);
  });

  testWidgets('the screen previews the language being picked', (
    tester,
  ) async {
    await _pumpApp(tester);

    await tester.tap(find.text('Français'));
    await tester.pumpAndSettle();
    expect(find.text('Choisis ta langue'), findsOneWidget);

    await tester.tap(find.text('Italiano'));
    await tester.pumpAndSettle();
    expect(find.text('Scegli la tua lingua'), findsOneWidget);
    expect(find.text('Continua'), findsOneWidget);
  });

  testWidgets('continuing saves the language and opens welcome in it', (
    tester,
  ) async {
    final prefs = await _pumpApp(tester);

    await tester.tap(find.text('Italiano'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continua'));
    await tester.pumpAndSettle();

    expect(find.text('Inizia'), findsOneWidget);
    expect(find.text('Scegli la tua lingua'), findsNothing);
    expect(LocalSettingsRepository(prefs).load().languageCode, 'it');
  });

  testWidgets('the language screen is not shown again', (tester) async {
    await _pumpApp(tester, languageChosenPrefs);

    expect(find.text('Choose your language'), findsNothing);
    expect(find.text('Get started'), findsOneWidget);
  });
}
