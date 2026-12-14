import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/exercise_filter.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';
import 'package:primallift/features/exercises/presentation/exercise_providers.dart';
import 'package:primallift/features/settings/presentation/settings_providers.dart';

/// Equipment the user owns at home; null until they first choose.
final homeEquipmentProvider = Provider<Set<Equipment>?>(
  (ref) => ref.watch(settingsProvider.select((s) => s.homeEquipment))?.toSet(),
);

/// Muscle filter of Home workout, kept apart from the Workout tab's so the
/// two screens do not change each other.
final homeMuscleFilterProvider =
    NotifierProvider<MuscleFilterNotifier, MuscleGroup?>(
      MuscleFilterNotifier.new,
    );

/// Exercises doable with the owned equipment, narrowed by the muscle filter.
final homeExercisesProvider = Provider<AsyncValue<List<Exercise>>>((ref) {
  final owned = ref.watch(homeEquipmentProvider) ?? const <Equipment>{};
  final group = ref.watch(homeMuscleFilterProvider);
  return ref
      .watch(exercisesProvider)
      .whenData((all) => filterByMuscle(filterByEquipment(all, owned), group));
});
