// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProfile _$UserProfileFromJson(Map<String, dynamic> json) => _UserProfile(
  displayName: json['displayName'] as String?,
  gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
  birthDate: json['birthDate'] == null
      ? null
      : DateTime.parse(json['birthDate'] as String),
  heightCm: (json['heightCm'] as num?)?.toDouble(),
  weightKg: (json['weightKg'] as num?)?.toDouble(),
  goal: $enumDecodeNullable(_$FitnessGoalEnumMap, json['goal']),
  photoFile: json['photoFile'] as String?,
);

Map<String, dynamic> _$UserProfileToJson(_UserProfile instance) =>
    <String, dynamic>{
      'displayName': instance.displayName,
      'gender': _$GenderEnumMap[instance.gender],
      'birthDate': instance.birthDate?.toIso8601String(),
      'heightCm': instance.heightCm,
      'weightKg': instance.weightKg,
      'goal': _$FitnessGoalEnumMap[instance.goal],
      'photoFile': instance.photoFile,
    };

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
  Gender.preferNotToSay: 'preferNotToSay',
};

const _$FitnessGoalEnumMap = {
  FitnessGoal.buildMuscle: 'buildMuscle',
  FitnessGoal.loseFat: 'loseFat',
  FitnessGoal.getStronger: 'getStronger',
  FitnessGoal.stayActive: 'stayActive',
};
