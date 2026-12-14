import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/workouts/domain/day_summary.dart';
import 'package:primallift/features/workouts/domain/pr_detector.dart';
import 'package:primallift/features/workouts/domain/workout_set.dart';

final _fri = DateTime(2026, 12, 4);
final _mon = DateTime(2026, 12, 7);
final _wed = DateTime(2026, 12, 9);
final _thu = DateTime(2026, 12, 10);

var _ids = 0;

WorkoutSet _set(
  DateTime day,
  double weightKg,
  int reps, {
  String exercise = 'bench',
  int index = 1,
}) => WorkoutSet(
  id: '${_ids++}',
  exerciseId: exercise,
  day: day,
  setIndex: index,
  weightKg: weightKg,
  reps: reps,
);

ExerciseDayLine _line(DaySummary s, String id) =>
    s.exercises.singleWhere((e) => e.exerciseId == id);

void main() {
  test('empty day', () {
    final summary = DaySummary.from(const [], _wed);
    expect(summary.isEmpty, isTrue);
    expect(summary.setCount, 0);
    expect(summary.volumeKg, 0);
    expect(summary.prs, isEmpty);
  });

  test('totals only count the day; later days are ignored', () {
    final summary = DaySummary.from([
      _set(_mon, 50, 10),
      _set(_wed, 60, 8),
      _set(_wed, 60, 6, index: 2),
      _set(_wed, 100, 5, exercise: 'squat'),
      _set(_thu, 200, 1),
    ], _wed);

    expect(summary.exercises, hasLength(2));
    expect(summary.setCount, 3);
    expect(summary.reps, 19);
    expect(summary.volumeKg, 60 * 8 + 60 * 6 + 100 * 5);
    expect(_line(summary, 'bench').sets.map((s) => s.setIndex), [1, 2]);
  });

  test('compares volume with the latest earlier session only', () {
    final summary = DaySummary.from([
      _set(_fri, 10, 1), // older session, ignored
      _set(_mon, 50, 10), // 500
      _set(_wed, 55, 10), // 550
    ], _wed);

    final line = _line(summary, 'bench');
    expect(line.previous!.single.day, _mon);
    expect(line.trend, Trend.up);
    expect(line.changePercent, 10);
  });

  test('down, same and first time', () {
    final summary = DaySummary.from([
      _set(_mon, 60, 10),
      _set(_wed, 60, 8),
      _set(_mon, 80, 5, exercise: 'squat'),
      _set(_wed, 80, 5, exercise: 'squat'),
      _set(_wed, 20, 12, exercise: 'curl'),
    ], _wed);

    expect(_line(summary, 'bench').trend, Trend.down);
    expect(_line(summary, 'bench').changePercent, -20);
    expect(_line(summary, 'squat').trend, Trend.same);
    expect(_line(summary, 'squat').changePercent, 0);
    expect(_line(summary, 'curl').trend, Trend.firstTime);
    expect(_line(summary, 'curl').changePercent, isNull);
  });

  test('bodyweight exercises compare total reps', () {
    final summary = DaySummary.from([
      _set(_mon, 0, 10, exercise: 'pushup'),
      _set(_wed, 0, 12, exercise: 'pushup'),
      _set(_wed, 0, 10, exercise: 'pushup', index: 2),
    ], _wed);

    final line = _line(summary, 'pushup');
    expect(line.volumeKg, 0);
    expect(line.reps, 22);
    expect(line.trend, Trend.up);
    expect(line.changePercent, 120);
  });

  test('adding weight after bodyweight sessions is an increase', () {
    final summary = DaySummary.from([
      _set(_mon, 0, 10, exercise: 'dip'),
      _set(_wed, 10, 8, exercise: 'dip'),
    ], _wed);

    final line = _line(summary, 'dip');
    expect(line.trend, Trend.up);
    expect(line.changePercent, isNull);
  });

  test("includes the day's personal records", () {
    final summary = DaySummary.from([
      _set(_mon, 60, 8),
      _set(_wed, 65, 5),
    ], _wed);

    expect(summary.prs.single.type, PrType.weight);
  });
}
