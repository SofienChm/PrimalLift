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

/// Exercises whose English or French name contains every word of [query],
/// ignoring case and accents ("developpe" finds "Développé couché"). An empty
/// query keeps them all.
List<Exercise> searchExercises(List<Exercise> exercises, String query) {
  final words = foldForSearch(
    query,
  ).split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  if (words.isEmpty) return exercises;
  return exercises
      .where((e) {
        final names = e.name.values.map(foldForSearch).join(' ');
        return words.every(names.contains);
      })
      .toList(growable: false);
}

const _accents = {
  'à': 'a',
  'â': 'a',
  'ä': 'a',
  'á': 'a',
  'ç': 'c',
  'é': 'e',
  'è': 'e',
  'ê': 'e',
  'ë': 'e',
  'î': 'i',
  'ï': 'i',
  'í': 'i',
  'ô': 'o',
  'ö': 'o',
  'ó': 'o',
  'ù': 'u',
  'û': 'u',
  'ü': 'u',
  'ú': 'u',
  'ÿ': 'y',
  'ñ': 'n',
  'œ': 'oe',
  'æ': 'ae',
  '’': "'",
  '-': ' ',
};

/// Lower case without accents, hyphens read as spaces ("Pull-up" = "pull up").
String foldForSearch(String text) {
  final buffer = StringBuffer();
  for (final char in text.toLowerCase().split('')) {
    buffer.write(_accents[char] ?? char);
  }
  return buffer.toString();
}
