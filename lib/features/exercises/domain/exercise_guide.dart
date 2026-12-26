import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

part 'exercise_guide.freezed.dart';
part 'exercise_guide.g.dart';

/// How to do an exercise: muscles also worked, steps and form tips. Read-only
/// content, texts keyed by language code (`en`, `fr`).
@freezed
abstract class ExerciseGuide with _$ExerciseGuide {
  const factory ExerciseGuide({
    @Default(<MuscleGroup>[]) List<MuscleGroup> secondaryMuscles,
    @Default(<String, List<String>>{}) Map<String, List<String>> steps,
    @Default(<String, List<String>>{}) Map<String, List<String>> tips,
  }) = _ExerciseGuide;

  factory ExerciseGuide.fromJson(Map<String, dynamic> json) =>
      _$ExerciseGuideFromJson(json);
}

extension ExerciseGuideX on ExerciseGuide {
  /// Steps in [languageCode], falling back to English.
  List<String> localizedSteps(String languageCode) =>
      steps[languageCode] ?? steps['en'] ?? const [];

  /// Tips in [languageCode], falling back to English.
  List<String> localizedTips(String languageCode) =>
      tips[languageCode] ?? tips['en'] ?? const [];
}
