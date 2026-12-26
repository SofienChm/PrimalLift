import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show ProviderFamily;
import 'package:primallift/features/exercises/data/bundled_exercise_repository.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/exercise_guide.dart';
import 'package:primallift/features/exercises/domain/exercise_repository.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

final exerciseRepositoryProvider = Provider<ExerciseRepository>(
  (ref) => BundledExerciseRepository(rootBundle),
);

final exercisesProvider = FutureProvider<List<Exercise>>(
  (ref) => ref.watch(exerciseRepositoryProvider).getAll(),
);

/// Selected muscle filter; null means "all exercises".
class MuscleFilterNotifier extends Notifier<MuscleGroup?> {
  @override
  MuscleGroup? build() => null;

  /// Selects [group], or clears the filter when it is already selected.
  void toggle(MuscleGroup group) => state = state == group ? null : group;
}

final muscleFilterProvider =
    NotifierProvider<MuscleFilterNotifier, MuscleGroup?>(
      MuscleFilterNotifier.new,
    );

final filteredExercisesProvider = Provider<AsyncValue<List<Exercise>>>((ref) {
  final group = ref.watch(muscleFilterProvider);
  return ref
      .watch(exercisesProvider)
      .whenData((all) => filterByMuscle(all, group));
});

/// One exercise of the library by id; null when unknown.
final ProviderFamily<AsyncValue<Exercise?>, String> exerciseByIdProvider =
    Provider.family<AsyncValue<Exercise?>, String>(
      (ref, id) => ref
          .watch(exercisesProvider)
          .whenData((all) => all.where((e) => e.id == id).firstOrNull),
    );

final exerciseGuidesProvider = FutureProvider<Map<String, ExerciseGuide>>(
  (ref) => ref.watch(exerciseRepositoryProvider).getGuides(),
);

/// How-to guide of one exercise; null when it has none yet.
final ProviderFamily<AsyncValue<ExerciseGuide?>, String> exerciseGuideProvider =
    Provider.family<AsyncValue<ExerciseGuide?>, String>(
      (ref, id) => ref.watch(exerciseGuidesProvider).whenData((g) => g[id]),
    );
