import 'dart:async';

import 'package:primallift/features/auth/domain/auth_failure.dart';
import 'package:primallift/features/auth/domain/auth_repository.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({AuthUser? initial}) : _user = initial;

  final _controller = StreamController<AuthUser?>.broadcast();
  AuthUser? _user;

  /// When set, the next action throws this failure.
  AuthFailureCode? failNextWith;

  @override
  AuthUser? get currentUser => _user;

  @override
  Stream<AuthUser?> authStateChanges() async* {
    yield _user;
    yield* _controller.stream;
  }

  void _emit(AuthUser? user) {
    _user = user;
    _controller.add(user);
  }

  void _maybeFail() {
    final code = failNextWith;
    if (code != null) {
      failNextWith = null;
      throw AuthFailure(code);
    }
  }

  @override
  Future<void> signInAsGuest() async {
    _maybeFail();
    _emit(const AuthUser(uid: 'guest-1', isAnonymous: true));
  }

  @override
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    _maybeFail();
    // Keeps the uid when upgrading a guest.
    _emit(
      AuthUser(
        uid: _user?.uid ?? 'user-1',
        isAnonymous: false,
        email: email,
      ),
    );
  }

  @override
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    _maybeFail();
    _emit(AuthUser(uid: 'user-1', isAnonymous: false, email: email));
  }

  @override
  Future<void> sendPasswordReset(String email) async => _maybeFail();

  @override
  Future<void> signOut() async => _emit(null);

  /// Passwords confirmed through [reauthenticateWithPassword].
  final List<String> reauthPasswords = [];
  int deleteCalls = 0;

  @override
  Future<void> reauthenticateWithPassword(String password) async {
    _maybeFail();
    reauthPasswords.add(password);
  }

  @override
  Future<void> deleteAccount() async {
    deleteCalls++;
    _maybeFail();
    _emit(null);
  }
}
