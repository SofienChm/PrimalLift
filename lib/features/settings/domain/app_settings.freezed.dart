// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {

 WeightUnit get weightUnit; AppThemeMode get themeMode;/// Null follows the system language.
 String? get languageCode; bool get analyticsConsent; bool get crashReportsConsent;/// Default rest between sets, in seconds (chosen by the product owner).
 int get restSeconds;/// Whether we already explained and asked for rest-over notifications,
/// so the explanation is shown only once.
 bool get restAlertsAsked;/// Whether a guest already saw the "create an account" card on a day
/// summary; it is shown on the first summary only.
 bool get summaryGuestPromptShown;/// Equipment the user has at home; empty means bodyweight only. Null
/// until they choose, so Home workout asks on the first visit.
 List<Equipment>? get homeEquipment;/// Training days per week the user aims for (1 to 7; product owner's
/// default). Feeds the Home goal and the weekly streak.
 int get weeklyGoal;
/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppSettingsCopyWith<AppSettings> get copyWith => _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  /// Serializes this AppSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppSettings&&(identical(other.weightUnit, _this.weightUnit) || other.weightUnit == _this.weightUnit)&&(identical(other.themeMode, _this.themeMode) || other.themeMode == _this.themeMode)&&(identical(other.languageCode, _this.languageCode) || other.languageCode == _this.languageCode)&&(identical(other.analyticsConsent, _this.analyticsConsent) || other.analyticsConsent == _this.analyticsConsent)&&(identical(other.crashReportsConsent, _this.crashReportsConsent) || other.crashReportsConsent == _this.crashReportsConsent)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds)&&(identical(other.restAlertsAsked, _this.restAlertsAsked) || other.restAlertsAsked == _this.restAlertsAsked)&&(identical(other.summaryGuestPromptShown, _this.summaryGuestPromptShown) || other.summaryGuestPromptShown == _this.summaryGuestPromptShown)&&const DeepCollectionEquality().equals(other.homeEquipment, _this.homeEquipment)&&(identical(other.weeklyGoal, _this.weeklyGoal) || other.weeklyGoal == _this.weeklyGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppSettings;
  return Object.hash(runtimeType,_this.weightUnit,_this.themeMode,_this.languageCode,_this.analyticsConsent,_this.crashReportsConsent,_this.restSeconds,_this.restAlertsAsked,_this.summaryGuestPromptShown,const DeepCollectionEquality().hash(_this.homeEquipment),_this.weeklyGoal);
}

