import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/app/sync.dart';
import 'package:primallift/features/auth/domain/auth_user.dart';

void main() {
  test('only account users are synced', () {
    expect(syncUserId(null), isNull);
    expect(syncUserId(const AuthUser(uid: 'g', isAnonymous: true)), isNull);
    expect(syncUserId(const AuthUser(uid: 'u', isAnonymous: false)), 'u');
  });
}
