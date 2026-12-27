import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/health_sync/domain/health_workout.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

final _today = DateTime(2026, 12, 30);
final _now = DateTime(2026, 12, 30, 18, 40);

WorkoutSet _set(String id, {int reps = 8, double kg = 40}) => WorkoutSet(
  id: id,
  exerciseId: 'bench',
  day: _today,
  setIndex: 1,
  weightKg: kg,
  reps: reps,
);

void main() {
  group('healthSignature', () {
    test('empty without sets, same for the same sets in any order', () {
      expect(healthSignature(const []), isEmpty);
      expect(
        healthSignature([_set('a'), _set('b')]),
        healthSignature([_set('b'), _set('a')]),
      );
    });

    test('changes with reps or weight', () {
      final base = healthSignature([_set('a')]);
      expect(healthSignature([_set('a', reps: 9)]), isNot(base));
      expect(healthSignature([_set('a', kg: 42.5)]), isNot(base));
    });
  });

  group('planHealthSync', () {
    test('nothing logged, nothing tracked: nothing to do', () {
      expect(planHealthSync(tracked: null, signature: '', now: _now), isNull);
    });

    test('first save of the day: a short workout ending now', () {
      final plan = planHealthSync(tracked: null, signature: 's1', now: _now);
      expect(plan, isA<WriteHealthWorkout>());
      final workout = (plan! as WriteHealthWorkout).workout;
      expect(workout.day, _today);
      expect(workout.start, _now.subtract(minHealthWorkout));
      expect(workout.end, _now);
      expect(workout.syncId, 'primallift-2026-12-30');
      expect(plan.next?.signature, 's1');
      expect(plan.next?.start, workout.start);
    });

    test('later save: same start, new end, greater version', () {
      final first = planHealthSync(tracked: null, signature: 's1', now: _now)!;
      final later = _now.add(const Duration(minutes: 45));
      final plan =
          planHealthSync(
                tracked: first.next,
                signature: 's2',
                now: later,
              )!
              as WriteHealthWorkout;
      expect(plan.workout.start, first.next!.start);
      expect(plan.workout.end, later);
      expect(
        plan.workout.version,
        greaterThan((first as WriteHealthWorkout).workout.version),
      );
    });

    test('same sets as written: nothing to do', () {
      final first = planHealthSync(tracked: null, signature: 's1', now: _now)!;
      expect(
        planHealthSync(tracked: first.next, signature: 's1', now: _now),
        isNull,
      );
    });

    test("every set of today removed: delete today's workout", () {
      final first = planHealthSync(tracked: null, signature: 's1', now: _now)!;
      final plan = planHealthSync(
        tracked: first.next,
        signature: '',
        now: _now,
      );
      expect(plan, isA<DeleteHealthWorkout>());
      expect((plan! as DeleteHealthWorkout).day, _today);
      expect(plan.next, isNull);
    });

    test("yesterday's tracking is ignored: a new day starts fresh", () {
      final yesterday = TrackedHealthDay(
        day: DateTime(2026, 12, 29),
        start: DateTime(2026, 12, 29, 7),
        signature: 's1',
      );
      final plan =
          planHealthSync(
                tracked: yesterday,
                signature: 's1',
                now: _now,
              )!
              as WriteHealthWorkout;
      expect(plan.workout.day, _today);
      expect(plan.workout.start, _now.subtract(minHealthWorkout));
      expect(
        planHealthSync(tracked: yesterday, signature: '', now: _now),
        isNull,
      );
    });
  });

  group('TrackedHealthDay', () {
    test('round-trips through JSON', () {
      final day = TrackedHealthDay(
        day: _today,
        start: DateTime.utc(2026, 12, 30, 17),
        signature: 'a:8:40.0',
      );
      final back = TrackedHealthDay.fromJson(day.toJson())!;
      expect(back.day, _today);
      expect(back.start, day.start);
      expect(back.signature, day.signature);
    });

    test('unreadable data means nothing tracked', () {
      expect(TrackedHealthDay.fromJson(null), isNull);
      expect(TrackedHealthDay.fromJson('x'), isNull);
      expect(TrackedHealthDay.fromJson({'day': 'nope'}), isNull);
    });
  });
}
