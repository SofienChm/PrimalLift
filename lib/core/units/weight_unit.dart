/// User-facing weight unit. Storage is always kilograms.
enum WeightUnit {
  kg('kg', 1),
  lb('lb', 2.2046226218);

  const WeightUnit(this.symbol, this._perKg);

  final String symbol;
  final double _perKg;

  /// Converts a stored kilogram value to this unit for display.
  double fromKg(double kg) => kg * _perKg;

  /// Converts a value entered in this unit to kilograms for storage.
  double toKg(double value) => value / _perKg;
}

/// Formats a number with at most one decimal and no trailing ".0".
String formatNumber(double value) {
  final rounded = (value * 10).round() / 10;
  return rounded == rounded.roundToDouble()
      ? rounded.toInt().toString()
      : rounded.toStringAsFixed(1);
}
