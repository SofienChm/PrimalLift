import 'package:primallift/features/workouts/domain/calorie_estimate.dart';

/// One record read from the health app: active calories (kcal) or steps.
class HealthSample {
  const HealthSample({
    required this.value,
    required this.start,
    required this.end,
    required this.sourceId,
    this.deviceModel,
  });

  final double value;
  final DateTime start;
  final DateTime end;

  /// App that wrote it (package name or bundle id).
  final String sourceId;

  /// Device that recorded it, such as `Watch` or `Pixel Watch 2`; null when
  /// the writing app gave none.
  final String? deviceModel;
}

/// A day's records from the health app.
class HealthDayData {
  const HealthDayData({this.activeKcal = const [], this.steps = const []});

  final List<HealthSample> activeKcal;
  final List<HealthSample> steps;
}

/// Where the day's calories come from.
enum CaloriesSource {
  /// A watch or fitness band counted the whole day, workout included.
  watch,

  /// The phone's activity outside the workout + the workout estimate.
  phoneAndEstimate,

  /// Only the workout estimate.
  estimate,
}

/// Active calories of a day (base metabolism excluded).
class DayCalories {
  const DayCalories({required this.kcal, required this.source});

  final int kcal;
  final CaloriesSource source;
}

/// Calories per step and per kilogram of body weight, used when the phone
/// counts steps but no calories (about 35 kcal per 1,000 steps at 70 kg).
const kcalPerStepPerKg = 0.0005;

/// Apps whose data comes from a wearable even when they report no device.
const _wearableApps = [
  'fitbit',
  'garmin',
  'polar',
  'whoop',
  'oura',
  'suunto',
  'coros',
  'withings',
  'amazfit',
  'zepp',
];

/// This app's own ids (all flavors): its records are never counted, so
/// nothing it writes can come back twice.
const _ownApp = 'com.primallift.app';

bool _isWearable(HealthSample s) {
  final model = s.deviceModel?.toLowerCase() ?? '';
  if (model.contains('watch') || model.contains('band')) return true;
  final source = s.sourceId.toLowerCase();
  return _wearableApps.any(source.contains);
}

/// Several apps often record the same activity (the phone's own app and a
/// fitness app, for example), so adding them would count it twice. Each
/// app's records are summed and the app with the highest total wins.
double _bestSourceTotal(
  Iterable<HealthSample> samples, [
  double Function(HealthSample)? valueOf,
]) {
  final totals = <String, double>{};
  for (final s in samples) {
    totals[s.sourceId] = (totals[s.sourceId] ?? 0) + (valueOf ?? _value)(s);
  }
  return totals.values.fold(0, (best, t) => t > best ? t : best);
}

double _value(HealthSample s) => s.value;

/// [sample]'s value outside [from]–[to], spread evenly over its duration.
double _outside(HealthSample sample, DateTime? from, DateTime? to) {
  if (from == null || to == null) return sample.value;
  final total = sample.end.difference(sample.start).inMicroseconds;
  if (total <= 0) {
    final inside = !sample.start.isBefore(from) && sample.start.isBefore(to);
    return inside ? 0 : sample.value;
  }
  final start = sample.start.isAfter(from) ? sample.start : from;
  final end = sample.end.isBefore(to) ? sample.end : to;
  final overlap = end.isAfter(start) ? end.difference(start).inMicroseconds : 0;
  return sample.value * (1 - overlap / total);
}

/// Mixes the health app's records ([health], null when not read) with the
/// workout [estimate] of the same day:
/// 1. a wearable recorded calories: only its count, which already includes
///    the workout;
/// 2. otherwise the phone's calories (or its steps × [kcalPerStepPerKg] ×
///    [bodyWeightKg]) outside the workout, plus the estimate;
/// 3. otherwise the estimate alone.
/// Null when there is nothing to show.
DayCalories? combineDayCalories({
  required HealthDayData? health,
  required WorkoutEstimate? estimate,
  required double? bodyWeightKg,
}) {
  bool counted(HealthSample s) => !s.sourceId.startsWith(_ownApp);
  final energy = health?.activeKcal.where(counted).toList() ?? const [];
  final steps = health?.steps.where(counted).toList() ?? const [];

  final watch = _bestSourceTotal(energy.where(_isWearable));
  if (watch > 0) {
    return DayCalories(kcal: watch.round(), source: CaloriesSource.watch);
  }

  final from = estimate?.start;
  final to = estimate?.end;
  double outside(HealthSample s) => _outside(s, from, to);
  final phoneEnergy = energy.where((s) => !_isWearable(s));
  var phone = _bestSourceTotal(phoneEnergy, outside);
  if (phoneEnergy.isEmpty && bodyWeightKg != null && bodyWeightKg > 0) {
    phone = _bestSourceTotal(steps, outside) * kcalPerStepPerKg * bodyWeightKg;
  }
  final workout = estimate?.kcal ?? 0;
  if (phone > 0) {
    return DayCalories(
      kcal: (phone + workout).round(),
      source: CaloriesSource.phoneAndEstimate,
    );
  }
  if (estimate == null) return null;
  return DayCalories(kcal: workout.round(), source: CaloriesSource.estimate);
}
