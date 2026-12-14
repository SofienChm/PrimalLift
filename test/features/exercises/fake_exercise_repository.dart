import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_repository.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

class FakeExerciseRepository implements ExerciseRepository {
  FakeExerciseRepository([this.exercises = sampleExercises, this.error]);

  final List<Exercise> exercises;
  final Exception? error;

  @override
  Future<List<Exercise>> getAll() async {
    final e = error;
    if (e != null) throw e;
    return exercises;
  }
}

const sampleExercises = [
  Exercise(
    id: 'bench',
    name: {'en': 'Bench Press', 'fr': 'Développé couché'},
    primaryMuscle: MuscleGroup.chest,
  ),
  Exercise(
    id: 'pushup',
    name: {'en': 'Push-up', 'fr': 'Pompes'},
    primaryMuscle: MuscleGroup.chest,
  ),
  Exercise(
    id: 'row',
    name: {'en': 'Cable Row', 'fr': 'Tirage horizontal'},
    primaryMuscle: MuscleGroup.back,
  ),
];
