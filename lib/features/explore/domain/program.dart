/// Training programs a user can follow from the Explore tab.
///
/// Programs are read-only content shipped with the app, like the exercise
/// library. Display names and descriptions live in the l10n files, keyed by
/// [ProgramKind] and [ProgramDayKind].
library;

/// The programs offered. Declaration order is the display order.
enum ProgramKind { amateur, fullBody, upperLower, pushPullLegs }

/// The kinds of training day used by the programs.
enum ProgramDayKind {
  amateurA,
  amateurB,
  fullBodyA,
  fullBodyB,
  upper,
  lower,
  push,
  pull,
  legs,
}

/// Who a program is designed for.
enum ProgramLevel { beginner, intermediate }

/// What a target counts: repetitions, or seconds held (e.g. a plank).
enum TargetUnit { reps, seconds }

/// One exercise of a training day, with its target sets and range.
class ProgramExercise {
  const ProgramExercise(
    this.exerciseId, {
    required this.sets,
    required this.min,
    required this.max,
    this.unit = TargetUnit.reps,
  }) : assert(min <= max, 'min must not exceed max');

  /// Id of an exercise of the library.
  final String exerciseId;
  final int sets;

  /// Lower and upper bound of the target, in [unit]. Equal for a fixed target.
  final int min;
  final int max;
  final TargetUnit unit;
}

/// One training day of a program.
class ProgramDay {
  const ProgramDay({required this.kind, required this.exercises});

  final ProgramDayKind kind;
  final List<ProgramExercise> exercises;
}

/// A weekly training program.
class Program {
  const Program({
    required this.kind,
    required this.level,
    required this.days,
    required this.weekSchedule,
  });

  final ProgramKind kind;
  final ProgramLevel level;

  /// The distinct training days, in the order they are first trained.
  final List<ProgramDay> days;

  /// Monday to Sunday (7 entries): the day trained, or null for a rest day.
  final List<ProgramDayKind?> weekSchedule;

  String get id => kind.name;

  /// Training sessions per week.
  int get daysPerWeek => weekSchedule.whereType<ProgramDayKind>().length;

  /// Distinct exercises across all training days.
  int get exerciseCount =>
      days.expand((d) => d.exercises).map((e) => e.exerciseId).toSet().length;

  /// The training day of [kind], or null when the program does not use it.
  ProgramDay? day(ProgramDayKind kind) =>
      days.where((d) => d.kind == kind).firstOrNull;

  /// The target of [exerciseId]: from the session planned on [date] when it
  /// has the exercise, else from its first day. Null when not in the program.
  ProgramExercise? targetFor(String exerciseId, DateTime date) {
    bool matches(ProgramExercise e) => e.exerciseId == exerciseId;
    return sessionOn(date)?.exercises.where(matches).firstOrNull ??
        days.expand((d) => d.exercises).where(matches).firstOrNull;
  }

  /// The session planned on [date], or null on a rest day.
  ProgramDay? sessionOn(DateTime date) {
    final kind = weekSchedule[date.weekday - 1];
    return kind == null ? null : day(kind);
  }

  /// The first session strictly after [date], with its date (local midnight).
  /// Null only when the schedule has no training day.
  ({DateTime date, ProgramDay day})? nextSessionAfter(DateTime date) {
    for (var i = 1; i <= 7; i++) {
      // Calendar fields, not Durations, so DST never shifts a day.
      final next = DateTime(date.year, date.month, date.day + i);
      final session = sessionOn(next);
      if (session != null) return (date: next, day: session);
    }
    return null;
  }
}
