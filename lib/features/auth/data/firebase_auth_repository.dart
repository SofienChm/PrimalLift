import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/domain/auth_repository.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';

class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository(this._auth);

  final fb.FirebaseAuth _auth;

  @override
  Stream<AuthUser?> authStateChanges() => _auth.userChanges().map(_map);

  @override
  AuthUser? get currentUser => _map(_auth.currentUser);

  @override
  Future<void> signInAsGuest() => _guard(_auth.signInAnonymously);

  @override
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) {
    return _guard(() async {
      final user = _auth.currentUser;
      if (user != null && user.isAnonymous) {
        // Keep the same uid so the guest's local data stays valid.
        final credential = fb.EmailAuthProvider.credential(
          email: email,
          password: password,
        );
        await user.linkWithCredential(credential);
        // Refresh so listeners see the non-anonymous user.
        await user.reload();
        return;
      }
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    });
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _guard(
      () => _auth.signInWithEmailAndPassword(email: email, password: password),
    );
  }

  @override
  Future<void> sendPasswordReset(String email) {
    return _guard(() => _auth.sendPasswordResetEmail(email: email));
  }

  @override
  Future<void> signOut() => _guard(_auth.signOut);

  AuthUser? _map(fb.User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      isAnonymous: user.isAnonymous,
      email: user.email,
      displayName: user.displayName,
    );
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on fb.FirebaseAuthException catch (e) {
      throw AuthFailure(_codeFor(e.code));
    }
  }

  AuthFailureCode _codeFor(String code) => switch (code) {
    'invalid-email' => AuthFailureCode.invalidEmail,
    'user-not-found' ||
    'wrong-password' ||
    'invalid-credential' => AuthFailureCode.wrongCredentials,
    'email-already-in-use' ||
    'credential-already-in-use' => AuthFailureCode.emailInUse,
    'weak-password' => AuthFailureCode.weakPassword,
    'network-request-failed' => AuthFailureCode.network,
    'too-many-requests' => AuthFailureCode.tooManyRequests,
    'requires-recent-login' => AuthFailureCode.requiresRecentLogin,
    _ => AuthFailureCode.unknown,
  };
}
