import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/domain/program_repository.dart';

/// Two programs: full body (Mon A, Wed B, Fri A) and push pull legs.
class FakeProgramRepository implements ProgramRepository {
  @override
  List<Program> getAll() => const [
    Program(
      kind: ProgramKind.fullBody,
      level: ProgramLevel.beginner,
      weekSchedule: [
        ProgramDayKind.fullBodyA,
        null,
        ProgramDayKind.fullBodyB,
        null,
        ProgramDayKind.fullBodyA,
        null,
        null,
      ],
      days: [
        ProgramDay(
          kind: ProgramDayKind.fullBodyA,
          exercises: [
            ProgramExercise('bench', sets: 3, min: 8, max: 12),
            ProgramExercise(
              'pushup',
              sets: 3,
              min: 30,
              max: 30,
              unit: TargetUnit.seconds,
            ),
          ],
        ),
        ProgramDay(
          kind: ProgramDayKind.fullBodyB,
          exercises: [ProgramExercise('row', sets: 2, min: 10, max: 10)],
        ),
      ],
    ),
    Program(
      kind: ProgramKind.pushPullLegs,
      level: ProgramLevel.intermediate,
      weekSchedule: [
        ProgramDayKind.push,
        ProgramDayKind.pull,
        ProgramDayKind.legs,
        ProgramDayKind.push,
        ProgramDayKind.pull,
        ProgramDayKind.legs,
        null,
      ],
      days: [
        ProgramDay(kind: ProgramDayKind.push, exercises: []),
        ProgramDay(kind: ProgramDayKind.pull, exercises: []),
        ProgramDay(kind: ProgramDayKind.legs, exercises: []),
      ],
    ),
  ];
}
