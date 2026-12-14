import 'package:primallift/features/exercises/domain/exercise.dart';

// ignore: one_member_abstracts, repository interfaces stay swappable per CLAUDE.md.
abstract interface class ExerciseRepository {
  /// All exercises of the library, available offline.
  Future<List<Exercise>> getAll();
}
