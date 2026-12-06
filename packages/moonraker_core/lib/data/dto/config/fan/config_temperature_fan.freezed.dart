// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_temperature_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigTemperatureFan {

 String get name; String? get pin;// Not used anywhere in MR.
@JsonKey(name: 'max_power') double get maxPower;@JsonKey(name: 'shutdown_speed') double get shutdownSpeed;@JsonKey(name: 'cycle_time') double get cycleTime;@JsonKey(name: 'hardware_pwm') bool get hardwarePwm;@JsonKey(name: 'kick_start_time') double get kickStartTime;@JsonKey(name: 'off_below') double get offBelow;@JsonKey(name: 'tachometer_pin') String? get tachometerPin;@JsonKey(name: 'tachometer_ppr') int? get tachometerPpr;@JsonKey(name: 'tachometer_poll_interval') double? get tachometerPollInterval;@JsonKey(name: 'enable_pin') String? get enablePin;@JsonKey(name: 'min_temp') double get minTemp;@JsonKey(name: 'max_temp') double get maxTemp;@JsonKey(name: 'target_temp') double get targetTemp;@JsonKey(name: 'max_speed') double get maxSpeed;@JsonKey(name: 'min_speed') double get minSpeed;
/// Create a copy of ConfigTemperatureFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigTemperatureFanCopyWith<ConfigTemperatureFan> get copyWith => _$ConfigTemperatureFanCopyWithImpl<ConfigTemperatureFan>(this as ConfigTemperatureFan, _$identity);

  /// Serializes this ConfigTemperatureFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigTemperatureFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.targetTemp, targetTemp) || other.targetTemp == targetTemp)&&(identical(other.maxSpeed, maxSpeed) || other.maxSpeed == maxSpeed)&&(identical(other.minSpeed, minSpeed) || other.minSpeed == minSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,minTemp,maxTemp,targetTemp,maxSpeed,minSpeed);

@override
String toString() {
  return 'ConfigTemperatureFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, minTemp: $minTemp, maxTemp: $maxTemp, targetTemp: $targetTemp, maxSpeed: $maxSpeed, minSpeed: $minSpeed)';
}


}

