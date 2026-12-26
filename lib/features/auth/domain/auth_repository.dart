import 'package:primallift/features/auth/domain/auth_failure.dart';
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

  /// Confirms the signed-in email user's password, as required before
  /// sensitive actions such as deleting the account.
  Future<void> reauthenticateWithPassword(String password);

  /// Deletes the user's cloud data and auth account, then signs out. Fails
  /// with [AuthFailureCode.requiresRecentLogin] when an account user has not
  /// confirmed their password in the last few minutes. Local data is not
  /// touched here.
  Future<void> deleteAccount();
}
