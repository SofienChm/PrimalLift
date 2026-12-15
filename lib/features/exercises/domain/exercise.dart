import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

part 'exercise.freezed.dart';
part 'exercise.g.dart';

/// An entry of the exercise library. Read-only content, not user data.
@freezed
abstract class Exercise with _$Exercise {
  const factory Exercise({
    required String id,

    /// Display names keyed by language code (`en`, `fr`).
    required Map<String, String> name,
    required MuscleGroup primaryMuscle,

    /// Everything needed to do the exercise; empty for bodyweight only.
    @Default(<Equipment>[]) List<Equipment> equipment,

    /// Bundled picture of the movement; the muscle icon is shown when null.
    String? image,

    /// Bundled looping video tutorial; no play button when null.
    String? video,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}

extension ExerciseX on Exercise {
  /// Name shown everywhere in the app. Always English, whatever the app
  /// language (decided by the product owner): gym exercise names are
  /// commonly known in English. Falls back to the id.
  String get displayName => name['en'] ?? id;
}
