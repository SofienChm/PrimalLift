import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/core/analytics/analytics.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';

/// Runs auth actions and exposes loading/error state to the UI.
/// Errors are AuthFailure instances.
class AuthController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> signInAsGuest() => _run(
    () => ref.read(authRepositoryProvider).signInAsGuest(),
    onSuccess: const AnalyticsEvent.guestStart(),
  );

  /// A guest signing up keeps their account (linked), so it is reported as
  /// an upgrade, not a new user.
  Future<void> signUp(String email, String password) {
    final wasGuest =
        ref.read(authRepositoryProvider).currentUser?.isAnonymous ?? false;
    return _run(
      () => ref
          .read(authRepositoryProvider)
          .signUpWithEmail(email: email, password: password),
      onSuccess: wasGuest
          ? AnalyticsEvent.guestUpgraded('email')
          : AnalyticsEvent.signUp('email'),
    );
  }

  Future<void> signIn(String email, String password) => _run(
    () => ref
        .read(authRepositoryProvider)
        .signInWithEmail(email: email, password: password),
    onSuccess: AnalyticsEvent.login('email'),
  );

  Future<void> sendPasswordReset(String email) =>
      _run(() => ref.read(authRepositoryProvider).sendPasswordReset(email));

  Future<void> signOut() =>
      _run(() => ref.read(authRepositoryProvider).signOut());

  Future<void> _run(
    Future<void> Function() action, {
    AnalyticsEvent? onSuccess,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
    if (onSuccess != null && !state.hasError) {
      unawaited(ref.read(analyticsProvider).log(onSuccess));
    }
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AsyncValue<void>>(AuthController.new);
