// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'active_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ActiveProgram {

 String get programId;/// Local calendar day the program was started, at midnight.
 DateTime get startedOn;
/// Create a copy of ActiveProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ActiveProgramCopyWith<ActiveProgram> get copyWith => _$ActiveProgramCopyWithImpl<ActiveProgram>(this as ActiveProgram, _$identity);

  /// Serializes this ActiveProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ActiveProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ActiveProgram&&(identical(other.programId, _this.programId) || other.programId == _this.programId)&&(identical(other.startedOn, _this.startedOn) || other.startedOn == _this.startedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ActiveProgram;
  return Object.hash(runtimeType,_this.programId,_this.startedOn);
}

@override
String toString() {
  final _this = this as ActiveProgram;
  return 'ActiveProgram(programId: ${_this.programId}, startedOn: ${_this.startedOn})';
}


}

/// @nodoc
abstract mixin class $ActiveProgramCopyWith<$Res>  {
  factory $ActiveProgramCopyWith(ActiveProgram value, $Res Function(ActiveProgram) _then) = _$ActiveProgramCopyWithImpl;
@useResult
$Res call({
 String programId, DateTime startedOn
});




}
/// @nodoc
class _$ActiveProgramCopyWithImpl<$Res>
    implements $ActiveProgramCopyWith<$Res> {
  _$ActiveProgramCopyWithImpl(this._self, this._then);

  final ActiveProgram _self;
  final $Res Function(ActiveProgram) _then;

/// Create a copy of ActiveProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? programId = null,Object? startedOn = null,}) {
  return _then(ActiveProgram(
programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,startedOn: null == startedOn ? _self.startedOn : startedOn // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ActiveProgram].
extension ActiveProgramPatterns on ActiveProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ActiveProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ActiveProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ActiveProgram value)  $default,){
final _that = this;
switch (_that) {
case _ActiveProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ActiveProgram value)?  $default,){
final _that = this;
switch (_that) {
case _ActiveProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String programId,  DateTime startedOn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ActiveProgram() when $default != null:
return $default(_that.programId,_that.startedOn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String programId,  DateTime startedOn)  $default,) {final _that = this;
switch (_that) {
case _ActiveProgram():
return $default(_that.programId,_that.startedOn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String programId,  DateTime startedOn)?  $default,) {final _that = this;
switch (_that) {
case _ActiveProgram() when $default != null:
return $default(_that.programId,_that.startedOn);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ActiveProgram implements ActiveProgram {
  const _ActiveProgram({required this.programId, required this.startedOn});
  factory _ActiveProgram.fromJson(Map<String, dynamic> json) => _$ActiveProgramFromJson(json);

@override final  String programId;
/// Local calendar day the program was started, at midnight.
@override final  DateTime startedOn;

/// Create a copy of ActiveProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ActiveProgramCopyWith<_ActiveProgram> get copyWith => __$ActiveProgramCopyWithImpl<_ActiveProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ActiveProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ActiveProgram&&(identical(other.programId, programId) || other.programId == programId)&&(identical(other.startedOn, startedOn) || other.startedOn == startedOn));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,programId,startedOn);
}

@override
String toString() {
    return 'ActiveProgram(programId: $programId, startedOn: $startedOn)';
}


}

/// @nodoc
abstract mixin class _$ActiveProgramCopyWith<$Res> implements $ActiveProgramCopyWith<$Res> {
  factory _$ActiveProgramCopyWith(_ActiveProgram value, $Res Function(_ActiveProgram) _then) = __$ActiveProgramCopyWithImpl;
@override @useResult
$Res call({
 String programId, DateTime startedOn
});




}
/// @nodoc
class __$ActiveProgramCopyWithImpl<$Res>
    implements _$ActiveProgramCopyWith<$Res> {
  __$ActiveProgramCopyWithImpl(this._self, this._then);

  final _ActiveProgram _self;
  final $Res Function(_ActiveProgram) _then;

/// Create a copy of ActiveProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programId = null,Object? startedOn = null,}) {
  return _then(_ActiveProgram(
programId: null == programId ? _self.programId : programId // ignore: cast_nullable_to_non_nullable
as String,startedOn: null == startedOn ? _self.startedOn : startedOn // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
