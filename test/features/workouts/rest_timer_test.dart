import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/rest_timer.dart';

final _t0 = DateTime.utc(2026, 12, 9, 10);

DateTime _at(int seconds) => _t0.add(Duration(seconds: seconds));

void main() {
  test('counts down from the start and ends at the planned instant', () {
    final timer = RestTimer.start(_t0, const Duration(seconds: 90));

    expect(timer.endsAt, _at(90));
    expect(timer.remaining(_at(30)), const Duration(seconds: 60));
    expect(timer.progress(_at(45)), closeTo(0.5, 1e-9));
    expect(timer.isOver(_at(89)), isFalse);
    expect(timer.isOver(_at(90)), isTrue);
    expect(timer.remaining(_at(200)), Duration.zero);
    expect(timer.progress(_at(200)), 0);
  });

  test('+15 s extends the end and the total', () {
    final timer = RestTimer.start(
      _t0,
      const Duration(seconds: 90),
    ).adjust(RestTimer.step, _at(30));

    expect(timer.endsAt, _at(105));
    expect(timer.total, const Duration(seconds: 105));
    expect(timer.remaining(_at(30)), const Duration(seconds: 75));
  });

  test('−15 s never goes before now', () {
    final timer = RestTimer.start(
      _t0,
      const Duration(seconds: 90),
    ).adjust(-RestTimer.step, _at(80));

    expect(timer.endsAt, _at(80));
    expect(timer.isOver(_at(80)), isTrue);
    expect(timer.progress(_at(80)), 0);
  });

  test('+15 s after the end restarts a 15 s rest; −15 s does nothing', () {
    final over = RestTimer.start(_t0, const Duration(seconds: 30));

    final restarted = over.adjust(RestTimer.step, _at(60));
    expect(restarted.endsAt, _at(75));
    expect(restarted.total, RestTimer.step);

    expect(identical(over.adjust(-RestTimer.step, _at(60)), over), isTrue);
  });

  test('settings range is 30 s to 5 min by 15 s', () {
    final steps =
        (RestTimer.maxDuration - RestTimer.minDuration).inSeconds ~/
        RestTimer.step.inSeconds;
    expect(steps, 18);
  });
}
