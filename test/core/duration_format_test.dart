import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/time/duration_format.dart';

void main() {
  test('formats minutes and padded seconds', () {
    expect(formatMinSec(const Duration(seconds: 90)), '1:30');
    expect(formatMinSec(const Duration(seconds: 5)), '0:05');
    expect(formatMinSec(const Duration(minutes: 5)), '5:00');
  });

  test('rounds partial seconds up and clamps negatives to zero', () {
    expect(formatMinSec(const Duration(milliseconds: 200)), '0:01');
    expect(formatMinSec(const Duration(milliseconds: 59001)), '1:00');
    expect(formatMinSec(Duration.zero), '0:00');
    expect(formatMinSec(const Duration(seconds: -3)), '0:00');
  });
}
