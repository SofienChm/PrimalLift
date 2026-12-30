import 'dart:convert';

import 'package:primallift/features/explore/domain/program.dart';
import 'package:primallift/features/routines/domain/routine_draft.dart';

/// JSON of a routine's exercises, as stored in the database column and in
/// the cloud document.
String encodeRoutineExercises(List<ProgramExercise> exercises) =>
    jsonEncode(routineExercisesToJson(exercises));

/// A routine's exercises as plain JSON values (e.g. a shared program's
/// cloud document).
List<Map<String, Object>> routineExercisesToJson(
  List<ProgramExercise> exercises,
) => [
  for (final e in exercises)
    {
      'exerciseId': e.exerciseId,
      'sets': e.sets,
      'min': e.min,
      'max': e.max,
      'unit': e.unit.name,
    },
];

/// Inverse of [encodeRoutineExercises]. Lenient, because the text may come
/// from another app version through the cloud: unreadable entries are
/// skipped and values are brought back within [TargetLimits].
List<ProgramExercise> decodeRoutineExercises(String json) {
  final Object? data;
  try {
    data = jsonDecode(json);
  } on FormatException {
    return const [];
  }
  return routineExercisesFromJson(data);
}

/// Inverse of [routineExercisesToJson], as lenient as
/// [decodeRoutineExercises].
List<ProgramExercise> routineExercisesFromJson(Object? data) {
  if (data is! List) return const [];
  final seen = <String>{};
  return [
    for (final item in data)
      if (_decode(item) case final e? when seen.add(e.exerciseId)) e,
  ];
}

ProgramExercise? _decode(Object? item) {
  if (item is! Map) return null;
  final id = item['exerciseId'];
  final sets = item['sets'];
  final min = item['min'];
  final max = item['max'];
  if (id is! String || id.isEmpty) return null;
  if (sets is! num || min is! num || max is! num) return null;
  final unit = TargetUnit.values
      .where((u) => u.name == item['unit'])
      .firstOrNull;
  final base = ProgramExercise(
    id,
    sets: 1,
    min: 1,
    max: 1,
    unit: unit ?? TargetUnit.reps,
  ).withSets(sets.toInt());
  return switch (base.unit) {
    TargetUnit.seconds => base.withSeconds(max.toInt()),
    TargetUnit.reps => base.withMaxReps(max.toInt()).withMinReps(min.toInt()),
  };
}
