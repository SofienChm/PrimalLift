import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/custom_program.dart';
import 'package:primallift/features/routines/domain/custom_program_draft.dart';
import 'package:primallift/features/routines/domain/routine.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

/// One routine inside a shared program: a frozen copy, without ids.
class SharedRoutine {
  const SharedRoutine({required this.name, required this.exercises});

  final String name;
  final List<ProgramExercise> exercises;
}

/// A frozen copy of a custom program, published under a share code so other
/// people can add it to their own library. Holds no workout history and no
/// account data, only what the sharer chose to show ([sharerName]).
class SharedProgram {
  const SharedProgram({
    required this.code,
    required this.name,
    required this.routines,
    this.sharerName,
  });

  /// Copies [program] with its live routines found in [routines].
  factory SharedProgram.snapshot({
    required String code,
    required CustomProgram program,
    required List<Routine> routines,
    String? sharerName,
  }) {
    final name = sharerName?.trim() ?? '';
    return SharedProgram(
      code: code,
      name: program.name,
      sharerName: name.isEmpty
          ? null
          : name.substring(0, name.length.clamp(0, maxSharerNameLength)),
      routines: [
        for (final r in program.routinesFrom(routines))
          SharedRoutine(name: r.name, exercises: r.exercises),
      ],
    );
  }

  final String code;
  final String name;

  /// Name shown to the people who open the code; null shows none.
  final String? sharerName;
  final List<SharedRoutine> routines;

  /// Longest sharer name kept (the cloud rules check it too).
  static const maxSharerNameLength = 40;

  /// Whether it can be published: same limits as a custom program and its
  /// routines.
  bool get isValid =>
      name.trim().isNotEmpty &&
      name.length <= CustomProgramDraft.maxNameLength &&
      routines.isNotEmpty &&
      routines.length <= CustomProgramDraft.maxRoutines &&
      routines.every(
        (r) =>
            r.name.trim().isNotEmpty &&
            r.name.length <= RoutineDraft.maxNameLength &&
            r.exercises.isNotEmpty &&
            r.exercises.length <= RoutineDraft.maxExercises,
      );

  /// Same text for the same content (name and routines, not the code or
  /// the sharer), to tell whether a program changed since it was shared.
  String get fingerprint => [
    name,
    for (final r in routines) ...[
      '#${r.name}',
      for (final e in r.exercises)
        '${e.exerciseId}:${e.sets}:${e.min}:${e.max}:${e.unit.name}',
    ],
  ].join('|');

  /// Routines to create in the receiver's library, in order.
  /// Kept within the editor's limits, in case the copy came from another
  /// app version.
  List<RoutineDraft> routineDrafts() => [
    for (final r in routines)
      RoutineDraft(
        exercises: _unique(
          r.exercises,
        ).take(RoutineDraft.maxExercises).toList(),
      ).rename(r.name),
  ];

  static Iterable<ProgramExercise> _unique(List<ProgramExercise> all) {
    final seen = <String>{};
    return all.where((e) => seen.add(e.exerciseId));
  }

  /// The program to create once its routines have [routineIds].
  CustomProgramDraft programDraft(List<String> routineIds) =>
      const CustomProgramDraft().rename(name).addAll(routineIds);
}

/// Published share codes, in the cloud.
abstract interface class SharedProgramRepository {
  /// Publishes [program] under its code for [ownerId]. Throws
  /// [ShareCodeTakenException] when the code is already used.
  Future<void> publish(String ownerId, SharedProgram program);

  /// The program shared under [code]; null when there is none.
  Future<SharedProgram?> fetch(String code);

  /// Stops sharing [code] (only its owner may).
  Future<void> delete(String code);
}

/// The random code picked is already used: pick another one.
class ShareCodeTakenException implements Exception {
  const ShareCodeTakenException();
}
