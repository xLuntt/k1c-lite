// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'heater_bed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HeaterBed {

 double get temperature; double get target; double get power;
/// Create a copy of HeaterBed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeaterBedCopyWith<HeaterBed> get copyWith => _$HeaterBedCopyWithImpl<HeaterBed>(this as HeaterBed, _$identity);

  /// Serializes this HeaterBed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeaterBed&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target)&&(identical(other.power, power) || other.power == power));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,target,power);

@override
String toString() {
  return 'HeaterBed(temperature: $temperature, target: $target, power: $power)';
}


}

/// @nodoc
abstract mixin class $HeaterBedCopyWith<$Res>  {
  factory $HeaterBedCopyWith(HeaterBed value, $Res Function(HeaterBed) _then) = _$HeaterBedCopyWithImpl;
@useResult
$Res call({
 double temperature, double target, double power
});




}
/// @nodoc
class _$HeaterBedCopyWithImpl<$Res>
    implements $HeaterBedCopyWith<$Res> {
  _$HeaterBedCopyWithImpl(this._self, this._then);

  final HeaterBed _self;
  final $Res Function(HeaterBed) _then;

/// Create a copy of HeaterBed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? temperature = null,Object? target = null,Object? power = null,}) {
  return _then(_self.copyWith(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HeaterBed].
extension HeaterBedPatterns on HeaterBed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeaterBed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeaterBed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeaterBed value)  $default,){
final _that = this;
switch (_that) {
case _HeaterBed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeaterBed value)?  $default,){
final _that = this;
switch (_that) {
case _HeaterBed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double temperature,  double target,  double power)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeaterBed() when $default != null:
return $default(_that.temperature,_that.target,_that.power);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double temperature,  double target,  double power)  $default,) {final _that = this;
switch (_that) {
case _HeaterBed():
return $default(_that.temperature,_that.target,_that.power);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double temperature,  double target,  double power)?  $default,) {final _that = this;
switch (_that) {
case _HeaterBed() when $default != null:
return $default(_that.temperature,_that.target,_that.power);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _HeaterBed extends HeaterBed {
  const _HeaterBed({this.temperature = 0, this.target = 0, this.power = 0}): super._();
  factory _HeaterBed.fromJson(Map<String, dynamic> json) => _$HeaterBedFromJson(json);

@override@JsonKey() final  double temperature;
@override@JsonKey() final  double target;
@override@JsonKey() final  double power;

/// Create a copy of HeaterBed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeaterBedCopyWith<_HeaterBed> get copyWith => __$HeaterBedCopyWithImpl<_HeaterBed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeaterBedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeaterBed&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target)&&(identical(other.power, power) || other.power == power));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,temperature,target,power);

@override
String toString() {
  return 'HeaterBed(temperature: $temperature, target: $target, power: $power)';
}


}

/// @nodoc
abstract mixin class _$HeaterBedCopyWith<$Res> implements $HeaterBedCopyWith<$Res> {
  factory _$HeaterBedCopyWith(_HeaterBed value, $Res Function(_HeaterBed) _then) = __$HeaterBedCopyWithImpl;
@override @useResult
$Res call({
 double temperature, double target, double power
});




}
/// @nodoc
class __$HeaterBedCopyWithImpl<$Res>
    implements _$HeaterBedCopyWith<$Res> {
  __$HeaterBedCopyWithImpl(this._self, this._then);

  final _HeaterBed _self;
  final $Res Function(_HeaterBed) _then;

/// Create a copy of HeaterBed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? temperature = null,Object? target = null,Object? power = null,}) {
  return _then(_HeaterBed(
temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
