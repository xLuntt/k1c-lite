// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manual_probe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ManualProbe {

@JsonKey(name: 'is_active') bool get isActive;@Double3PrecisionConverter()@JsonKey(name: 'z_position') double? get zPosition;@Double3PrecisionConverter()@JsonKey(name: 'z_position_upper') double? get zPositionUpper;@Double3PrecisionConverter()@JsonKey(name: 'z_position_lower') double? get zPositionLower;
/// Create a copy of ManualProbe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManualProbeCopyWith<ManualProbe> get copyWith => _$ManualProbeCopyWithImpl<ManualProbe>(this as ManualProbe, _$identity);

  /// Serializes this ManualProbe to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManualProbe&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.zPosition, zPosition) || other.zPosition == zPosition)&&(identical(other.zPositionUpper, zPositionUpper) || other.zPositionUpper == zPositionUpper)&&(identical(other.zPositionLower, zPositionLower) || other.zPositionLower == zPositionLower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isActive,zPosition,zPositionUpper,zPositionLower);

@override
String toString() {
  return 'ManualProbe(isActive: $isActive, zPosition: $zPosition, zPositionUpper: $zPositionUpper, zPositionLower: $zPositionLower)';
}


}

/// @nodoc
abstract mixin class $ManualProbeCopyWith<$Res>  {
  factory $ManualProbeCopyWith(ManualProbe value, $Res Function(ManualProbe) _then) = _$ManualProbeCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'is_active') bool isActive,@Double3PrecisionConverter()@JsonKey(name: 'z_position') double? zPosition,@Double3PrecisionConverter()@JsonKey(name: 'z_position_upper') double? zPositionUpper,@Double3PrecisionConverter()@JsonKey(name: 'z_position_lower') double? zPositionLower
});




}
/// @nodoc
class _$ManualProbeCopyWithImpl<$Res>
    implements $ManualProbeCopyWith<$Res> {
  _$ManualProbeCopyWithImpl(this._self, this._then);

  final ManualProbe _self;
  final $Res Function(ManualProbe) _then;

/// Create a copy of ManualProbe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isActive = null,Object? zPosition = freezed,Object? zPositionUpper = freezed,Object? zPositionLower = freezed,}) {
  return _then(_self.copyWith(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,zPosition: freezed == zPosition ? _self.zPosition : zPosition // ignore: cast_nullable_to_non_nullable
as double?,zPositionUpper: freezed == zPositionUpper ? _self.zPositionUpper : zPositionUpper // ignore: cast_nullable_to_non_nullable
as double?,zPositionLower: freezed == zPositionLower ? _self.zPositionLower : zPositionLower // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ManualProbe].
extension ManualProbePatterns on ManualProbe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManualProbe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManualProbe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManualProbe value)  $default,){
final _that = this;
switch (_that) {
case _ManualProbe():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManualProbe value)?  $default,){
final _that = this;
switch (_that) {
case _ManualProbe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_active')  bool isActive, @Double3PrecisionConverter()@JsonKey(name: 'z_position')  double? zPosition, @Double3PrecisionConverter()@JsonKey(name: 'z_position_upper')  double? zPositionUpper, @Double3PrecisionConverter()@JsonKey(name: 'z_position_lower')  double? zPositionLower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManualProbe() when $default != null:
return $default(_that.isActive,_that.zPosition,_that.zPositionUpper,_that.zPositionLower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'is_active')  bool isActive, @Double3PrecisionConverter()@JsonKey(name: 'z_position')  double? zPosition, @Double3PrecisionConverter()@JsonKey(name: 'z_position_upper')  double? zPositionUpper, @Double3PrecisionConverter()@JsonKey(name: 'z_position_lower')  double? zPositionLower)  $default,) {final _that = this;
switch (_that) {
case _ManualProbe():
return $default(_that.isActive,_that.zPosition,_that.zPositionUpper,_that.zPositionLower);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'is_active')  bool isActive, @Double3PrecisionConverter()@JsonKey(name: 'z_position')  double? zPosition, @Double3PrecisionConverter()@JsonKey(name: 'z_position_upper')  double? zPositionUpper, @Double3PrecisionConverter()@JsonKey(name: 'z_position_lower')  double? zPositionLower)?  $default,) {final _that = this;
switch (_that) {
case _ManualProbe() when $default != null:
return $default(_that.isActive,_that.zPosition,_that.zPositionUpper,_that.zPositionLower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ManualProbe implements ManualProbe {
  const _ManualProbe({@JsonKey(name: 'is_active') this.isActive = false, @Double3PrecisionConverter()@JsonKey(name: 'z_position') this.zPosition, @Double3PrecisionConverter()@JsonKey(name: 'z_position_upper') this.zPositionUpper, @Double3PrecisionConverter()@JsonKey(name: 'z_position_lower') this.zPositionLower});
  factory _ManualProbe.fromJson(Map<String, dynamic> json) => _$ManualProbeFromJson(json);

@override@JsonKey(name: 'is_active') final  bool isActive;
@override@Double3PrecisionConverter()@JsonKey(name: 'z_position') final  double? zPosition;
@override@Double3PrecisionConverter()@JsonKey(name: 'z_position_upper') final  double? zPositionUpper;
@override@Double3PrecisionConverter()@JsonKey(name: 'z_position_lower') final  double? zPositionLower;

/// Create a copy of ManualProbe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManualProbeCopyWith<_ManualProbe> get copyWith => __$ManualProbeCopyWithImpl<_ManualProbe>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ManualProbeToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManualProbe&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.zPosition, zPosition) || other.zPosition == zPosition)&&(identical(other.zPositionUpper, zPositionUpper) || other.zPositionUpper == zPositionUpper)&&(identical(other.zPositionLower, zPositionLower) || other.zPositionLower == zPositionLower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,isActive,zPosition,zPositionUpper,zPositionLower);

@override
String toString() {
  return 'ManualProbe(isActive: $isActive, zPosition: $zPosition, zPositionUpper: $zPositionUpper, zPositionLower: $zPositionLower)';
}


}

/// @nodoc
abstract mixin class _$ManualProbeCopyWith<$Res> implements $ManualProbeCopyWith<$Res> {
  factory _$ManualProbeCopyWith(_ManualProbe value, $Res Function(_ManualProbe) _then) = __$ManualProbeCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'is_active') bool isActive,@Double3PrecisionConverter()@JsonKey(name: 'z_position') double? zPosition,@Double3PrecisionConverter()@JsonKey(name: 'z_position_upper') double? zPositionUpper,@Double3PrecisionConverter()@JsonKey(name: 'z_position_lower') double? zPositionLower
});




}
/// @nodoc
class __$ManualProbeCopyWithImpl<$Res>
    implements _$ManualProbeCopyWith<$Res> {
  __$ManualProbeCopyWithImpl(this._self, this._then);

  final _ManualProbe _self;
  final $Res Function(_ManualProbe) _then;

/// Create a copy of ManualProbe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isActive = null,Object? zPosition = freezed,Object? zPositionUpper = freezed,Object? zPositionLower = freezed,}) {
  return _then(_ManualProbe(
isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,zPosition: freezed == zPosition ? _self.zPosition : zPosition // ignore: cast_nullable_to_non_nullable
as double?,zPositionUpper: freezed == zPositionUpper ? _self.zPositionUpper : zPositionUpper // ignore: cast_nullable_to_non_nullable
as double?,zPositionLower: freezed == zPositionLower ? _self.zPositionLower : zPositionLower // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
