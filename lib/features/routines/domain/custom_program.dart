import 'package:primallift/features/routines/domain/custom_program_draft.dart';
import 'package:primallift/features/routines/domain/routine.dart';

/// A program the user built: a name and an ordered group of their own
/// routines (e.g. Day A, Day B, Day C). It refers to the routines by id, so
/// editing a routine changes every program that uses it. Not scheduled.
class CustomProgram {
  const CustomProgram({
    required this.id,
    required this.name,
    required this.routineIds,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String name;

  /// In the order the user arranged them. May name routines deleted since:
  /// read them through [routinesFrom].
  final List<String> routineIds;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// This program's routines found in [routines], in the program's order.
  /// Ids of deleted or unknown routines are skipped.
  List<Routine> routinesFrom(List<Routine> routines) {
    final byId = {for (final r in routines) r.id: r};
    return [
      for (final id in routineIds) ?byId[id],
    ];
  }
}

/// The user's custom programs, stored on the device (source of truth) and
/// synced.
abstract interface class CustomProgramRepository {
  /// Live programs of [userId], oldest first so positions stay stable.
  Stream<List<CustomProgram>> watchAll(String userId);

  /// One program; null when unknown or deleted.
  Stream<CustomProgram?> watch(String userId, String id);

  /// Creates the program (when [draft] has no id) or replaces it. Returns
  /// its id.
  Future<String> save(String userId, CustomProgramDraft draft);

  /// Soft-deletes the program (not its routines), so the deletion reaches
  /// other devices.
  Future<void> delete(String userId, String id);
}
