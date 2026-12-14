import 'package:primallift/features/exercises/domain/equipment.dart';
import 'package:primallift/features/exercises/domain/exercise.dart';
import 'package:primallift/features/exercises/domain/muscle_group.dart';

/// Exercises whose primary muscle is [group]; all of them when null.
List<Exercise> filterByMuscle(List<Exercise> exercises, MuscleGroup? group) {
  if (group == null) return exercises;
  return exercises
      .where((e) => e.primaryMuscle == group)
      .toList(growable: false);
}

/// Exercises that can be done at home with [owned]: every piece of equipment
/// they need is owned, and none needs the gym. Bodyweight exercises are
/// always kept.
List<Exercise> filterByEquipment(
  List<Exercise> exercises,
  Set<Equipment> owned,
) {
  return exercises
      .where(
        (e) =>
            !e.equipment.contains(Equipment.gym) &&
            owned.containsAll(e.equipment),
      )
      .toList(growable: false);
}
