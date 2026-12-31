import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/app_redirect.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';

const _account = AuthUser(uid: 'u1', isAnonymous: false);
const _guest = AuthUser(uid: 'g1', isAnonymous: true);

extension on AppRedirect {
  String? go(
    String location, {
    AuthUser? user,
    bool authLoading = false,
    bool splashDone = true,
  }) => call(
    uri: Uri.parse(location),
    path: Uri.parse(location).path,
    authLoading: authLoading,
    splashDone: splashDone,
    user: user,
  );
}

void main() {
  group('Entry', () {
    test('waits on loading while the session is restored', () {
      final redirect = AppRedirect();
      expect(redirect.go('/home', authLoading: true), '/loading');
      expect(redirect.go('/loading', authLoading: true), isNull);
      expect(redirect.go('/loading', splashDone: false), isNull);
    });

    test('signed out goes to welcome, signed in to home', () {
      final redirect = AppRedirect();
      expect(redirect.go('/loading'), '/');
      expect(redirect.go('/library'), '/');
      expect(redirect.go('/sign-in'), isNull);
      expect(redirect.go('/', user: _account), '/home');
      expect(redirect.go('/library', user: _account), isNull);
    });

    test('a guest may open sign-up to upgrade', () {
      final redirect = AppRedirect();
      expect(redirect.go('/sign-up', user: _guest), isNull);
      expect(redirect.go('/sign-up', user: _account), '/home');
    });
  });

  group('Program links', () {
    test('signed in: opens the preview above the Library', () {
      final redirect = AppRedirect();
      expect(
        redirect.go('/p/k7q2xm', user: _account),
        '/library/shared-program/K7Q2XM',
      );
      // Opened once: going back to Home afterwards stays there.
      expect(redirect.go('/home', user: _account), isNull);
    });

    test('cold start: kept through loading, opened after', () {
      final redirect = AppRedirect();
      expect(redirect.go('/p/K7Q2XM', authLoading: true), '/loading');
      expect(redirect.go('/loading', splashDone: false), isNull);
      expect(
        redirect.go('/loading', user: _account),
        '/library/shared-program/K7Q2XM',
      );
    });

    test('signed out: kept through welcome and sign-up', () {
      final redirect = AppRedirect();
      expect(redirect.go('/p/K7Q2XM'), '/');
      expect(redirect.go('/sign-up'), isNull);
      expect(
        redirect.go('/sign-up', user: _account),
        '/library/shared-program/K7Q2XM',
      );
    });

    test('a guest upgrading finishes sign-up first', () {
      final redirect = AppRedirect();
      expect(redirect.go('/p/K7Q2XM', user: _guest), contains('K7Q2XM'));
      redirect.go('/p/ABCDEF', authLoading: true);
      expect(redirect.go('/sign-up', user: _guest), isNull);
      expect(redirect.go('/home', user: _guest), contains('ABCDEF'));
    });

    test('the page\'s "Open in PrimalLift" address works too', () {
      final redirect = AppRedirect();
      expect(
        redirect.call(
          uri: Uri.parse('primallift://open/p/K7Q2XM'),
          path: '/p/K7Q2XM',
          authLoading: false,
          splashDone: true,
          user: _account,
        ),
        '/library/shared-program/K7Q2XM',
      );
    });

    test('an invalid link lands on Home', () {
      final redirect = AppRedirect();
      expect(redirect.go('/p/NOPE', user: _account), '/home');
    });
  });
}
