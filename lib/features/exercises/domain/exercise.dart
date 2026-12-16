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

    /// Older bundled picture, used when the exercise has no photo at
    /// [exerciseImagePath] yet; the muscle icon when null too.
    String? image,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}

/// Photo of exercise [id], bundled in the app (found by id: adding the file
/// is enough, see docs/exercicestructre.md).
String exerciseImagePath(String id) => 'assets/exercises/images/$id.webp';

/// Looping video tutorial of exercise [id] in the R2 media bucket (found by
/// id: uploading the file is enough, no app update).
String exerciseVideoPath(String id) => 'exercises/videos/$id.mp4';

/// Video tutorial of exercise [id] bundled in the app. Used first when
/// present (temporary, until videos move to R2: then the file is deleted
/// and the R2 copy is used, without code change).
String exerciseBundledVideoPath(String id) => 'assets/exercises/videos/$id.mp4';

/// Where a video tutorial is: a bundled asset, or a downloaded file.
typedef ExerciseVideo = ({String path, bool bundled});

extension ExerciseX on Exercise {
  /// Name in [languageCode], falling back to English, then to the id.
  String localizedName(String languageCode) =>
      name[languageCode] ?? name['en'] ?? id;
}
