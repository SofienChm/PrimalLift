import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/routines/domain/share_code.dart';

void main() {
  test('codes have 6 characters of the alphabet', () {
    final random = Random(1);
    for (var i = 0; i < 200; i++) {
      final code = generateShareCode(random);
      expect(code, hasLength(shareCodeLength));
      expect(code, matches(RegExp(r'^[2-9A-HJ-NP-Z]{6}$')));
      expect(normalizeShareCode(code), code);
    }
  });

  test('the alphabet has no look-alike characters', () {
    for (final c in ['0', 'O', '1', 'I']) {
      expect(shareCodeAlphabet.contains(c), isFalse, reason: c);
    }
    expect(shareCodeAlphabet, hasLength(32));
  });

  test('normalizing accepts lower case, spaces and dashes', () {
    expect(normalizeShareCode(' k7q-2xm '), 'K7Q2XM');
    expect(normalizeShareCode('K7Q 2XM'), 'K7Q2XM');
  });

  test('normalizing refuses wrong lengths and characters', () {
    expect(normalizeShareCode(''), isNull);
    expect(normalizeShareCode('K7Q2X'), isNull);
    expect(normalizeShareCode('K7Q2XMM'), isNull);
    expect(normalizeShareCode('K7Q2X0'), isNull, reason: 'zero');
    expect(normalizeShareCode('K7Q2XI'), isNull, reason: 'capital i');
    expect(normalizeShareCode('K7Q2X!'), isNull);
  });

  test('a program link is https://<host>/p/<code>', () {
    expect(
      programLink('primallift-prod.web.app', 'K7Q2XM').toString(),
      'https://primallift-prod.web.app/p/K7Q2XM',
    );
  });

  test('reads the code of a program link path', () {
    expect(shareCodeFromLink(Uri.parse('/p/K7Q2XM')), 'K7Q2XM');
    expect(shareCodeFromLink(Uri.parse('/p/k7q2xm/')), 'K7Q2XM');
    expect(
      shareCodeFromLink(Uri.parse('https://primallift-prod.web.app/p/K7Q2XM')),
      'K7Q2XM',
    );
  });

  test('other paths are not program links', () {
    expect(shareCodeFromLink(Uri.parse('/p/K7Q2X0')), isNull);
    expect(shareCodeFromLink(Uri.parse('/p')), isNull);
    expect(shareCodeFromLink(Uri.parse('/p/K7Q2XM/edit')), isNull);
    expect(shareCodeFromLink(Uri.parse('/library/K7Q2XM')), isNull);
    expect(shareCodeFromLink(Uri.parse('/home')), isNull);
  });
}
