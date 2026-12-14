import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/explore/domain/program.dart';

const ProgramDayKind _a = ProgramDayKind.push;
const ProgramDayKind _b = ProgramDayKind.pull;

const Program _program = Program(
  kind: ProgramKind.pushPullLegs,
  level: ProgramLevel.intermediate,
  weekSchedule: [_a, null, _b, null, _a, null, null],
  days: [
    ProgramDay(
      kind: _a,
      exercises: [
        ProgramExercise('bench', sets: 3, min: 8, max: 12),
        ProgramExercise('press', sets: 3, min: 8, max: 12),
      ],
    ),
    ProgramDay(
      kind: _b,
      exercises: [
        ProgramExercise('row', sets: 3, min: 8, max: 12),
        // Same exercise as on push day: counted once.
        ProgramExercise('bench', sets: 2, min: 10, max: 10),
      ],
    ),
  ],
);

void main() {
  test('id is the kind name', () {
    expect(_program.id, 'pushPullLegs');
  });

  test('daysPerWeek counts the training days of the schedule', () {
    expect(_program.daysPerWeek, 3);
  });

  test('exerciseCount counts distinct exercises', () {
    expect(_program.exerciseCount, 3);
  });

  test('day finds a training day by kind', () {
    expect(_program.day(_b)?.exercises.first.exerciseId, 'row');
    expect(_program.day(ProgramDayKind.legs), isNull);
  });

  group('schedule', () {
    // Wednesday 9 December 2026: _program trains Mon (push), Wed (pull),
    // Fri (push).
    final wednesday = DateTime(2026, 12, 9);

    test('sessionOn returns the planned day, or null on rest days', () {
      expect(_program.sessionOn(wednesday)?.kind, _b);
      expect(_program.sessionOn(DateTime(2026, 12, 10)), isNull);
    });

    test('nextSessionAfter skips rest days and wraps to next week', () {
      final afterWed = _program.nextSessionAfter(wednesday)!;
      expect(afterWed.date, DateTime(2026, 12, 11));
      expect(afterWed.day.kind, _a);

      final afterFri = _program.nextSessionAfter(DateTime(2026, 12, 11))!;
      expect(afterFri.date, DateTime(2026, 12, 14));
    });

    test('nextSessionAfter is null without training days', () {
      const empty = Program(
        kind: ProgramKind.fullBody,
        level: ProgramLevel.beginner,
        weekSchedule: [null, null, null, null, null, null, null],
        days: [],
      );
      expect(empty.nextSessionAfter(wednesday), isNull);
    });
  });

  test("targetFor prefers the day's session, then the first day", () {
    // 7 Dec 2026 is a Monday (push), 8 a rest day, 9 Wednesday (pull).
    expect(_program.targetFor('bench', DateTime(2026, 12, 9))!.sets, 2);
    expect(_program.targetFor('bench', DateTime(2026, 12, 7))!.sets, 3);
    expect(_program.targetFor('bench', DateTime(2026, 12, 8))!.sets, 3);
    expect(_program.targetFor('row', DateTime(2026, 12, 7))!.sets, 3);
    expect(_program.targetFor('squat', DateTime(2026, 12, 7)), isNull);
  });
}
