/// A workout set as stored in the cloud. Mirrors the local row, without the
/// local-only sync flag.
class RemoteWorkoutSet {
  const RemoteWorkoutSet({
    required this.id,
    required this.userId,
    required this.exerciseId,
    required this.day,
    required this.setIndex,
    required this.weightKg,
    required this.reps,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String exerciseId;

  /// Local calendar day, `yyyy-MM-dd`.
  final String day;
  final int setIndex;
  final double weightKg;
  final int reps;
  final DateTime createdAt;

  /// Client time of the last change; decides conflicts (last write wins).
  final DateTime updatedAt;
  final DateTime? deletedAt;
}

/// One page of changes read from the cloud.
class PullPage {
  const PullPage(this.sets, this.cursor);

  final List<RemoteWorkoutSet> sets;

  /// Position after the last set of this page; null when the page is empty.
  final String? cursor;
}

/// Cloud copy of a user's workout sets.
abstract interface class WorkoutSetRemote {
  /// Writes [sets] (creates or overwrites by id). All or nothing.
  Future<void> push(String uid, List<RemoteWorkoutSet> sets);

  /// Sets that changed in the cloud after [cursor] (from the start when
  /// null), oldest change first, at most [limit].
  Future<PullPage> pull(String uid, {required int limit, String? cursor});
}