@override
String toString() {
  final _this = this as AppSettings;
  return 'AppSettings(weightUnit: ${_this.weightUnit}, themeMode: ${_this.themeMode}, languageCode: ${_this.languageCode}, analyticsConsent: ${_this.analyticsConsent}, crashReportsConsent: ${_this.crashReportsConsent}, restSeconds: ${_this.restSeconds}, restAlertsAsked: ${_this.restAlertsAsked}, summaryGuestPromptShown: ${_this.summaryGuestPromptShown}, homeEquipment: ${_this.homeEquipment}, weeklyGoal: ${_this.weeklyGoal})';
}


}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res>  {
  factory $AppSettingsCopyWith(AppSettings value, $Res Function(AppSettings) _then) = _$AppSettingsCopyWithImpl;
@useResult
$Res call({
 WeightUnit weightUnit, AppThemeMode themeMode, String? languageCode, bool analyticsConsent, bool crashReportsConsent, int restSeconds, bool restAlertsAsked, bool summaryGuestPromptShown, List<Equipment>? homeEquipment, int weeklyGoal
});




}
/// @nodoc
class _$AppSettingsCopyWithImpl<$Res>
    implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weightUnit = null,Object? themeMode = null,Object? languageCode = freezed,Object? analyticsConsent = null,Object? crashReportsConsent = null,Object? restSeconds = null,Object? restAlertsAsked = null,Object? summaryGuestPromptShown = null,Object? homeEquipment = freezed,Object? weeklyGoal = null,}) {
  return _then(AppSettings(
weightUnit: null == weightUnit ? _self.weightUnit : weightUnit // ignore: cast_nullable_to_non_nullable
as WeightUnit,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,languageCode: freezed == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String?,analyticsConsent: null == analyticsConsent ? _self.analyticsConsent : analyticsConsent // ignore: cast_nullable_to_non_nullable
as bool,crashReportsConsent: null == crashReportsConsent ? _self.crashReportsConsent : crashReportsConsent // ignore: cast_nullable_to_non_nullable
as bool,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,restAlertsAsked: null == restAlertsAsked ? _self.restAlertsAsked : restAlertsAsked // ignore: cast_nullable_to_non_nullable
as bool,summaryGuestPromptShown: null == summaryGuestPromptShown ? _self.summaryGuestPromptShown : summaryGuestPromptShown // ignore: cast_nullable_to_non_nullable
as bool,homeEquipment: freezed == homeEquipment ? _self.homeEquipment : homeEquipment // ignore: cast_nullable_to_non_nullable
as List<Equipment>?,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppSettings].
extension AppSettingsPatterns on AppSettings {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppSettings value)  $default,){
final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppSettings value)?  $default,){
final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WeightUnit weightUnit,  AppThemeMode themeMode,  String? languageCode,  bool analyticsConsent,  bool crashReportsConsent,  int restSeconds,  bool restAlertsAsked,  bool summaryGuestPromptShown,  List<Equipment>? homeEquipment,  int weeklyGoal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.weightUnit,_that.themeMode,_that.languageCode,_that.analyticsConsent,_that.crashReportsConsent,_that.restSeconds,_that.restAlertsAsked,_that.summaryGuestPromptShown,_that.homeEquipment,_that.weeklyGoal);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WeightUnit weightUnit,  AppThemeMode themeMode,  String? languageCode,  bool analyticsConsent,  bool crashReportsConsent,  int restSeconds,  bool restAlertsAsked,  bool summaryGuestPromptShown,  List<Equipment>? homeEquipment,  int weeklyGoal)  $default,) {final _that = this;
switch (_that) {
case _AppSettings():
return $default(_that.weightUnit,_that.themeMode,_that.languageCode,_that.analyticsConsent,_that.crashReportsConsent,_that.restSeconds,_that.restAlertsAsked,_that.summaryGuestPromptShown,_that.homeEquipment,_that.weeklyGoal);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WeightUnit weightUnit,  AppThemeMode themeMode,  String? languageCode,  bool analyticsConsent,  bool crashReportsConsent,  int restSeconds,  bool restAlertsAsked,  bool summaryGuestPromptShown,  List<Equipment>? homeEquipment,  int weeklyGoal)?  $default,) {final _that = this;
switch (_that) {
case _AppSettings() when $default != null:
return $default(_that.weightUnit,_that.themeMode,_that.languageCode,_that.analyticsConsent,_that.crashReportsConsent,_that.restSeconds,_that.restAlertsAsked,_that.summaryGuestPromptShown,_that.homeEquipment,_that.weeklyGoal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppSettings implements AppSettings {
  const _AppSettings({this.weightUnit = WeightUnit.kg, this.themeMode = AppThemeMode.dark, this.languageCode, this.analyticsConsent = false, this.crashReportsConsent = false, this.restSeconds = 90, this.restAlertsAsked = false, this.summaryGuestPromptShown = false,  List<Equipment>? homeEquipment, this.weeklyGoal = 3}): _homeEquipment = homeEquipment;
  factory _AppSettings.fromJson(Map<String, dynamic> json) => _$AppSettingsFromJson(json);

@override@JsonKey() final  WeightUnit weightUnit;
@override@JsonKey() final  AppThemeMode themeMode;
/// Null follows the system language.
@override final  String? languageCode;
@override@JsonKey() final  bool analyticsConsent;
@override@JsonKey() final  bool crashReportsConsent;
/// Default rest between sets, in seconds (chosen by the product owner).
@override@JsonKey() final  int restSeconds;
/// Whether we already explained and asked for rest-over notifications,
/// so the explanation is shown only once.
@override@JsonKey() final  bool restAlertsAsked;
/// Whether a guest already saw the "create an account" card on a day
/// summary; it is shown on the first summary only.
@override@JsonKey() final  bool summaryGuestPromptShown;
/// Equipment the user has at home; empty means bodyweight only. Null
/// until they choose, so Home workout asks on the first visit.
 final  List<Equipment>? _homeEquipment;
/// Equipment the user has at home; empty means bodyweight only. Null
/// until they choose, so Home workout asks on the first visit.
@override List<Equipment>? get homeEquipment {
  final value = _homeEquipment;
  if (value == null) return null;
  if (_homeEquipment is EqualUnmodifiableListView) return _homeEquipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Training days per week the user aims for (1 to 7; product owner's
/// default). Feeds the Home goal and the weekly streak.
@override@JsonKey() final  int weeklyGoal;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppSettingsCopyWith<_AppSettings> get copyWith => __$AppSettingsCopyWithImpl<_AppSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppSettings&&(identical(other.weightUnit, weightUnit) || other.weightUnit == weightUnit)&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.languageCode, languageCode) || other.languageCode == languageCode)&&(identical(other.analyticsConsent, analyticsConsent) || other.analyticsConsent == analyticsConsent)&&(identical(other.crashReportsConsent, crashReportsConsent) || other.crashReportsConsent == crashReportsConsent)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&(identical(other.restAlertsAsked, restAlertsAsked) || other.restAlertsAsked == restAlertsAsked)&&(identical(other.summaryGuestPromptShown, summaryGuestPromptShown) || other.summaryGuestPromptShown == summaryGuestPromptShown)&&const DeepCollectionEquality().equals(other.homeEquipment, _homeEquipment)&&(identical(other.weeklyGoal, weeklyGoal) || other.weeklyGoal == weeklyGoal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weightUnit,themeMode,languageCode,analyticsConsent,crashReportsConsent,restSeconds,restAlertsAsked,summaryGuestPromptShown,const DeepCollectionEquality().hash(_homeEquipment),weeklyGoal);
}

@override
String toString() {
    return 'AppSettings(weightUnit: $weightUnit, themeMode: $themeMode, languageCode: $languageCode, analyticsConsent: $analyticsConsent, crashReportsConsent: $crashReportsConsent, restSeconds: $restSeconds, restAlertsAsked: $restAlertsAsked, summaryGuestPromptShown: $summaryGuestPromptShown, homeEquipment: $homeEquipment, weeklyGoal: $weeklyGoal)';
}


}

/// @nodoc
abstract mixin class _$AppSettingsCopyWith<$Res> implements $AppSettingsCopyWith<$Res> {
  factory _$AppSettingsCopyWith(_AppSettings value, $Res Function(_AppSettings) _then) = __$AppSettingsCopyWithImpl;
@override @useResult
$Res call({
 WeightUnit weightUnit, AppThemeMode themeMode, String? languageCode, bool analyticsConsent, bool crashReportsConsent, int restSeconds, bool restAlertsAsked, bool summaryGuestPromptShown, List<Equipment>? homeEquipment, int weeklyGoal
});




}
/// @nodoc
class __$AppSettingsCopyWithImpl<$Res>
    implements _$AppSettingsCopyWith<$Res> {
  __$AppSettingsCopyWithImpl(this._self, this._then);

  final _AppSettings _self;
  final $Res Function(_AppSettings) _then;

/// Create a copy of AppSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weightUnit = null,Object? themeMode = null,Object? languageCode = freezed,Object? analyticsConsent = null,Object? crashReportsConsent = null,Object? restSeconds = null,Object? restAlertsAsked = null,Object? summaryGuestPromptShown = null,Object? homeEquipment = freezed,Object? weeklyGoal = null,}) {
  return _then(_AppSettings(
weightUnit: null == weightUnit ? _self.weightUnit : weightUnit // ignore: cast_nullable_to_non_nullable
as WeightUnit,themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as AppThemeMode,languageCode: freezed == languageCode ? _self.languageCode : languageCode // ignore: cast_nullable_to_non_nullable
as String?,analyticsConsent: null == analyticsConsent ? _self.analyticsConsent : analyticsConsent // ignore: cast_nullable_to_non_nullable
as bool,crashReportsConsent: null == crashReportsConsent ? _self.crashReportsConsent : crashReportsConsent // ignore: cast_nullable_to_non_nullable
as bool,restSeconds: null == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int,restAlertsAsked: null == restAlertsAsked ? _self.restAlertsAsked : restAlertsAsked // ignore: cast_nullable_to_non_nullable
as bool,summaryGuestPromptShown: null == summaryGuestPromptShown ? _self.summaryGuestPromptShown : summaryGuestPromptShown // ignore: cast_nullable_to_non_nullable
as bool,homeEquipment: freezed == homeEquipment ? _self._homeEquipment : homeEquipment // ignore: cast_nullable_to_non_nullable
as List<Equipment>?,weeklyGoal: null == weeklyGoal ? _self.weeklyGoal : weeklyGoal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
