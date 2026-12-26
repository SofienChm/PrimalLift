// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise_guide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExerciseGuide _$ExerciseGuideFromJson(
  Map<String, dynamic> json,
) => _ExerciseGuide(
  secondaryMuscles:
      (json['secondaryMuscles'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$MuscleGroupEnumMap, e))
          .toList() ??
      const <MuscleGroup>[],
  steps:
      (json['steps'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
  tips:
      (json['tips'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, (e as List<dynamic>).map((e) => e as String).toList()),
      ) ??
      const <String, List<String>>{},
);

Map<String, dynamic> _$ExerciseGuideToJson(_ExerciseGuide instance) =>
    <String, dynamic>{
      'secondaryMuscles': instance.secondaryMuscles
          .map((e) => _$MuscleGroupEnumMap[e]!)
          .toList(),
      'steps': instance.steps,
      'tips': instance.tips,
    };

const _$MuscleGroupEnumMap = {
  MuscleGroup.chest: 'chest',
  MuscleGroup.back: 'back',
  MuscleGroup.shoulders: 'shoulders',
  MuscleGroup.biceps: 'biceps',
  MuscleGroup.triceps: 'triceps',
  MuscleGroup.abs: 'abs',
  MuscleGroup.quadriceps: 'quadriceps',
  MuscleGroup.hamstrings: 'hamstrings',
  MuscleGroup.glutes: 'glutes',
  MuscleGroup.calves: 'calves',
  MuscleGroup.forearms: 'forearms',
  MuscleGroup.neck: 'neck',
  MuscleGroup.cardio: 'cardio',
};
