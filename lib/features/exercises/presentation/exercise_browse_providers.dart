import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';

/// Text typed in Explore > Exercises' search field; kept while the app runs
/// so switching tabs does not lose it.
class ExerciseQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  String get query => state;

  set query(String value) => state = value;
}

final exerciseQueryProvider = NotifierProvider<ExerciseQueryNotifier, String>(
  ExerciseQueryNotifier.new,
);

/// Exercises matching the search, in every muscle group.
final exerciseSearchResultsProvider = Provider<AsyncValue<List<Exercise>>>((
  ref,
) {
  final query = ref.watch(exerciseQueryProvider);
  return ref
      .watch(exercisesProvider)
      .whenData((all) => searchExercises(all, query));
});

/// Muscle groups that have at least one exercise, in display order.
final browsableMuscleGroupsProvider = Provider<AsyncValue<List<MuscleGroup>>>((
  ref,
) {
  return ref.watch(exercisesProvider).whenData((all) {
    final used = {for (final e in all) e.primaryMuscle};
    return [
      for (final group in MuscleGroup.values)
        if (used.contains(group)) group,
    ];
  });
});
