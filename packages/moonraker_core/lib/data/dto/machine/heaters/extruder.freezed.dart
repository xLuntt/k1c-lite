// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'extruder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Extruder {

 int get num; double get temperature; double get target;@JsonKey(name: 'pressure_advance') double get pressureAdvance;@JsonKey(name: 'smooth_time') double get smoothTime; double get power;// These fields are only available for the U1 Toolchanger.
//TODO: maybe make this an enum. But currently we dont know what states are available...
 U1ExtruderState? get state;
/// Create a copy of Extruder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExtruderCopyWith<Extruder> get copyWith => _$ExtruderCopyWithImpl<Extruder>(this as Extruder, _$identity);

  /// Serializes this Extruder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Extruder&&(identical(other.num, num) || other.num == num)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target)&&(identical(other.pressureAdvance, pressureAdvance) || other.pressureAdvance == pressureAdvance)&&(identical(other.smoothTime, smoothTime) || other.smoothTime == smoothTime)&&(identical(other.power, power) || other.power == power)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,num,temperature,target,pressureAdvance,smoothTime,power,state);

@override
String toString() {
  return 'Extruder(num: $num, temperature: $temperature, target: $target, pressureAdvance: $pressureAdvance, smoothTime: $smoothTime, power: $power, state: $state)';
}


}

/// @nodoc
abstract mixin class $ExtruderCopyWith<$Res>  {
  factory $ExtruderCopyWith(Extruder value, $Res Function(Extruder) _then) = _$ExtruderCopyWithImpl;
@useResult
$Res call({
 int num, double temperature, double target,@JsonKey(name: 'pressure_advance') double pressureAdvance,@JsonKey(name: 'smooth_time') double smoothTime, double power, U1ExtruderState? state
});




}
/// @nodoc
class _$ExtruderCopyWithImpl<$Res>
    implements $ExtruderCopyWith<$Res> {
  _$ExtruderCopyWithImpl(this._self, this._then);

  final Extruder _self;
  final $Res Function(Extruder) _then;

/// Create a copy of Extruder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? num = null,Object? temperature = null,Object? target = null,Object? pressureAdvance = null,Object? smoothTime = null,Object? power = null,Object? state = freezed,}) {
  return _then(_self.copyWith(
num: null == num ? _self.num : num // ignore: cast_nullable_to_non_nullable
as int,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,pressureAdvance: null == pressureAdvance ? _self.pressureAdvance : pressureAdvance // ignore: cast_nullable_to_non_nullable
as double,smoothTime: null == smoothTime ? _self.smoothTime : smoothTime // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as U1ExtruderState?,
  ));
}

}


/// Adds pattern-matching-related methods to [Extruder].
extension ExtruderPatterns on Extruder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Extruder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Extruder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Extruder value)  $default,){
final _that = this;
switch (_that) {
case _Extruder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Extruder value)?  $default,){
final _that = this;
switch (_that) {
case _Extruder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int num,  double temperature,  double target, @JsonKey(name: 'pressure_advance')  double pressureAdvance, @JsonKey(name: 'smooth_time')  double smoothTime,  double power,  U1ExtruderState? state)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Extruder() when $default != null:
return $default(_that.num,_that.temperature,_that.target,_that.pressureAdvance,_that.smoothTime,_that.power,_that.state);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int num,  double temperature,  double target, @JsonKey(name: 'pressure_advance')  double pressureAdvance, @JsonKey(name: 'smooth_time')  double smoothTime,  double power,  U1ExtruderState? state)  $default,) {final _that = this;
switch (_that) {
case _Extruder():
return $default(_that.num,_that.temperature,_that.target,_that.pressureAdvance,_that.smoothTime,_that.power,_that.state);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int num,  double temperature,  double target, @JsonKey(name: 'pressure_advance')  double pressureAdvance, @JsonKey(name: 'smooth_time')  double smoothTime,  double power,  U1ExtruderState? state)?  $default,) {final _that = this;
switch (_that) {
case _Extruder() when $default != null:
return $default(_that.num,_that.temperature,_that.target,_that.pressureAdvance,_that.smoothTime,_that.power,_that.state);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
@StringDoubleConverter()
class _Extruder extends Extruder {
  const _Extruder({required this.num, this.temperature = 0, this.target = 0, @JsonKey(name: 'pressure_advance') this.pressureAdvance = 0, @JsonKey(name: 'smooth_time') this.smoothTime = 0, this.power = 0, this.state}): super._();
  factory _Extruder.fromJson(Map<String, dynamic> json) => _$ExtruderFromJson(json);

@override final  int num;
@override@JsonKey() final  double temperature;
@override@JsonKey() final  double target;
@override@JsonKey(name: 'pressure_advance') final  double pressureAdvance;
@override@JsonKey(name: 'smooth_time') final  double smoothTime;
@override@JsonKey() final  double power;
// These fields are only available for the U1 Toolchanger.
//TODO: maybe make this an enum. But currently we dont know what states are available...
@override final  U1ExtruderState? state;

/// Create a copy of Extruder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExtruderCopyWith<_Extruder> get copyWith => __$ExtruderCopyWithImpl<_Extruder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExtruderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Extruder&&(identical(other.num, num) || other.num == num)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target)&&(identical(other.pressureAdvance, pressureAdvance) || other.pressureAdvance == pressureAdvance)&&(identical(other.smoothTime, smoothTime) || other.smoothTime == smoothTime)&&(identical(other.power, power) || other.power == power)&&(identical(other.state, state) || other.state == state));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,num,temperature,target,pressureAdvance,smoothTime,power,state);

@override
String toString() {
  return 'Extruder(num: $num, temperature: $temperature, target: $target, pressureAdvance: $pressureAdvance, smoothTime: $smoothTime, power: $power, state: $state)';
}


}

/// @nodoc
abstract mixin class _$ExtruderCopyWith<$Res> implements $ExtruderCopyWith<$Res> {
  factory _$ExtruderCopyWith(_Extruder value, $Res Function(_Extruder) _then) = __$ExtruderCopyWithImpl;
@override @useResult
$Res call({
 int num, double temperature, double target,@JsonKey(name: 'pressure_advance') double pressureAdvance,@JsonKey(name: 'smooth_time') double smoothTime, double power, U1ExtruderState? state
});




}
/// @nodoc
class __$ExtruderCopyWithImpl<$Res>
    implements _$ExtruderCopyWith<$Res> {
  __$ExtruderCopyWithImpl(this._self, this._then);

  final _Extruder _self;
  final $Res Function(_Extruder) _then;

/// Create a copy of Extruder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? num = null,Object? temperature = null,Object? target = null,Object? pressureAdvance = null,Object? smoothTime = null,Object? power = null,Object? state = freezed,}) {
  return _then(_Extruder(
num: null == num ? _self.num : num // ignore: cast_nullable_to_non_nullable
as int,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,pressureAdvance: null == pressureAdvance ? _self.pressureAdvance : pressureAdvance // ignore: cast_nullable_to_non_nullable
as double,smoothTime: null == smoothTime ? _self.smoothTime : smoothTime // ignore: cast_nullable_to_non_nullable
as double,power: null == power ? _self.power : power // ignore: cast_nullable_to_non_nullable
as double,state: freezed == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as U1ExtruderState?,
  ));
}


}

// dart format on
