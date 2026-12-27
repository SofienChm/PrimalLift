import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine.dart';

/// A routine being created or edited. Immutable: every edit returns a new
/// draft, so the editor screen only holds the latest one.
class RoutineDraft {
  const RoutineDraft({
    this.id,
    this.name = '',
    this.exercises = const [],
  });

  /// Starts editing [routine].
  RoutineDraft.of(Routine routine)
    : id = routine.id,
      name = routine.name,
      exercises = routine.exercises;

  /// Id of the routine edited; null for a new one.
  final String? id;
  final String name;
  final List<ProgramExercise> exercises;

  /// Longest name kept, in UTF-16 units (the cloud rules check it too).
  static const maxNameLength = 40;

  /// Most exercises in one routine (the cloud rules check it too).
  static const maxExercises = 20;

  /// Target given to an exercise when it is added; the user can change it.
  static ProgramExercise defaultTarget(String exerciseId) =>
      ProgramExercise(exerciseId, sets: 3, min: 8, max: 12);

  bool get isNew => id == null;

  /// The name as saved: trimmed.
  String get cleanName => name.trim();

  bool get canSave => cleanName.isNotEmpty && exercises.isNotEmpty;

  bool get isFull => exercises.length >= maxExercises;

  Set<String> get exerciseIds => {for (final e in exercises) e.exerciseId};

  RoutineDraft rename(String value) => _copy(
    name: value.length > maxNameLength
        ? value.substring(0, maxNameLength)
        : value,
  );

  /// Appends [ids] with the default target, skipping ones already in the
  /// routine and any beyond [maxExercises].
  RoutineDraft addAll(Iterable<String> ids) {
    final next = [...exercises];
    final present = exerciseIds;
    for (final id in ids) {
      if (next.length >= maxExercises) break;
      if (present.add(id)) next.add(defaultTarget(id));
    }
    return _copy(exercises: next);
  }

  RoutineDraft removeAt(int index) =>
      _copy(exercises: [...exercises]..removeAt(index));

  RoutineDraft replaceAt(int index, ProgramExercise target) =>
      _copy(exercises: [...exercises]..[index] = target);

  /// Moves an exercise, with `ReorderableListView`'s indexes: [newIndex] is
  /// counted before the item is taken out of the list.
  RoutineDraft reorder(int oldIndex, int newIndex) {
    final to = newIndex > oldIndex ? newIndex - 1 : newIndex;
    final next = [...exercises];
    next.insert(to, next.removeAt(oldIndex));
    return _copy(exercises: next);
  }

  RoutineDraft _copy({String? name, List<ProgramExercise>? exercises}) =>
      RoutineDraft(
        id: id,
        name: name ?? this.name,
        exercises: exercises ?? this.exercises,
      );
}

/// Bounds of a target the user can set.
abstract final class TargetLimits {
  static const minSets = 1;
  static const maxSets = 10;
  static const minReps = 1;
  static const maxReps = 50;
  static const minSeconds = 5;
  static const maxSeconds = 600;
  static const secondsStep = 5;

  /// Hold given when switching a target to seconds.
  static const defaultSeconds = 30;
}

/// Steps of the target editor. Each keeps the target valid: the rep range
/// never inverts and every value stays within [TargetLimits].
extension TargetEdits on ProgramExercise {
  ProgramExercise withSets(int value) => _target(
    sets: value.clamp(TargetLimits.minSets, TargetLimits.maxSets),
  );

  /// Raising the minimum above the maximum raises the maximum too.
  ProgramExercise withMinReps(int value) {
    final next = value.clamp(TargetLimits.minReps, TargetLimits.maxReps);
    return _target(min: next, max: next > max ? next : max);
  }

  /// Lowering the maximum below the minimum lowers the minimum too.
  ProgramExercise withMaxReps(int value) {
    final next = value.clamp(TargetLimits.minReps, TargetLimits.maxReps);
    return _target(min: next < min ? next : min, max: next);
  }

  /// A hold of [value] seconds, rounded to [TargetLimits.secondsStep].
  ProgramExercise withSeconds(int value) {
    final rounded =
        (value / TargetLimits.secondsStep).round() * TargetLimits.secondsStep;
    final next = rounded.clamp(
      TargetLimits.minSeconds,
      TargetLimits.maxSeconds,
    );
    return _target(min: next, max: next);
  }

  /// Switching resets the range to that unit's default.
  ProgramExercise withUnit(TargetUnit value) {
    if (value == unit) return this;
    final base = RoutineDraft.defaultTarget(exerciseId);
    return switch (value) {
      TargetUnit.reps => _target(unit: value, min: base.min, max: base.max),
      TargetUnit.seconds => _target(
        unit: value,
        min: TargetLimits.defaultSeconds,
        max: TargetLimits.defaultSeconds,
      ),
    };
  }

  ProgramExercise _target({int? sets, int? min, int? max, TargetUnit? unit}) =>
      ProgramExercise(
        exerciseId,
        sets: sets ?? this.sets,
        min: min ?? this.min,
        max: max ?? this.max,
        unit: unit ?? this.unit,
      );
}
