// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_heater_generic.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigHeaterGeneric {

 String get name;// control/heaterPin/sensorType/maxPower are not used anywhere in MR.
 String? get control; String? get heaterPin; String? get sensorPin;// BME280 has no sensor pin since it uses I2C
 String? get sensorType; double? get maxPower; double get maxTemp; double get minTemp;
/// Create a copy of ConfigHeaterGeneric
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigHeaterGenericCopyWith<ConfigHeaterGeneric> get copyWith => _$ConfigHeaterGenericCopyWithImpl<ConfigHeaterGeneric>(this as ConfigHeaterGeneric, _$identity);

  /// Serializes this ConfigHeaterGeneric to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigHeaterGeneric&&(identical(other.name, name) || other.name == name)&&(identical(other.control, control) || other.control == control)&&(identical(other.heaterPin, heaterPin) || other.heaterPin == heaterPin)&&(identical(other.sensorPin, sensorPin) || other.sensorPin == sensorPin)&&(identical(other.sensorType, sensorType) || other.sensorType == sensorType)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,control,heaterPin,sensorPin,sensorType,maxPower,maxTemp,minTemp);

@override
String toString() {
  return 'ConfigHeaterGeneric(name: $name, control: $control, heaterPin: $heaterPin, sensorPin: $sensorPin, sensorType: $sensorType, maxPower: $maxPower, maxTemp: $maxTemp, minTemp: $minTemp)';
}


}

/// @nodoc
abstract mixin class $ConfigHeaterGenericCopyWith<$Res>  {
  factory $ConfigHeaterGenericCopyWith(ConfigHeaterGeneric value, $Res Function(ConfigHeaterGeneric) _then) = _$ConfigHeaterGenericCopyWithImpl;
@useResult
$Res call({
 String name, String? control, String? heaterPin, String? sensorPin, String? sensorType, double? maxPower, double maxTemp, double minTemp
});




}
/// @nodoc
class _$ConfigHeaterGenericCopyWithImpl<$Res>
    implements $ConfigHeaterGenericCopyWith<$Res> {
  _$ConfigHeaterGenericCopyWithImpl(this._self, this._then);

  final ConfigHeaterGeneric _self;
  final $Res Function(ConfigHeaterGeneric) _then;

/// Create a copy of ConfigHeaterGeneric
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? control = freezed,Object? heaterPin = freezed,Object? sensorPin = freezed,Object? sensorType = freezed,Object? maxPower = freezed,Object? maxTemp = null,Object? minTemp = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,control: freezed == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as String?,heaterPin: freezed == heaterPin ? _self.heaterPin : heaterPin // ignore: cast_nullable_to_non_nullable
as String?,sensorPin: freezed == sensorPin ? _self.sensorPin : sensorPin // ignore: cast_nullable_to_non_nullable
as String?,sensorType: freezed == sensorType ? _self.sensorType : sensorType // ignore: cast_nullable_to_non_nullable
as String?,maxPower: freezed == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double?,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigHeaterGeneric].
extension ConfigHeaterGenericPatterns on ConfigHeaterGeneric {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigHeaterGeneric value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigHeaterGeneric() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigHeaterGeneric value)  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterGeneric():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigHeaterGeneric value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterGeneric() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? control,  String? heaterPin,  String? sensorPin,  String? sensorType,  double? maxPower,  double maxTemp,  double minTemp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigHeaterGeneric() when $default != null:
return $default(_that.name,_that.control,_that.heaterPin,_that.sensorPin,_that.sensorType,_that.maxPower,_that.maxTemp,_that.minTemp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? control,  String? heaterPin,  String? sensorPin,  String? sensorType,  double? maxPower,  double maxTemp,  double minTemp)  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterGeneric():
return $default(_that.name,_that.control,_that.heaterPin,_that.sensorPin,_that.sensorType,_that.maxPower,_that.maxTemp,_that.minTemp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? control,  String? heaterPin,  String? sensorPin,  String? sensorType,  double? maxPower,  double maxTemp,  double minTemp)?  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterGeneric() when $default != null:
return $default(_that.name,_that.control,_that.heaterPin,_that.sensorPin,_that.sensorType,_that.maxPower,_that.maxTemp,_that.minTemp);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigHeaterGeneric implements ConfigHeaterGeneric {
  const _ConfigHeaterGeneric({required this.name, this.control, this.heaterPin, this.sensorPin, this.sensorType, this.maxPower, required this.maxTemp, required this.minTemp});
  factory _ConfigHeaterGeneric.fromJson(Map<String, dynamic> json) => _$ConfigHeaterGenericFromJson(json);

@override final  String name;
// control/heaterPin/sensorType/maxPower are not used anywhere in MR.
@override final  String? control;
@override final  String? heaterPin;
@override final  String? sensorPin;
// BME280 has no sensor pin since it uses I2C
@override final  String? sensorType;
@override final  double? maxPower;
@override final  double maxTemp;
@override final  double minTemp;

/// Create a copy of ConfigHeaterGeneric
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigHeaterGenericCopyWith<_ConfigHeaterGeneric> get copyWith => __$ConfigHeaterGenericCopyWithImpl<_ConfigHeaterGeneric>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigHeaterGenericToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigHeaterGeneric&&(identical(other.name, name) || other.name == name)&&(identical(other.control, control) || other.control == control)&&(identical(other.heaterPin, heaterPin) || other.heaterPin == heaterPin)&&(identical(other.sensorPin, sensorPin) || other.sensorPin == sensorPin)&&(identical(other.sensorType, sensorType) || other.sensorType == sensorType)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,control,heaterPin,sensorPin,sensorType,maxPower,maxTemp,minTemp);

@override
String toString() {
  return 'ConfigHeaterGeneric(name: $name, control: $control, heaterPin: $heaterPin, sensorPin: $sensorPin, sensorType: $sensorType, maxPower: $maxPower, maxTemp: $maxTemp, minTemp: $minTemp)';
}


}

/// @nodoc
abstract mixin class _$ConfigHeaterGenericCopyWith<$Res> implements $ConfigHeaterGenericCopyWith<$Res> {
  factory _$ConfigHeaterGenericCopyWith(_ConfigHeaterGeneric value, $Res Function(_ConfigHeaterGeneric) _then) = __$ConfigHeaterGenericCopyWithImpl;
@override @useResult
$Res call({
 String name, String? control, String? heaterPin, String? sensorPin, String? sensorType, double? maxPower, double maxTemp, double minTemp
});




}
/// @nodoc
class __$ConfigHeaterGenericCopyWithImpl<$Res>
    implements _$ConfigHeaterGenericCopyWith<$Res> {
  __$ConfigHeaterGenericCopyWithImpl(this._self, this._then);

  final _ConfigHeaterGeneric _self;
  final $Res Function(_ConfigHeaterGeneric) _then;

/// Create a copy of ConfigHeaterGeneric
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? control = freezed,Object? heaterPin = freezed,Object? sensorPin = freezed,Object? sensorType = freezed,Object? maxPower = freezed,Object? maxTemp = null,Object? minTemp = null,}) {
  return _then(_ConfigHeaterGeneric(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,control: freezed == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as String?,heaterPin: freezed == heaterPin ? _self.heaterPin : heaterPin // ignore: cast_nullable_to_non_nullable
as String?,sensorPin: freezed == sensorPin ? _self.sensorPin : sensorPin // ignore: cast_nullable_to_non_nullable
as String?,sensorType: freezed == sensorType ? _self.sensorType : sensorType // ignore: cast_nullable_to_non_nullable
as String?,maxPower: freezed == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double?,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
