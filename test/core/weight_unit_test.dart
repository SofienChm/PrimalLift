import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/core/units/weight_unit.dart';

void main() {
  test('kg is the identity unit', () {
    expect(WeightUnit.kg.fromKg(80), 80);
    expect(WeightUnit.kg.toKg(80), 80);
  });

  test('converts between kg and lb', () {
    expect(WeightUnit.lb.fromKg(100), closeTo(220.46, 0.01));
    expect(WeightUnit.lb.toKg(220.46), closeTo(100, 0.01));
  });

  test('round trip keeps the stored kg value', () {
    const kg = 82.5;
    expect(WeightUnit.lb.toKg(WeightUnit.lb.fromKg(kg)), closeTo(kg, 1e-9));
  });

  test('formatNumber trims trailing zeros', () {
    expect(formatNumber(80), '80');
    expect(formatNumber(80.04), '80');
    expect(formatNumber(80.5), '80.5');
    expect(formatNumber(80.46), '80.5');
  });
}
