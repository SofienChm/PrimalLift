import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/onboarding/presentation/loading_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_auth_repository.dart';

/// Auth backend that restores the saved session after a delay, like Firebase.
class _SlowRestoreAuth extends FakeAuthRepository {
  _SlowRestoreAuth(this._restored) : super();

  final AuthUser? _restored;
  final _gate = Completer<void>();

  void finishRestore() => _gate.complete();

  @override
  Stream<AuthUser?> authStateChanges() async* {
    await _gate.future;
    yield _restored;
  }
}

Future<void> _pump(WidgetTester tester, _SlowRestoreAuth auth) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(auth),
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const PrimalLiftApp(),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('signed-in user never sees the welcome screen on launch', (
    tester,
  ) async {
    final auth = _SlowRestoreAuth(
      const AuthUser(uid: 'u', isAnonymous: false, email: 'a@b.com'),
    );
    await _pump(tester, auth);

    // Session not restored yet: neither welcome nor the app is shown.
    expect(find.text('Get started'), findsNothing);
    expect(find.text('Home'), findsNothing);

    auth.finishRestore();
    await tester.pumpAndSettle();

    expect(find.text('Get started'), findsNothing);
    expect(find.text('Home'), findsWidgets);
  });

  testWidgets('no saved session goes to the welcome screen', (tester) async {
    final auth = _SlowRestoreAuth(null);
    await _pump(tester, auth);
    expect(find.text('Get started'), findsNothing);

    auth.finishRestore();
    await tester.pumpAndSettle();

    expect(find.text('Get started'), findsOneWidget);
  });

  testWidgets('the launch animation finishes before leaving loading', (
    tester,
  ) async {
    final auth = _SlowRestoreAuth(null);
    await _pump(tester, auth);
    auth.finishRestore();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Session restored, but the arc is still drawing.
    expect(find.byType(LoadingScreen), findsOneWidget);
    expect(find.text('Get started'), findsNothing);

    await tester.pump(LoadingScreen.duration);
    await tester.pumpAndSettle();

    expect(find.text('Get started'), findsOneWidget);
  });
}
