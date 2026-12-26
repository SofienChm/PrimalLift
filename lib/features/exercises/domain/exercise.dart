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

    /// Older bundled picture, used when the exercise has no photo in
    /// [exercisePhotosFolder] yet; the muscle icon when null too.
    String? image,
  }) = _Exercise;

  factory Exercise.fromJson(Map<String, dynamic> json) =>
      _$ExerciseFromJson(json);
}

/// Bundled exercise photos: `<id>.webp`, in any subfolder (one per muscle
/// by convention). Adding the file is enough, see docs/exercicestructre.md.
const String exercisePhotosFolder = 'assets/exercises/images/';

/// Bundled exercise videos: `<id>.mp4`, in any subfolder. Used first when
/// present (temporary, until videos move to R2: then the file is deleted
/// and the R2 copy is used, without code change).
const String exerciseBundledVideosFolder = 'assets/exercises/videos/';

/// Looping video tutorial of exercise [id] in the R2 media bucket (found by
/// id: uploading the file is enough, no app update).
String exerciseVideoPath(String id) => 'exercises/videos/$id.mp4';

/// Maps exercise ids to the bundled files of [assets] under [folder] (any
/// depth) ending with [extension]: the file name is the id.
Map<String, String> indexExerciseMedia(
  Iterable<String> assets, {
  required String folder,
  required String extension,
}) => {
  for (final asset in assets)
    if (asset.startsWith(folder) && asset.endsWith(extension))
      asset.substring(
        asset.lastIndexOf('/') + 1,
        asset.length - extension.length,
      ): asset,
};

/// Where a video tutorial is: a bundled asset, or a downloaded file.
typedef ExerciseVideo = ({String path, bool bundled});

extension ExerciseX on Exercise {
  /// Name in [languageCode], falling back to English, then to the id.
  String localizedName(String languageCode) =>
      name[languageCode] ?? name['en'] ?? id;
}
