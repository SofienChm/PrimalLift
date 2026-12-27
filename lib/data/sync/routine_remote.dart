/// A routine as stored in the cloud. Mirrors the local row, without the
/// local-only sync flag. The exercises stay plain JSON here: their meaning
/// belongs to the routines feature.
class RemoteRoutine {
  const RemoteRoutine({
    required this.id,
    required this.userId,
    required this.name,
    required this.exercises,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String name;

  /// List of `{exerciseId, sets, min, max, unit}` maps, in display order.
  final List<Object?> exercises;
  final DateTime createdAt;

  /// Client time of the last change; decides conflicts (last write wins).
  final DateTime updatedAt;
  final DateTime? deletedAt;
}

/// One page of routine changes read from the cloud.
class RoutinePage {
  const RoutinePage(this.routines, this.cursor);

  final List<RemoteRoutine> routines;

  /// Position after the last routine of this page; null when it is empty.
  final String? cursor;
}

/// Cloud copy of a user's routines.
abstract interface class RoutineRemote {
  /// Writes [routines] (creates or overwrites by id). All or nothing.
  Future<void> push(String uid, List<RemoteRoutine> routines);

  /// Routines that changed in the cloud after [cursor] (from the start when
  /// null), oldest change first, at most [limit].
  Future<RoutinePage> pull(String uid, {required int limit, String? cursor});
}
