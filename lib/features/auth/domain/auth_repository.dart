import 'package:primallift/features/auth/domain/auth_user.dart';

abstract interface class AuthRepository {
  /// Emits the current user, or null when signed out.
  Stream<AuthUser?> authStateChanges();

  AuthUser? get currentUser;

  /// Starts a guest session. Guest data stays on the device only.
  Future<void> signInAsGuest();

  /// Creates an account. If the current user is a guest, the guest is
  /// upgraded in place so the uid (and local data) is kept.
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  });

  Future<void> signInWithEmail({
    required String email,
    required String password,
  });

  Future<void> sendPasswordReset(String email);

  Future<void> signOut();
}
