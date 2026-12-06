// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'temperature_sensor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TemperatureSensor {

 String get name; double get temperature;@JsonKey(name: 'measured_min_temp') double get measuredMinTemp;@JsonKey(name: 'measured_max_temp') double get measuredMaxTemp;
/// Create a copy of TemperatureSensor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemperatureSensorCopyWith<TemperatureSensor> get copyWith => _$TemperatureSensorCopyWithImpl<TemperatureSensor>(this as TemperatureSensor, _$identity);

  /// Serializes this TemperatureSensor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemperatureSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.measuredMinTemp, measuredMinTemp) || other.measuredMinTemp == measuredMinTemp)&&(identical(other.measuredMaxTemp, measuredMaxTemp) || other.measuredMaxTemp == measuredMaxTemp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,temperature,measuredMinTemp,measuredMaxTemp);

@override
String toString() {
  return 'TemperatureSensor(name: $name, temperature: $temperature, measuredMinTemp: $measuredMinTemp, measuredMaxTemp: $measuredMaxTemp)';
}


}

/// @nodoc
abstract mixin class $TemperatureSensorCopyWith<$Res>  {
  factory $TemperatureSensorCopyWith(TemperatureSensor value, $Res Function(TemperatureSensor) _then) = _$TemperatureSensorCopyWithImpl;
@useResult
$Res call({
 String name, double temperature,@JsonKey(name: 'measured_min_temp') double measuredMinTemp,@JsonKey(name: 'measured_max_temp') double measuredMaxTemp
});




}
/// @nodoc
class _$TemperatureSensorCopyWithImpl<$Res>
    implements $TemperatureSensorCopyWith<$Res> {
  _$TemperatureSensorCopyWithImpl(this._self, this._then);

  final TemperatureSensor _self;
  final $Res Function(TemperatureSensor) _then;

/// Create a copy of TemperatureSensor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? temperature = null,Object? measuredMinTemp = null,Object? measuredMaxTemp = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,measuredMinTemp: null == measuredMinTemp ? _self.measuredMinTemp : measuredMinTemp // ignore: cast_nullable_to_non_nullable
as double,measuredMaxTemp: null == measuredMaxTemp ? _self.measuredMaxTemp : measuredMaxTemp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TemperatureSensor].
extension TemperatureSensorPatterns on TemperatureSensor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemperatureSensor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemperatureSensor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemperatureSensor value)  $default,){
final _that = this;
switch (_that) {
case _TemperatureSensor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemperatureSensor value)?  $default,){
final _that = this;
switch (_that) {
case _TemperatureSensor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double temperature, @JsonKey(name: 'measured_min_temp')  double measuredMinTemp, @JsonKey(name: 'measured_max_temp')  double measuredMaxTemp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemperatureSensor() when $default != null:
return $default(_that.name,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double temperature, @JsonKey(name: 'measured_min_temp')  double measuredMinTemp, @JsonKey(name: 'measured_max_temp')  double measuredMaxTemp)  $default,) {final _that = this;
switch (_that) {
case _TemperatureSensor():
return $default(_that.name,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double temperature, @JsonKey(name: 'measured_min_temp')  double measuredMinTemp, @JsonKey(name: 'measured_max_temp')  double measuredMaxTemp)?  $default,) {final _that = this;
switch (_that) {
case _TemperatureSensor() when $default != null:
return $default(_that.name,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _TemperatureSensor extends TemperatureSensor {
  const _TemperatureSensor({required this.name, this.temperature = 0.0, @JsonKey(name: 'measured_min_temp') this.measuredMinTemp = 0.0, @JsonKey(name: 'measured_max_temp') this.measuredMaxTemp = 0.0}): super._();
  factory _TemperatureSensor.fromJson(Map<String, dynamic> json) => _$TemperatureSensorFromJson(json);

@override final  String name;
@override@JsonKey() final  double temperature;
@override@JsonKey(name: 'measured_min_temp') final  double measuredMinTemp;
@override@JsonKey(name: 'measured_max_temp') final  double measuredMaxTemp;

/// Create a copy of TemperatureSensor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemperatureSensorCopyWith<_TemperatureSensor> get copyWith => __$TemperatureSensorCopyWithImpl<_TemperatureSensor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemperatureSensorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemperatureSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.measuredMinTemp, measuredMinTemp) || other.measuredMinTemp == measuredMinTemp)&&(identical(other.measuredMaxTemp, measuredMaxTemp) || other.measuredMaxTemp == measuredMaxTemp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,temperature,measuredMinTemp,measuredMaxTemp);

@override
String toString() {
  return 'TemperatureSensor(name: $name, temperature: $temperature, measuredMinTemp: $measuredMinTemp, measuredMaxTemp: $measuredMaxTemp)';
}


}

/// @nodoc
abstract mixin class _$TemperatureSensorCopyWith<$Res> implements $TemperatureSensorCopyWith<$Res> {
  factory _$TemperatureSensorCopyWith(_TemperatureSensor value, $Res Function(_TemperatureSensor) _then) = __$TemperatureSensorCopyWithImpl;
@override @useResult
$Res call({
 String name, double temperature,@JsonKey(name: 'measured_min_temp') double measuredMinTemp,@JsonKey(name: 'measured_max_temp') double measuredMaxTemp
});




}
/// @nodoc
class __$TemperatureSensorCopyWithImpl<$Res>
    implements _$TemperatureSensorCopyWith<$Res> {
  __$TemperatureSensorCopyWithImpl(this._self, this._then);

  final _TemperatureSensor _self;
  final $Res Function(_TemperatureSensor) _then;

/// Create a copy of TemperatureSensor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? temperature = null,Object? measuredMinTemp = null,Object? measuredMaxTemp = null,}) {
  return _then(_TemperatureSensor(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,measuredMinTemp: null == measuredMinTemp ? _self.measuredMinTemp : measuredMinTemp // ignore: cast_nullable_to_non_nullable
as double,measuredMaxTemp: null == measuredMaxTemp ? _self.measuredMaxTemp : measuredMaxTemp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
