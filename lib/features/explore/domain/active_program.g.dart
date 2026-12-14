// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'active_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActiveProgram _$ActiveProgramFromJson(Map<String, dynamic> json) =>
    _ActiveProgram(
      programId: json['programId'] as String,
      startedOn: DateTime.parse(json['startedOn'] as String),
    );

Map<String, dynamic> _$ActiveProgramToJson(_ActiveProgram instance) =>
    <String, dynamic>{
      'programId': instance.programId,
      'startedOn': instance.startedOn.toIso8601String(),
    };
