import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

/// A workout the user built: a name and an ordered list of exercises, each
/// with a target like the programs' ones (sets × rep range, or seconds).
/// Not scheduled: the user opens it whenever they want to train it.
class Routine {
  const Routine({
    required this.id,
    required this.name,
    required this.exercises,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;

  /// In the order the user arranged them.
  final List<ProgramExercise> exercises;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// The target of [exerciseId] in this routine; null when not in it.
  ProgramExercise? targetFor(String exerciseId) =>
      exercises.where((e) => e.exerciseId == exerciseId).firstOrNull;
}

/// The user's routines, stored on the device (source of truth) and synced.
abstract interface class RoutineRepository {
  /// Live routines of [userId], oldest first so positions stay stable.
  Stream<List<Routine>> watchAll(String userId);

  /// One routine; null when unknown or deleted.
  Stream<Routine?> watch(String userId, String id);

  /// Creates the routine (when [draft] has no id) or replaces it. Returns
  /// its id.
  Future<String> save(String userId, RoutineDraft draft);

  /// Soft-deletes the routine, so the deletion reaches other devices.
  Future<void> delete(String userId, String id);
}
