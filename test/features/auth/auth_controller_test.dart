import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/presentation/auth_controller.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';

import '../../helpers/fake_analytics.dart';
import 'fake_auth_repository.dart';

void main() {
  late FakeAuthRepository repo;
  late ProviderContainer container;
  late FakeAnalytics analytics;

  setUp(() {
    repo = FakeAuthRepository();
    analytics = FakeAnalytics();
    container = ProviderContainer(
      overrides: [
        authRepositoryProvider.overrideWithValue(repo),
        analyticsProvider.overrideWithValue(analytics),
      ],
    );
    addTearDown(container.dispose);
  });

  test('guest sign-in creates an anonymous user', () async {
    await container.read(authControllerProvider.notifier).signInAsGuest();

    expect(container.read(authControllerProvider).hasError, isFalse);
    expect(repo.currentUser?.isAnonymous, isTrue);
  });

  test('sign-up on a guest keeps the same uid (upgrade)', () async {
    final controller = container.read(authControllerProvider.notifier);
    await controller.signInAsGuest();
    final guestUid = repo.currentUser!.uid;

    await controller.signUp('a@b.com', 'secret1');

    expect(repo.currentUser?.uid, guestUid);
    expect(repo.currentUser?.isAnonymous, isFalse);
    expect(repo.currentUser?.email, 'a@b.com');
  });

  test('failures surface as AuthFailure in the state', () async {
    repo.failNextWith = AuthFailureCode.wrongCredentials;

    await container
        .read(authControllerProvider.notifier)
        .signIn('a@b.com', 'bad');

    final state = container.read(authControllerProvider);
    expect(state.hasError, isTrue);
    expect(
      (state.error! as AuthFailure).code,
      AuthFailureCode.wrongCredentials,
    );
  });

  test('sign-out clears the user', () async {
    final controller = container.read(authControllerProvider.notifier);
    await controller.signInAsGuest();
    await controller.signOut();

    expect(repo.currentUser, isNull);
  });

  test('reports guest start, upgrade, sign-up and login', () async {
    final controller = container.read(authControllerProvider.notifier);
    await controller.signInAsGuest();
    await controller.signUp('a@b.com', 'secret1');
    await controller.signOut();
    await controller.signUp('c@d.com', 'secret1');
    await controller.signIn('c@d.com', 'secret1');

    expect(analytics.events, [
      'guest_start',
      'guest_upgraded {method: email}',
      'sign_up {method: email}',
      'login {method: email}',
    ]);
  });

  test('a failed action reports nothing', () async {
    repo.failNextWith = AuthFailureCode.wrongCredentials;
    await container
        .read(authControllerProvider.notifier)
        .signIn('a@b.com', 'bad');

    expect(analytics.events, isEmpty);
  });
}
