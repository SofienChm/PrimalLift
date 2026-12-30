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
}
