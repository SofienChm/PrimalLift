import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';

abstract interface class ExerciseRepository {
  /// All exercises of the library, available offline.
  Future<List<Exercise>> getAll();

  /// How-to guides by exercise id; an exercise may have none yet.
  Future<Map<String, ExerciseGuide>> getGuides();
}
