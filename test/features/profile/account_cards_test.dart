import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app.dart';
import 'package:primallift/core/constants/legal_links.dart';
import 'package:primallift/core/widgets/app_dialog.dart';
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';
import 'package:primallift/features/profile/domain/account_actions.dart';
import 'package:primallift/features/profile/presentation/account_providers.dart';
import 'package:primallift/features/profile/presentation/profile_providers.dart';
import 'package:primallift/features/profile/presentation/widgets/account_cards.dart';
import 'package:primallift/features/profile/presentation/you_screen.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/fake_telemetry_gateway.dart';
import '../auth/fake_auth_repository.dart';
import 'fake_profile_photo_store.dart';

class _FakeAccountActions implements AccountActions {
  final List<String?> deletes = [];
  int exports = 0;
  Exception? failWith;

  @override
  Future<void> deleteAccount({String? password}) async {
    deletes.add(password);
    final error = failWith;
    if (error != null) throw error;
  }

  @override
  Future<void> exportData() async {
    exports++;
    final error = failWith;
    if (error != null) throw error;
  }
}

Future<void> _pumpYouTab(
  WidgetTester tester, {
  required AuthUser user,
  required _FakeAccountActions actions,
  List<Uri>? opened,
  bool linkOpens = true,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        telemetryGatewayProvider.overrideWithValue(FakeTelemetryGateway()),
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(initial: user),
        ),
        profilePhotoStoreProvider.overrideWithValue(FakeProfilePhotoStore()),
        accountActionsProvider.overrideWithValue(actions),
        linkOpenerProvider.overrideWithValue((uri) async {
          opened?.add(uri);
          return linkOpens;
        }),
      ],
      child: const PrimalLiftApp(),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('You'));
  await tester.pumpAndSettle();
}

Future<void> _tapTile(WidgetTester tester, String title) async {
  // Rows far down are not built yet, and rows just below the screen are
  // built but hidden: scroll the You list until it exists, then show it.
  await tester.scrollUntilVisible(
    find.text(title),
    300,
    scrollable: find
        .descendant(
          of: find.byType(YouScreen),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.ensureVisible(find.text(title));
  await tester.pumpAndSettle();
  await tester.tap(find.text(title));
  await tester.pumpAndSettle();
}

const _account = AuthUser(uid: 'u1', isAnonymous: false, email: 'a@b.c');
const _guest = AuthUser(uid: 'g1', isAnonymous: true);

void main() {
  testWidgets('export runs the export and reports a failure', (tester) async {
    final actions = _FakeAccountActions();
    await _pumpYouTab(tester, user: _account, actions: actions);

    await _tapTile(tester, 'Export my data');
    expect(actions.exports, 1);
    expect(find.byType(SnackBar), findsNothing);

    actions.failWith = Exception('disk full');
    await _tapTile(tester, 'Export my data');
    expect(
      find.text("Couldn't export your data. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('legal links open their page, or say they could not', (
    tester,
  ) async {
    final opened = <Uri>[];
    await _pumpYouTab(
      tester,
      user: _account,
      actions: _FakeAccountActions(),
      opened: opened,
    );

    await _tapTile(tester, 'Privacy policy');
    await _tapTile(tester, 'Terms of use');
    expect(opened, [LegalLinks.privacyPolicy, LegalLinks.terms]);
  });

  testWidgets('a link that cannot open shows a message', (tester) async {
    await _pumpYouTab(
      tester,
      user: _account,
      actions: _FakeAccountActions(),
      linkOpens: false,
    );

    await _tapTile(tester, 'Privacy policy');
    expect(find.text("Couldn't open the page."), findsOneWidget);
  });

  testWidgets('account user must type the password to delete', (tester) async {
    final actions = _FakeAccountActions();
    await _pumpYouTab(tester, user: _account, actions: actions);

    await _tapTile(tester, 'Delete account');
    final delete = find.widgetWithText(FilledButton, 'Delete');
    expect(tester.widget<FilledButton>(delete).onPressed, isNull);

    await tester.enterText(find.byType(TextField), 'secret');
    await tester.pump();
    await tester.tap(delete);
    await tester.pumpAndSettle();

    expect(actions.deletes, ['secret']);
    expect(find.byType(AppDialog), findsNothing);
  });

  testWidgets('a wrong password keeps the dialog open with a message', (
    tester,
  ) async {
    final actions = _FakeAccountActions()
      ..failWith = const AuthFailure(AuthFailureCode.wrongCredentials);
    await _pumpYouTab(tester, user: _account, actions: actions);

    await _tapTile(tester, 'Delete account');
    await tester.enterText(find.byType(TextField), 'nope');
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.byType(AppDialog), findsOneWidget);
    expect(find.textContaining('password'), findsWidgets);
  });

  testWidgets('a guest deletes without a password; cancel does nothing', (
    tester,
  ) async {
    final actions = _FakeAccountActions();
    await _pumpYouTab(tester, user: _guest, actions: actions);

    await _tapTile(tester, 'Delete account');
    expect(find.byType(TextField), findsNothing);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(actions.deletes, isEmpty);

    await _tapTile(tester, 'Delete account');
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(actions.deletes, [null]);
  });
}
