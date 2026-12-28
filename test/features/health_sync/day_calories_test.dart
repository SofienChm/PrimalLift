import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/health_sync/domain/day_calories.dart';
import 'package:primallift/features/workouts/domain/calorie_estimate.dart';

DateTime _at(int hour, [int minute = 0]) =>
    DateTime(2026, 12, 28, hour, minute);

HealthSample _sample(
  double value,
  int fromHour,
  int toHour, {
  String source = 'com.sec.android.app.shealth',
  String? model,
}) => HealthSample(
  value: value,
  start: _at(fromHour),
  end: _at(toHour),
  sourceId: source,
  deviceModel: model,
);

/// A 300 kcal workout from 10:00 to 11:00.
final _workout = WorkoutEstimate(
  duration: const Duration(hours: 1),
  kcal: 300,
  end: _at(11),
);

void main() {
  group('watch', () {
    test('its count wins and already includes the workout', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [
            _sample(250, 8, 12, source: 'com.apple.health', model: 'Watch'),
            _sample(150, 12, 16, source: 'com.apple.health', model: 'Watch'),
            _sample(90, 8, 16, source: 'com.apple.health', model: 'iPhone'),
          ],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.source, CaloriesSource.watch);
      expect(result.kcal, 400);
    });

    test('a fitness band app counts as a watch without a device model', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [_sample(320, 8, 16, source: 'com.fitbit.FitbitMobile')],
        ),
        estimate: null,
        bodyWeightKg: null,
      )!;
      expect(result.source, CaloriesSource.watch);
      expect(result.kcal, 320);
    });

    test('two watch apps for the same day: the larger, not the sum', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [
            _sample(300, 8, 16, model: 'Galaxy Watch6'),
            _sample(280, 8, 16, source: 'com.garmin.android.apps.connect'),
          ],
        ),
        estimate: null,
        bodyWeightKg: 70,
      )!;
      expect(result.kcal, 300);
    });
  });

  group('phone + estimate', () {
    test('phone calories outside the workout are added to it', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [
            // Half of it during the workout (10:00 to 11:00): 50 kept.
            _sample(100, 9, 11),
            _sample(60, 12, 13),
          ],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.source, CaloriesSource.phoneAndEstimate);
      expect(result.kcal, 50 + 60 + 300);
    });

    test('two phone apps recording the same walk are not added up', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [
            _sample(110, 12, 13),
            _sample(90, 12, 13, source: 'com.google.android.apps.fitness'),
          ],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.kcal, 110 + 300);
    });

    test('steps only: converted with the body weight', () {
      final result = combineDayCalories(
        health: HealthDayData(
          steps: [
            _sample(10000, 12, 18),
            // During the workout: not counted.
            _sample(400, 10, 11),
          ],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.source, CaloriesSource.phoneAndEstimate);
      // 10,000 × 0.0005 × 70 = 350.
      expect(result.kcal, 350 + 300);
    });

    test('a record at an instant inside the workout is left out', () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [
            HealthSample(
              value: 40,
              start: _at(10, 30),
              end: _at(10, 30),
              sourceId: 'phone',
            ),
            _sample(20, 12, 13, source: 'phone'),
          ],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.kcal, 20 + 300);
    });

    test('no workout window: phone calories are all counted', () {
      const estimate = WorkoutEstimate(
        duration: Duration(hours: 1),
        kcal: 300,
        end: null,
      );
      final result = combineDayCalories(
        health: HealthDayData(activeKcal: [_sample(100, 9, 11)]),
        estimate: estimate,
        bodyWeightKg: 70,
      )!;
      expect(result.kcal, 400);
    });

    test('phone activity without a workout still shows', () {
      final result = combineDayCalories(
        health: HealthDayData(activeKcal: [_sample(120, 8, 12)]),
        estimate: null,
        bodyWeightKg: null,
      )!;
      expect(result.source, CaloriesSource.phoneAndEstimate);
      expect(result.kcal, 120);
    });
  });

  group('estimate only', () {
    test('without health data', () {
      final result = combineDayCalories(
        health: null,
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.source, CaloriesSource.estimate);
      expect(result.kcal, 300);
    });

    test("this app's own records are never read back", () {
      final result = combineDayCalories(
        health: HealthDayData(
          activeKcal: [_sample(300, 10, 11, source: 'com.primallift.app.dev')],
          steps: [_sample(5000, 12, 13, source: 'com.primallift.app')],
        ),
        estimate: _workout,
        bodyWeightKg: 70,
      )!;
      expect(result.source, CaloriesSource.estimate);
      expect(result.kcal, 300);
    });

    test('steps without a body weight cannot be converted', () {
      expect(
        combineDayCalories(
          health: HealthDayData(steps: [_sample(8000, 12, 18)]),
          estimate: null,
          bodyWeightKg: null,
        ),
        isNull,
      );
    });

    test('nothing at all: null', () {
      expect(
        combineDayCalories(
          health: const HealthDayData(),
          estimate: null,
          bodyWeightKg: 70,
        ),
        isNull,
      );
    });
  });
}
