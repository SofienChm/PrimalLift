import 'package:primallift/app/router.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';
import 'package:primallift/features/routines/domain/share_code.dart';

/// The router's top-level redirect: loading, welcome and sign-in until the
/// user is in the app, then program links.
///
/// A program link (`/p/<code>`) opened before the user is in the app (the
/// session still loading, welcome, sign-in) is kept and opened as soon as
/// they are, so a cold start from a link or a new user signing up first
/// still lands on the program.
class AppRedirect {
  String? _pendingLinkCode;

  /// Where to go instead of [uri] ([path] being its matched location), or
  /// null to stay.
  String? call({
    required Uri uri,
    required String path,
    required bool authLoading,
    required bool splashDone,
    required AuthUser? user,
  }) {
    final linkCode = shareCodeFromLink(uri);
    if (linkCode != null) _pendingLinkCode = linkCode;

    // Wait for Firebase to restore a saved session before choosing between
    // the welcome screen and the app, so a signed-in user never sees welcome.
    if (authLoading) {
      return path == AppRoutes.loading ? null : AppRoutes.loading;
    }
    // Let the launch animation finish before leaving the loading screen.
    if (path == AppRoutes.loading && !splashDone) return null;

    final isEntry =
        path == AppRoutes.loading ||
        path == AppRoutes.welcome ||
        path == AppRoutes.signIn ||
        path == AppRoutes.signUp;
    if (user == null) {
      if (path == AppRoutes.loading) return AppRoutes.welcome;
      return isEntry ? null : AppRoutes.welcome;
    }
    // A guest may open sign-up to upgrade their account.
    if (user.isAnonymous && path == AppRoutes.signUp) return null;

    final code = _pendingLinkCode;
    if (code != null) {
      _pendingLinkCode = null;
      return '${AppRoutes.library}/shared-program/$code';
    }
    // An invalid program link lands on Home.
    if (isEntry || path.startsWith('/$programLinkSegment/')) {
      return AppRoutes.home;
    }
    return null;
  }
}
