import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/explore/domain/program_repository.dart';

/// Programs shipped with the app. Every exercise id must exist in the
/// bundled exercise library (checked by a test).
class BundledProgramRepository implements ProgramRepository {
  const BundledProgramRepository();

  @override
  List<Program> getAll() => bundledPrograms;
}

const ({int min, int max}) _reps8to12 = (min: 8, max: 12);
const ({int min, int max}) _reps10to12 = (min: 10, max: 12);
const ({int min, int max}) _reps10to15 = (min: 10, max: 15);

ProgramExercise _ex(
  String id, {
  int sets = 3,
  ({int min, int max}) range = _reps8to12,
}) => ProgramExercise(id, sets: sets, min: range.min, max: range.max);

ProgramExercise _hold(String id, int seconds) => ProgramExercise(
  id,
  sets: 3,
  min: seconds,
  max: seconds,
  unit: TargetUnit.seconds,
);

const ProgramDayKind _a = ProgramDayKind.amateurA;
const ProgramDayKind _b = ProgramDayKind.amateurB;
const ProgramDayKind _f = ProgramDayKind.fullBodyA;
const ProgramDayKind _g = ProgramDayKind.fullBodyB;
const ProgramDayKind _u = ProgramDayKind.upper;
const ProgramDayKind _l = ProgramDayKind.lower;
const ProgramDayKind _pu = ProgramDayKind.push;
const ProgramDayKind _pl = ProgramDayKind.pull;
const ProgramDayKind _lg = ProgramDayKind.legs;

final List<Program> bundledPrograms = [
  // Amateur: the very first program (Home > Amateur). Mostly machines, which
  // guide the movement, and one moderate range. Draft awaiting the owner's
  // approval (2026-12-31).
  Program(
    kind: ProgramKind.amateur,
    level: ProgramLevel.beginner,
    weekSchedule: const [_a, null, _b, null, _a, null, null],
    days: [
      ProgramDay(
        kind: _a,
        exercises: [
          _ex('leg-press', range: _reps10to12),
          _ex('machine-chest-press', range: _reps10to12),
          _ex('lat-pulldown', range: _reps10to12),
          _ex('glute-bridge', range: _reps10to12),
          _hold('plank', 20),
        ],
      ),
      ProgramDay(
        kind: _b,
        exercises: [
          _ex('leg-extension', range: _reps10to12),
          _ex('lying-leg-curl', range: _reps10to12),
          _ex('seated-cable-row', range: _reps10to12),
          _ex('dumbbell-shoulder-press', range: _reps10to12),
          _ex('dead-bug', range: _reps10to12),
        ],
      ),
    ],
  ),
  Program(
    kind: ProgramKind.fullBody,
    level: ProgramLevel.beginner,
    weekSchedule: const [_f, null, _g, null, _f, null, null],
    days: [
      ProgramDay(
        kind: _f,
        exercises: [
          _ex('goblet-squat'),
          _ex('bench-press'),
          _ex('seated-cable-row'),
          _ex('dumbbell-shoulder-press'),
          _hold('plank', 30),
        ],
      ),
      ProgramDay(
        kind: _g,
        exercises: [
          _ex('leg-press'),
          _ex('incline-dumbbell-press'),
          _ex('lat-pulldown'),
          _ex('romanian-deadlift'),
          _ex('crunch', range: _reps10to15),
        ],
      ),
    ],
  ),
  Program(
    kind: ProgramKind.upperLower,
    level: ProgramLevel.beginner,
    weekSchedule: const [_u, _l, null, _u, _l, null, null],
    days: [
      ProgramDay(
        kind: _u,
        exercises: [
          _ex('bench-press'),
          _ex('lat-pulldown'),
          _ex('dumbbell-shoulder-press'),
          _ex('seated-cable-row'),
          _ex('dumbbell-curl', range: _reps10to15),
          _ex('triceps-pushdown', range: _reps10to15),
        ],
      ),
      ProgramDay(
        kind: _l,
        exercises: [
          _ex('goblet-squat'),
          _ex('romanian-deadlift'),
          _ex('leg-press', range: _reps10to15),
          _ex('lying-leg-curl', range: _reps10to15),
          _ex('standing-calf-raise', range: _reps10to15),
          _hold('plank', 30),
        ],
      ),
    ],
  ),
  Program(
    kind: ProgramKind.pushPullLegs,
    level: ProgramLevel.intermediate,
    weekSchedule: const [_pu, _pl, _lg, _pu, _pl, _lg, null],
    days: [
      ProgramDay(
        kind: _pu,
        exercises: [
          _ex('bench-press'),
          _ex('incline-dumbbell-press'),
          _ex('dumbbell-shoulder-press'),
          _ex('lateral-raise', range: _reps10to15),
          _ex('triceps-pushdown', range: _reps10to15),
        ],
      ),
      ProgramDay(
        kind: _pl,
        exercises: [
          _ex('lat-pulldown'),
          _ex('seated-cable-row'),
          _ex('dumbbell-curl', range: _reps10to15),
          _ex('hammer-curl', range: _reps10to15),
          _hold('farmers-walk', 30),
        ],
      ),
      ProgramDay(
        kind: _lg,
        exercises: [
          _ex('goblet-squat'),
          _ex('romanian-deadlift'),
          _ex('leg-extension', range: _reps10to15),
          _ex('hip-thrust'),
          _ex('seated-calf-raise', range: _reps10to15),
        ],
      ),
    ],
  ),
];
