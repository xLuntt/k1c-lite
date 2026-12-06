// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_print_cooling_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigPrintCoolingFan {

 String? get pin;// Not used anywhere in MR.
 double get maxPower; double get shutdownSpeed; double get cycleTime; bool get hardwarePwm; double get kickStartTime; double get offBelow; String? get tachometerPin; int? get tachometerPpr; double? get tachometerPollInterval; String? get enablePin;
/// Create a copy of ConfigPrintCoolingFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigPrintCoolingFanCopyWith<ConfigPrintCoolingFan> get copyWith => _$ConfigPrintCoolingFanCopyWithImpl<ConfigPrintCoolingFan>(this as ConfigPrintCoolingFan, _$identity);

  /// Serializes this ConfigPrintCoolingFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigPrintCoolingFan&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin);

@override
String toString() {
  return 'ConfigPrintCoolingFan(pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin)';
}


}

/// @nodoc
abstract mixin class $ConfigPrintCoolingFanCopyWith<$Res>  {
  factory $ConfigPrintCoolingFanCopyWith(ConfigPrintCoolingFan value, $Res Function(ConfigPrintCoolingFan) _then) = _$ConfigPrintCoolingFanCopyWithImpl;
@useResult
$Res call({
 String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin
});




}
/// @nodoc
class _$ConfigPrintCoolingFanCopyWithImpl<$Res>
    implements $ConfigPrintCoolingFanCopyWith<$Res> {
  _$ConfigPrintCoolingFanCopyWithImpl(this._self, this._then);

  final ConfigPrintCoolingFan _self;
  final $Res Function(ConfigPrintCoolingFan) _then;

/// Create a copy of ConfigPrintCoolingFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,}) {
  return _then(_self.copyWith(
pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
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
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigPrintCoolingFan].
extension ConfigPrintCoolingFanPatterns on ConfigPrintCoolingFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigPrintCoolingFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigPrintCoolingFan value)  $default,){
final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigPrintCoolingFan value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan() when $default != null:
return $default(_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)  $default,) {final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan():
return $default(_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)?  $default,) {final _that = this;
switch (_that) {
case _ConfigPrintCoolingFan() when $default != null:
return $default(_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigPrintCoolingFan extends ConfigPrintCoolingFan {
  const _ConfigPrintCoolingFan({this.pin, this.maxPower = 1, this.shutdownSpeed = 0, this.cycleTime = 0.010, this.hardwarePwm = false, this.kickStartTime = 0.100, this.offBelow = 0, this.tachometerPin, this.tachometerPpr = 2, this.tachometerPollInterval = 0.0015, this.enablePin}): super._();
  factory _ConfigPrintCoolingFan.fromJson(Map<String, dynamic> json) => _$ConfigPrintCoolingFanFromJson(json);

@override final  String? pin;
// Not used anywhere in MR.
@override@JsonKey() final  double maxPower;
@override@JsonKey() final  double shutdownSpeed;
@override@JsonKey() final  double cycleTime;
@override@JsonKey() final  bool hardwarePwm;
@override@JsonKey() final  double kickStartTime;
@override@JsonKey() final  double offBelow;
@override final  String? tachometerPin;
@override@JsonKey() final  int? tachometerPpr;
@override@JsonKey() final  double? tachometerPollInterval;
@override final  String? enablePin;

/// Create a copy of ConfigPrintCoolingFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigPrintCoolingFanCopyWith<_ConfigPrintCoolingFan> get copyWith => __$ConfigPrintCoolingFanCopyWithImpl<_ConfigPrintCoolingFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigPrintCoolingFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigPrintCoolingFan&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin);

@override
String toString() {
  return 'ConfigPrintCoolingFan(pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin)';
}


}

/// @nodoc
abstract mixin class _$ConfigPrintCoolingFanCopyWith<$Res> implements $ConfigPrintCoolingFanCopyWith<$Res> {
  factory _$ConfigPrintCoolingFanCopyWith(_ConfigPrintCoolingFan value, $Res Function(_ConfigPrintCoolingFan) _then) = __$ConfigPrintCoolingFanCopyWithImpl;
@override @useResult
$Res call({
 String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin
});




}
/// @nodoc
class __$ConfigPrintCoolingFanCopyWithImpl<$Res>
    implements _$ConfigPrintCoolingFanCopyWith<$Res> {
  __$ConfigPrintCoolingFanCopyWithImpl(this._self, this._then);

  final _ConfigPrintCoolingFan _self;
  final $Res Function(_ConfigPrintCoolingFan) _then;

/// Create a copy of ConfigPrintCoolingFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,}) {
  return _then(_ConfigPrintCoolingFan(
pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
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
as String?,
  ));
}


}

// dart format on
