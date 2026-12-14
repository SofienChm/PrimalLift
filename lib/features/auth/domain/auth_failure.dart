enum AuthFailureCode {
  invalidEmail,
  wrongCredentials,
  emailInUse,
  weakPassword,
  network,
  tooManyRequests,
  requiresRecentLogin,
  cancelled,
  unknown,
}

/// Typed error thrown by the auth repository. The UI maps `code` to a message.
class AuthFailure implements Exception {
  const AuthFailure(this.code);

  final AuthFailureCode code;

  @override
  String toString() => 'AuthFailure($code)';
}
