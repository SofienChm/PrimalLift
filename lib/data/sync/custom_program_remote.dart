/// A custom program as stored in the cloud. Mirrors the local row, without
/// the local-only sync flag.
class RemoteCustomProgram {
  const RemoteCustomProgram({
    required this.id,
    required this.userId,
    required this.name,
    required this.routineIds,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });

  final String id;
  final String userId;
  final String name;

  /// Ids of the user's routines, in display order.
  final List<String> routineIds;
  final DateTime createdAt;

  /// Client time of the last change; decides conflicts (last write wins).
  final DateTime updatedAt;
  final DateTime? deletedAt;
}

/// One page of custom program changes read from the cloud.
class CustomProgramPage {
  const CustomProgramPage(this.programs, this.cursor);

  final List<RemoteCustomProgram> programs;

  /// Position after the last program of this page; null when it is empty.
  final String? cursor;
}

/// Cloud copy of a user's custom programs.
abstract interface class CustomProgramRemote {
  /// Writes [programs] (creates or overwrites by id). All or nothing.
  Future<void> push(String uid, List<RemoteCustomProgram> programs);

  /// Programs that changed in the cloud after [cursor] (from the start when
  /// null), oldest change first, at most [limit].
  Future<CustomProgramPage> pull(
    String uid, {
    required int limit,
    String? cursor,
  });
}
