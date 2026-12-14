import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/theme/app_theme.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/onboarding/presentation/welcome_screen.dart';
import 'package:primallift/l10n/app_localizations.dart';

import '../auth/fake_auth_repository.dart';

Widget _wrap(Locale locale, FakeAuthRepository repo) => ProviderScope(
  overrides: [authRepositoryProvider.overrideWithValue(repo)],
  child: MaterialApp(
    theme: AppTheme.dark,
    locale: locale,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: const WelcomeScreen(),
  ),
);

void main() {
  testWidgets('shows English actions', (tester) async {
    await tester.pumpWidget(_wrap(const Locale('en'), FakeAuthRepository()));
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Continue as guest'), findsOneWidget);
  });

  testWidgets('shows French actions', (tester) async {
    await tester.pumpWidget(_wrap(const Locale('fr'), FakeAuthRepository()));
    expect(find.text('Commencer'), findsOneWidget);
    expect(find.text('Continuer en invité'), findsOneWidget);
  });

  testWidgets('guest button starts a guest session', (tester) async {
    final repo = FakeAuthRepository();
    await tester.pumpWidget(_wrap(const Locale('en'), repo));

    await tester.tap(find.text('Continue as guest'));
    await tester.pump();

    expect(repo.currentUser?.isAnonymous, isTrue);
  });
}
