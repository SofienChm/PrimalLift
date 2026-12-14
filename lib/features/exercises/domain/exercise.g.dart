// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Exercise _$ExerciseFromJson(Map<String, dynamic> json) => _Exercise(
  id: json['id'] as String,
  name: Map<String, String>.from(json['name'] as Map),
  primaryMuscle: $enumDecode(_$MuscleGroupEnumMap, json['primaryMuscle']),
  equipment:
      (json['equipment'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$EquipmentEnumMap, e))
          .toList() ??
      const <Equipment>[],
  image: json['image'] as String?,
  video: json['video'] as String?,
);

Map<String, dynamic> _$ExerciseToJson(_Exercise instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'primaryMuscle': _$MuscleGroupEnumMap[instance.primaryMuscle]!,
  'equipment': instance.equipment.map((e) => _$EquipmentEnumMap[e]!).toList(),
  'image': instance.image,
  'video': instance.video,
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

const _$EquipmentEnumMap = {
  Equipment.dumbbells: 'dumbbells',
  Equipment.resistanceBands: 'resistanceBands',
  Equipment.kettlebell: 'kettlebell',
  Equipment.pullUpBar: 'pullUpBar',
  Equipment.bench: 'bench',
  Equipment.gym: 'gym',
};
