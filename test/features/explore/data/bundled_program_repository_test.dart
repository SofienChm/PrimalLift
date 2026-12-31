import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:primallift/features/exercises/data/bundled_exercise_repository.dart';
import 'package:primallift/features/explore/data/bundled_program_repository.dart';
import 'package:primallift/features/explore/domain/program.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const programs = BundledProgramRepository();

  test('offers full body, upper/lower and push pull legs in order', () {
    expect(programs.getAll().map((p) => p.kind), ProgramKind.values);
  });

  test('every exercise exists in the bundled library', () async {
    final library = await BundledExerciseRepository(rootBundle).getAll();
    final ids = library.map((e) => e.id).toSet();

    for (final program in programs.getAll()) {
      for (final day in program.days) {
        for (final item in day.exercises) {
          expect(ids, contains(item.exerciseId), reason: program.id);
        }
      }
    }
  });

  test('schedules only days the program defines, and each of them', () {
    for (final program in programs.getAll()) {
      expect(program.weekSchedule, hasLength(7), reason: program.id);
      final scheduled = program.weekSchedule.whereType<ProgramDayKind>();
      expect(
        scheduled.toSet(),
        program.days.map((d) => d.kind).toSet(),
        reason: program.id,
      );
    }
  });

  test('training frequency matches each program', () {
    final byKind = {for (final p in programs.getAll()) p.kind: p.daysPerWeek};
    expect(byKind, {
      ProgramKind.amateur: 3,
      ProgramKind.fullBody: 3,
      ProgramKind.upperLower: 4,
      ProgramKind.pushPullLegs: 6,
    });
  });
}
