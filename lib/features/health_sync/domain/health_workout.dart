import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

/// A training day as written to Apple Health or Health Connect: one
/// strength workout per local day, replaced (not duplicated) when the day
/// changes, thanks to [syncId] and an increasing [version].
class HealthWorkout {
  const HealthWorkout({
    required this.day,
    required this.start,
    required this.end,
    required this.version,
  });

  /// Local midnight of the training day.
  final DateTime day;
  final DateTime start;
  final DateTime end;

  /// Greater on every rewrite of the same day.
  final int version;

  String get syncId => healthSyncId(day);
}

/// Stable id of a day's workout in the health app.
String healthSyncId(DateTime day) =>
    'primallift-${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}-'
    '${day.day.toString().padLeft(2, '0')}';

/// What was last written for a day, kept on the device.
class TrackedHealthDay {
  const TrackedHealthDay({
    required this.day,
    required this.start,
    required this.signature,
  });

  /// Lenient: anything unreadable means nothing tracked.
  static TrackedHealthDay? fromJson(Object? json) {
    if (json is! Map) return null;
    final day = DateTime.tryParse('${json['day']}');
    final start = DateTime.tryParse('${json['start']}');
    final signature = json['signature'];
    if (day == null || start == null || signature is! String) return null;
    return TrackedHealthDay(
      day: DateTime(day.year, day.month, day.day),
      start: start,
      signature: signature,
    );
  }

  final DateTime day;

  /// When the day's workout started: the first save seen that day.
  final DateTime start;

  /// [healthSignature] of the sets written.
  final String signature;

  Map<String, Object> toJson() => {
    'day': day.toIso8601String(),
    'start': start.toUtc().toIso8601String(),
    'signature': signature,
  };
}

/// Changes whenever the day's sets change (sets are replaced on save).
/// Empty when there is no set.
String healthSignature(List<WorkoutSet> sets) {
  final parts = [
    for (final s in sets) '${s.id}:${s.reps}:${s.weightKg}',
  ]..sort();
  return parts.join('|');
}

/// What to do in the health app after today's sets changed.
sealed class HealthPlan {
  const HealthPlan(this.next);

  /// What to remember once done; null forgets the day.
  final TrackedHealthDay? next;
}

class WriteHealthWorkout extends HealthPlan {
  const WriteHealthWorkout(this.workout, TrackedHealthDay next) : super(next);

  final HealthWorkout workout;
}

class DeleteHealthWorkout extends HealthPlan {
  const DeleteHealthWorkout(this.day) : super(null);

  final DateTime day;
}

/// Shortest workout written: the first save gets this much before it.
const minHealthWorkout = Duration(minutes: 1);

/// Plans the health app update for today's sets ([signature], see
/// [healthSignature]). The app does not time workouts, so a day's workout
/// runs from the first save seen that day (minus [minHealthWorkout]) to the
/// latest one. Returns null when nothing changed. Only today is written:
/// a past day logged later has no real time.
HealthPlan? planHealthSync({
  required TrackedHealthDay? tracked,
  required String signature,
  required DateTime now,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final previous = tracked != null && tracked.day == today ? tracked : null;
  if (signature.isEmpty) {
    return previous == null ? null : DeleteHealthWorkout(today);
  }
  if (previous?.signature == signature) return null;
  final start = previous?.start ?? now.subtract(minHealthWorkout);
  return WriteHealthWorkout(
    HealthWorkout(
      day: today,
      start: start,
      end: now,
      version: now.millisecondsSinceEpoch,
    ),
    TrackedHealthDay(day: today, start: start, signature: signature),
  );
}

/// Whether the device can save workouts to a health app.
enum HealthAvailability {
  available,

  /// Android: Health Connect must be installed or updated first.
  needsInstall,

  /// Not offered on this device (or not enabled in this build).
  unsupported,
}

/// Apple Health (HealthKit) or Health Connect.
abstract interface class HealthGateway {
  Future<HealthAvailability> availability();

  /// Asks to write workouts. True when allowed (on iOS, when HealthKit
  /// handled the request: it never tells whether writing was allowed).
  Future<bool> requestPermission();

  /// Android: opens the store page of Health Connect.
  Future<void> openInstall();

  /// True when the health app saved it.
  Future<bool> writeWorkout(HealthWorkout workout, {required String title});

  /// Removes this app's workouts of [day].
  Future<bool> deleteWorkouts(DateTime day);

  /// Asks to read active calories and steps. True when allowed (on iOS,
  /// when HealthKit handled the request: it never tells whether reading
  /// was allowed, and then reads return nothing).
  Future<bool> requestReadPermission();

  /// Active calories and steps recorded from [start] to [end].
  Future<HealthDayData> readActivity(DateTime start, DateTime end);
}

/// Device-only state of health sync.
abstract interface class HealthSyncRepository {
  bool get enabled;
  Future<void> setEnabled({required bool enabled});

  TrackedHealthDay? get tracked;
  Future<void> setTracked(TrackedHealthDay? day);

  /// Whether today's calories are read from the health app.
  bool get caloriesEnabled;
  Future<void> setCaloriesEnabled({required bool enabled});
}
