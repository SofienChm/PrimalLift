import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/auth/presentation/auth_providers.dart';

/// Runs auth actions and exposes loading/error state to the UI.
/// Errors are AuthFailure instances.
class AuthController extends Notifier<AsyncValue<void>> {
  @override
  AsyncValue<void> build() => const AsyncData(null);

  Future<void> signInAsGuest() =>
      _run(() => ref.read(authRepositoryProvider).signInAsGuest());

  Future<void> signUp(String email, String password) => _run(
    () => ref
        .read(authRepositoryProvider)
        .signUpWithEmail(email: email, password: password),
  );

  Future<void> signIn(String email, String password) => _run(
    () => ref
        .read(authRepositoryProvider)
        .signInWithEmail(email: email, password: password),
  );

  Future<void> sendPasswordReset(String email) =>
      _run(() => ref.read(authRepositoryProvider).sendPasswordReset(email));

  Future<void> signOut() =>
      _run(() => ref.read(authRepositoryProvider).signOut());

  Future<void> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
  }
}

final authControllerProvider =
    NotifierProvider<AuthController, AsyncValue<void>>(AuthController.new);
