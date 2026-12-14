import 'package:freezed_annotation/freezed_annotation.dart';

part 'active_program.freezed.dart';
part 'active_program.g.dart';

/// The program a user follows, and since when.
@freezed
abstract class ActiveProgram with _$ActiveProgram {
  const factory ActiveProgram({
    required String programId,

    /// Local calendar day the program was started, at midnight.
    required DateTime startedOn,
  }) = _ActiveProgram;

  factory ActiveProgram.fromJson(Map<String, dynamic> json) =>
      _$ActiveProgramFromJson(json);
}

/// Stores the program each user follows.
abstract interface class ActiveProgramRepository {
  /// The program [userId] follows, or null.
  ActiveProgram? load(String userId);

  /// Sets the program [userId] follows; null stops following one.
  Future<void> save(String userId, ActiveProgram? program);
}