/// @nodoc
abstract mixin class $ConfigTemperatureFanCopyWith<$Res>  {
  factory $ConfigTemperatureFanCopyWith(ConfigTemperatureFan value, $Res Function(ConfigTemperatureFan) _then) = _$ConfigTemperatureFanCopyWithImpl;
@useResult
$Res call({
 String name, String? pin,@JsonKey(name: 'max_power') double maxPower,@JsonKey(name: 'shutdown_speed') double shutdownSpeed,@JsonKey(name: 'cycle_time') double cycleTime,@JsonKey(name: 'hardware_pwm') bool hardwarePwm,@JsonKey(name: 'kick_start_time') double kickStartTime,@JsonKey(name: 'off_below') double offBelow,@JsonKey(name: 'tachometer_pin') String? tachometerPin,@JsonKey(name: 'tachometer_ppr') int? tachometerPpr,@JsonKey(name: 'tachometer_poll_interval') double? tachometerPollInterval,@JsonKey(name: 'enable_pin') String? enablePin,@JsonKey(name: 'min_temp') double minTemp,@JsonKey(name: 'max_temp') double maxTemp,@JsonKey(name: 'target_temp') double targetTemp,@JsonKey(name: 'max_speed') double maxSpeed,@JsonKey(name: 'min_speed') double minSpeed
});




}
/// @nodoc
class _$ConfigTemperatureFanCopyWithImpl<$Res>
    implements $ConfigTemperatureFanCopyWith<$Res> {
  _$ConfigTemperatureFanCopyWithImpl(this._self, this._then);

  final ConfigTemperatureFan _self;
  final $Res Function(ConfigTemperatureFan) _then;

/// Create a copy of ConfigTemperatureFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? minTemp = null,Object? maxTemp = null,Object? targetTemp = null,Object? maxSpeed = null,Object? minSpeed = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String?,maxPower: null == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double,shutdownSpeed: null == shutdownSpeed ? _self.shutdownSpeed : shutdownSpeed // ignore: cast_nullable_to_non_nullable
as double,cycleTime: null == cycleTime ? _self.cycleTime : cycleTime // ignore: cast_nullable_to_non_nullable
as double,hardwarePwm: null == hardwarePwm ? _self.hardwarePwm : hardwarePwm // ignore: cast_nullable_to_non_nullable
as bool,kickStartTime: null == kickStartTime ? _self.kickStartTime : kickStartTime // ignore: cast_nullable_to_non_nullable
as double,offBelow: null == offBelow ? _self.offBelow : offBelow // ignore: cast_nullable_to_non_nullable
as double,tachometerPin: freezed == tachometerPin ? _self.tachometerPin : tachometerPin // ignore: cast_nullable_to_non_nullable
as String?,tachometerPpr: freezed == tachometerPpr ? _self.tachometerPpr : tachometerPpr // ignore: cast_nullable_to_non_nullable
as int?,tachometerPollInterval: freezed == tachometerPollInterval ? _self.tachometerPollInterval : tachometerPollInterval // ignore: cast_nullable_to_non_nullable
as double?,enablePin: freezed == enablePin ? _self.enablePin : enablePin // ignore: cast_nullable_to_non_nullable
as String?,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,targetTemp: null == targetTemp ? _self.targetTemp : targetTemp // ignore: cast_nullable_to_non_nullable
as double,maxSpeed: null == maxSpeed ? _self.maxSpeed : maxSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeed: null == minSpeed ? _self.minSpeed : minSpeed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigTemperatureFan].
extension ConfigTemperatureFanPatterns on ConfigTemperatureFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigTemperatureFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigTemperatureFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigTemperatureFan value)  $default,){
final _that = this;
switch (_that) {
case _ConfigTemperatureFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigTemperatureFan value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigTemperatureFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? pin, @JsonKey(name: 'max_power')  double maxPower, @JsonKey(name: 'shutdown_speed')  double shutdownSpeed, @JsonKey(name: 'cycle_time')  double cycleTime, @JsonKey(name: 'hardware_pwm')  bool hardwarePwm, @JsonKey(name: 'kick_start_time')  double kickStartTime, @JsonKey(name: 'off_below')  double offBelow, @JsonKey(name: 'tachometer_pin')  String? tachometerPin, @JsonKey(name: 'tachometer_ppr')  int? tachometerPpr, @JsonKey(name: 'tachometer_poll_interval')  double? tachometerPollInterval, @JsonKey(name: 'enable_pin')  String? enablePin, @JsonKey(name: 'min_temp')  double minTemp, @JsonKey(name: 'max_temp')  double maxTemp, @JsonKey(name: 'target_temp')  double targetTemp, @JsonKey(name: 'max_speed')  double maxSpeed, @JsonKey(name: 'min_speed')  double minSpeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigTemperatureFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.minTemp,_that.maxTemp,_that.targetTemp,_that.maxSpeed,_that.minSpeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? pin, @JsonKey(name: 'max_power')  double maxPower, @JsonKey(name: 'shutdown_speed')  double shutdownSpeed, @JsonKey(name: 'cycle_time')  double cycleTime, @JsonKey(name: 'hardware_pwm')  bool hardwarePwm, @JsonKey(name: 'kick_start_time')  double kickStartTime, @JsonKey(name: 'off_below')  double offBelow, @JsonKey(name: 'tachometer_pin')  String? tachometerPin, @JsonKey(name: 'tachometer_ppr')  int? tachometerPpr, @JsonKey(name: 'tachometer_poll_interval')  double? tachometerPollInterval, @JsonKey(name: 'enable_pin')  String? enablePin, @JsonKey(name: 'min_temp')  double minTemp, @JsonKey(name: 'max_temp')  double maxTemp, @JsonKey(name: 'target_temp')  double targetTemp, @JsonKey(name: 'max_speed')  double maxSpeed, @JsonKey(name: 'min_speed')  double minSpeed)  $default,) {final _that = this;
switch (_that) {
case _ConfigTemperatureFan():
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.minTemp,_that.maxTemp,_that.targetTemp,_that.maxSpeed,_that.minSpeed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? pin, @JsonKey(name: 'max_power')  double maxPower, @JsonKey(name: 'shutdown_speed')  double shutdownSpeed, @JsonKey(name: 'cycle_time')  double cycleTime, @JsonKey(name: 'hardware_pwm')  bool hardwarePwm, @JsonKey(name: 'kick_start_time')  double kickStartTime, @JsonKey(name: 'off_below')  double offBelow, @JsonKey(name: 'tachometer_pin')  String? tachometerPin, @JsonKey(name: 'tachometer_ppr')  int? tachometerPpr, @JsonKey(name: 'tachometer_poll_interval')  double? tachometerPollInterval, @JsonKey(name: 'enable_pin')  String? enablePin, @JsonKey(name: 'min_temp')  double minTemp, @JsonKey(name: 'max_temp')  double maxTemp, @JsonKey(name: 'target_temp')  double targetTemp, @JsonKey(name: 'max_speed')  double maxSpeed, @JsonKey(name: 'min_speed')  double minSpeed)?  $default,) {final _that = this;
switch (_that) {
case _ConfigTemperatureFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.minTemp,_that.maxTemp,_that.targetTemp,_that.maxSpeed,_that.minSpeed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
@StringDoubleConverter()
class _ConfigTemperatureFan extends ConfigTemperatureFan {
  const _ConfigTemperatureFan({required this.name, this.pin, @JsonKey(name: 'max_power') this.maxPower = 1, @JsonKey(name: 'shutdown_speed') this.shutdownSpeed = 0, @JsonKey(name: 'cycle_time') this.cycleTime = 0.010, @JsonKey(name: 'hardware_pwm') this.hardwarePwm = false, @JsonKey(name: 'kick_start_time') this.kickStartTime = 0.100, @JsonKey(name: 'off_below') this.offBelow = 0, @JsonKey(name: 'tachometer_pin') this.tachometerPin, @JsonKey(name: 'tachometer_ppr') this.tachometerPpr = 2, @JsonKey(name: 'tachometer_poll_interval') this.tachometerPollInterval = 0.0015, @JsonKey(name: 'enable_pin') this.enablePin, @JsonKey(name: 'min_temp') this.minTemp = 0, @JsonKey(name: 'max_temp') this.maxTemp = 50, @JsonKey(name: 'target_temp') this.targetTemp = 40, @JsonKey(name: 'max_speed') this.maxSpeed = 1, @JsonKey(name: 'min_speed') this.minSpeed = 0.3}): super._();
  factory _ConfigTemperatureFan.fromJson(Map<String, dynamic> json) => _$ConfigTemperatureFanFromJson(json);

@override final  String name;
@override final  String? pin;
// Not used anywhere in MR.
@override@JsonKey(name: 'max_power') final  double maxPower;
@override@JsonKey(name: 'shutdown_speed') final  double shutdownSpeed;
@override@JsonKey(name: 'cycle_time') final  double cycleTime;
@override@JsonKey(name: 'hardware_pwm') final  bool hardwarePwm;
@override@JsonKey(name: 'kick_start_time') final  double kickStartTime;
@override@JsonKey(name: 'off_below') final  double offBelow;
@override@JsonKey(name: 'tachometer_pin') final  String? tachometerPin;
@override@JsonKey(name: 'tachometer_ppr') final  int? tachometerPpr;
@override@JsonKey(name: 'tachometer_poll_interval') final  double? tachometerPollInterval;
@override@JsonKey(name: 'enable_pin') final  String? enablePin;
@override@JsonKey(name: 'min_temp') final  double minTemp;
@override@JsonKey(name: 'max_temp') final  double maxTemp;
@override@JsonKey(name: 'target_temp') final  double targetTemp;
@override@JsonKey(name: 'max_speed') final  double maxSpeed;
@override@JsonKey(name: 'min_speed') final  double minSpeed;

/// Create a copy of ConfigTemperatureFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigTemperatureFanCopyWith<_ConfigTemperatureFan> get copyWith => __$ConfigTemperatureFanCopyWithImpl<_ConfigTemperatureFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigTemperatureFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigTemperatureFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.targetTemp, targetTemp) || other.targetTemp == targetTemp)&&(identical(other.maxSpeed, maxSpeed) || other.maxSpeed == maxSpeed)&&(identical(other.minSpeed, minSpeed) || other.minSpeed == minSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,minTemp,maxTemp,targetTemp,maxSpeed,minSpeed);

@override
String toString() {
  return 'ConfigTemperatureFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, minTemp: $minTemp, maxTemp: $maxTemp, targetTemp: $targetTemp, maxSpeed: $maxSpeed, minSpeed: $minSpeed)';
}


}

/// @nodoc
abstract mixin class _$ConfigTemperatureFanCopyWith<$Res> implements $ConfigTemperatureFanCopyWith<$Res> {
  factory _$ConfigTemperatureFanCopyWith(_ConfigTemperatureFan value, $Res Function(_ConfigTemperatureFan) _then) = __$ConfigTemperatureFanCopyWithImpl;
@override @useResult
$Res call({
 String name, String? pin,@JsonKey(name: 'max_power') double maxPower,@JsonKey(name: 'shutdown_speed') double shutdownSpeed,@JsonKey(name: 'cycle_time') double cycleTime,@JsonKey(name: 'hardware_pwm') bool hardwarePwm,@JsonKey(name: 'kick_start_time') double kickStartTime,@JsonKey(name: 'off_below') double offBelow,@JsonKey(name: 'tachometer_pin') String? tachometerPin,@JsonKey(name: 'tachometer_ppr') int? tachometerPpr,@JsonKey(name: 'tachometer_poll_interval') double? tachometerPollInterval,@JsonKey(name: 'enable_pin') String? enablePin,@JsonKey(name: 'min_temp') double minTemp,@JsonKey(name: 'max_temp') double maxTemp,@JsonKey(name: 'target_temp') double targetTemp,@JsonKey(name: 'max_speed') double maxSpeed,@JsonKey(name: 'min_speed') double minSpeed
});




}
/// @nodoc
class __$ConfigTemperatureFanCopyWithImpl<$Res>
    implements _$ConfigTemperatureFanCopyWith<$Res> {
  __$ConfigTemperatureFanCopyWithImpl(this._self, this._then);

  final _ConfigTemperatureFan _self;
  final $Res Function(_ConfigTemperatureFan) _then;

/// Create a copy of ConfigTemperatureFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? minTemp = null,Object? maxTemp = null,Object? targetTemp = null,Object? maxSpeed = null,Object? minSpeed = null,}) {
  return _then(_ConfigTemperatureFan(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String?,maxPower: null == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double,shutdownSpeed: null == shutdownSpeed ? _self.shutdownSpeed : shutdownSpeed // ignore: cast_nullable_to_non_nullable
as double,cycleTime: null == cycleTime ? _self.cycleTime : cycleTime // ignore: cast_nullable_to_non_nullable
as double,hardwarePwm: null == hardwarePwm ? _self.hardwarePwm : hardwarePwm // ignore: cast_nullable_to_non_nullable
as bool,kickStartTime: null == kickStartTime ? _self.kickStartTime : kickStartTime // ignore: cast_nullable_to_non_nullable
as double,offBelow: null == offBelow ? _self.offBelow : offBelow // ignore: cast_nullable_to_non_nullable
as double,tachometerPin: freezed == tachometerPin ? _self.tachometerPin : tachometerPin // ignore: cast_nullable_to_non_nullable
as String?,tachometerPpr: freezed == tachometerPpr ? _self.tachometerPpr : tachometerPpr // ignore: cast_nullable_to_non_nullable
as int?,tachometerPollInterval: freezed == tachometerPollInterval ? _self.tachometerPollInterval : tachometerPollInterval // ignore: cast_nullable_to_non_nullable
as double?,enablePin: freezed == enablePin ? _self.enablePin : enablePin // ignore: cast_nullable_to_non_nullable
as String?,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,targetTemp: null == targetTemp ? _self.targetTemp : targetTemp // ignore: cast_nullable_to_non_nullable
as double,maxSpeed: null == maxSpeed ? _self.maxSpeed : maxSpeed // ignore: cast_nullable_to_non_nullable
as double,minSpeed: null == minSpeed ? _self.minSpeed : minSpeed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
