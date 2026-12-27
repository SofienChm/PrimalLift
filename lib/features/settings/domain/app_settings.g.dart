// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppSettings _$AppSettingsFromJson(Map<String, dynamic> json) => _AppSettings(
  weightUnit:
      $enumDecodeNullable(_$WeightUnitEnumMap, json['weightUnit']) ??
      WeightUnit.kg,
  themeMode:
      $enumDecodeNullable(_$AppThemeModeEnumMap, json['themeMode']) ??
      AppThemeMode.dark,
  languageCode: json['languageCode'] as String?,
  analyticsConsent: json['analyticsConsent'] as bool? ?? false,
  crashReportsConsent: json['crashReportsConsent'] as bool? ?? false,
  restSeconds: (json['restSeconds'] as num?)?.toInt() ?? 90,
  restAlertsAsked: json['restAlertsAsked'] as bool? ?? false,
  summaryGuestPromptShown: json['summaryGuestPromptShown'] as bool? ?? false,
  homeEquipment: (json['homeEquipment'] as List<dynamic>?)
      ?.map((e) => $enumDecode(_$EquipmentEnumMap, e))
      .toList(),
  weeklyGoal: (json['weeklyGoal'] as num?)?.toInt() ?? 3,
);

Map<String, dynamic> _$AppSettingsToJson(_AppSettings instance) =>
    <String, dynamic>{
      'weightUnit': _$WeightUnitEnumMap[instance.weightUnit]!,
      'themeMode': _$AppThemeModeEnumMap[instance.themeMode]!,
      'languageCode': instance.languageCode,
      'analyticsConsent': instance.analyticsConsent,
      'crashReportsConsent': instance.crashReportsConsent,
      'restSeconds': instance.restSeconds,
      'restAlertsAsked': instance.restAlertsAsked,
      'summaryGuestPromptShown': instance.summaryGuestPromptShown,
      'homeEquipment': instance.homeEquipment
          ?.map((e) => _$EquipmentEnumMap[e]!)
          .toList(),
      'weeklyGoal': instance.weeklyGoal,
    };

const _$WeightUnitEnumMap = {WeightUnit.kg: 'kg', WeightUnit.lb: 'lb'};

const _$AppThemeModeEnumMap = {
  AppThemeMode.system: 'system',
  AppThemeMode.dark: 'dark',
  AppThemeMode.light: 'light',
};

const _$EquipmentEnumMap = {
  Equipment.dumbbells: 'dumbbells',
  Equipment.resistanceBands: 'resistanceBands',
  Equipment.kettlebell: 'kettlebell',
  Equipment.pullUpBar: 'pullUpBar',
  Equipment.bench: 'bench',
  Equipment.gym: 'gym',
};
