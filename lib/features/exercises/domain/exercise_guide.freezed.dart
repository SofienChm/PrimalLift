// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_guide.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExerciseGuide {

 List<MuscleGroup> get secondaryMuscles; Map<String, List<String>> get steps; Map<String, List<String>> get tips;
/// Create a copy of ExerciseGuide
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseGuideCopyWith<ExerciseGuide> get copyWith => _$ExerciseGuideCopyWithImpl<ExerciseGuide>(this as ExerciseGuide, _$identity);

  /// Serializes this ExerciseGuide to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExerciseGuide;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseGuide&&const DeepCollectionEquality().equals(other.secondaryMuscles, _this.secondaryMuscles)&&const DeepCollectionEquality().equals(other.steps, _this.steps)&&const DeepCollectionEquality().equals(other.tips, _this.tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExerciseGuide;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.secondaryMuscles),const DeepCollectionEquality().hash(_this.steps),const DeepCollectionEquality().hash(_this.tips));
}

@override
String toString() {
  final _this = this as ExerciseGuide;
  return 'ExerciseGuide(secondaryMuscles: ${_this.secondaryMuscles}, steps: ${_this.steps}, tips: ${_this.tips})';
}


}

/// @nodoc
abstract mixin class $ExerciseGuideCopyWith<$Res>  {
  factory $ExerciseGuideCopyWith(ExerciseGuide value, $Res Function(ExerciseGuide) _then) = _$ExerciseGuideCopyWithImpl;
@useResult
$Res call({
 List<MuscleGroup> secondaryMuscles, Map<String, List<String>> steps, Map<String, List<String>> tips
});




}
/// @nodoc
class _$ExerciseGuideCopyWithImpl<$Res>
    implements $ExerciseGuideCopyWith<$Res> {
  _$ExerciseGuideCopyWithImpl(this._self, this._then);

  final ExerciseGuide _self;
  final $Res Function(ExerciseGuide) _then;

/// Create a copy of ExerciseGuide
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? secondaryMuscles = null,Object? steps = null,Object? tips = null,}) {
  return _then(ExerciseGuide(
secondaryMuscles: null == secondaryMuscles ? _self.secondaryMuscles : secondaryMuscles // ignore: cast_nullable_to_non_nullable
as List<MuscleGroup>,steps: null == steps ? _self.steps : steps // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,tips: null == tips ? _self.tips : tips // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExerciseGuide].
extension ExerciseGuidePatterns on ExerciseGuide {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseGuide value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseGuide() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseGuide value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseGuide():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseGuide value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseGuide() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<MuscleGroup> secondaryMuscles,  Map<String, List<String>> steps,  Map<String, List<String>> tips)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseGuide() when $default != null:
return $default(_that.secondaryMuscles,_that.steps,_that.tips);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<MuscleGroup> secondaryMuscles,  Map<String, List<String>> steps,  Map<String, List<String>> tips)  $default,) {final _that = this;
switch (_that) {
case _ExerciseGuide():
return $default(_that.secondaryMuscles,_that.steps,_that.tips);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<MuscleGroup> secondaryMuscles,  Map<String, List<String>> steps,  Map<String, List<String>> tips)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseGuide() when $default != null:
return $default(_that.secondaryMuscles,_that.steps,_that.tips);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExerciseGuide implements ExerciseGuide {
  const _ExerciseGuide({ List<MuscleGroup> secondaryMuscles = const <MuscleGroup>[],  Map<String, List<String>> steps = const <String, List<String>>{},  Map<String, List<String>> tips = const <String, List<String>>{}}): _secondaryMuscles = secondaryMuscles,_steps = steps,_tips = tips;
  factory _ExerciseGuide.fromJson(Map<String, dynamic> json) => _$ExerciseGuideFromJson(json);

 final  List<MuscleGroup> _secondaryMuscles;
@override@JsonKey() List<MuscleGroup> get secondaryMuscles {
  if (_secondaryMuscles is EqualUnmodifiableListView) return _secondaryMuscles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secondaryMuscles);
}

 final  Map<String, List<String>> _steps;
@override@JsonKey() Map<String, List<String>> get steps {
  if (_steps is EqualUnmodifiableMapView) return _steps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_steps);
}

 final  Map<String, List<String>> _tips;
@override@JsonKey() Map<String, List<String>> get tips {
  if (_tips is EqualUnmodifiableMapView) return _tips;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_tips);
}


/// Create a copy of ExerciseGuide
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseGuideCopyWith<_ExerciseGuide> get copyWith => __$ExerciseGuideCopyWithImpl<_ExerciseGuide>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseGuideToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseGuide&&const DeepCollectionEquality().equals(other.secondaryMuscles, _secondaryMuscles)&&const DeepCollectionEquality().equals(other.steps, _steps)&&const DeepCollectionEquality().equals(other.tips, _tips));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_secondaryMuscles),const DeepCollectionEquality().hash(_steps),const DeepCollectionEquality().hash(_tips));
}

@override
String toString() {
    return 'ExerciseGuide(secondaryMuscles: $secondaryMuscles, steps: $steps, tips: $tips)';
}


}

/// @nodoc
abstract mixin class _$ExerciseGuideCopyWith<$Res> implements $ExerciseGuideCopyWith<$Res> {
  factory _$ExerciseGuideCopyWith(_ExerciseGuide value, $Res Function(_ExerciseGuide) _then) = __$ExerciseGuideCopyWithImpl;
@override @useResult
$Res call({
 List<MuscleGroup> secondaryMuscles, Map<String, List<String>> steps, Map<String, List<String>> tips
});




}
/// @nodoc
class __$ExerciseGuideCopyWithImpl<$Res>
    implements _$ExerciseGuideCopyWith<$Res> {
  __$ExerciseGuideCopyWithImpl(this._self, this._then);

  final _ExerciseGuide _self;
  final $Res Function(_ExerciseGuide) _then;

/// Create a copy of ExerciseGuide
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? secondaryMuscles = null,Object? steps = null,Object? tips = null,}) {
  return _then(_ExerciseGuide(
secondaryMuscles: null == secondaryMuscles ? _self._secondaryMuscles : secondaryMuscles // ignore: cast_nullable_to_non_nullable
as List<MuscleGroup>,steps: null == steps ? _self._steps : steps // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,tips: null == tips ? _self._tips : tips // ignore: cast_nullable_to_non_nullable
as Map<String, List<String>>,
  ));
}


}

// dart format on
