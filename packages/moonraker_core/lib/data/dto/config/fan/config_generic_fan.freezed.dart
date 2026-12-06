// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_generic_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigGenericFan {

 String get name; String? get pin;// Not used anywhere in MR.
 double get maxPower; double get shutdownSpeed; double get cycleTime; bool get hardwarePwm; double get kickStartTime; double get offBelow; String? get tachometerPin; int? get tachometerPpr; double? get tachometerPollInterval; String? get enablePin;
/// Create a copy of ConfigGenericFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigGenericFanCopyWith<ConfigGenericFan> get copyWith => _$ConfigGenericFanCopyWithImpl<ConfigGenericFan>(this as ConfigGenericFan, _$identity);

  /// Serializes this ConfigGenericFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigGenericFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin);

@override
String toString() {
  return 'ConfigGenericFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin)';
}


}

/// @nodoc
abstract mixin class $ConfigGenericFanCopyWith<$Res>  {
  factory $ConfigGenericFanCopyWith(ConfigGenericFan value, $Res Function(ConfigGenericFan) _then) = _$ConfigGenericFanCopyWithImpl;
@useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin
});




}
/// @nodoc
class _$ConfigGenericFanCopyWithImpl<$Res>
    implements $ConfigGenericFanCopyWith<$Res> {
  _$ConfigGenericFanCopyWithImpl(this._self, this._then);

  final ConfigGenericFan _self;
  final $Res Function(ConfigGenericFan) _then;

/// Create a copy of ConfigGenericFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,}) {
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
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigGenericFan].
extension ConfigGenericFanPatterns on ConfigGenericFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigGenericFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigGenericFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigGenericFan value)  $default,){
final _that = this;
switch (_that) {
case _ConfigGenericFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigGenericFan value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigGenericFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigGenericFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)  $default,) {final _that = this;
switch (_that) {
case _ConfigGenericFan():
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin)?  $default,) {final _that = this;
switch (_that) {
case _ConfigGenericFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigGenericFan extends ConfigGenericFan {
  const _ConfigGenericFan({required this.name, this.pin, this.maxPower = 1, this.shutdownSpeed = 0, this.cycleTime = 0.010, this.hardwarePwm = false, this.kickStartTime = 0.100, this.offBelow = 0, this.tachometerPin, this.tachometerPpr = 2, this.tachometerPollInterval = 0.0015, this.enablePin}): super._();
  factory _ConfigGenericFan.fromJson(Map<String, dynamic> json) => _$ConfigGenericFanFromJson(json);

@override final  String name;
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

/// Create a copy of ConfigGenericFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigGenericFanCopyWith<_ConfigGenericFan> get copyWith => __$ConfigGenericFanCopyWithImpl<_ConfigGenericFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigGenericFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigGenericFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin);

@override
String toString() {
  return 'ConfigGenericFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin)';
}


}

/// @nodoc
abstract mixin class _$ConfigGenericFanCopyWith<$Res> implements $ConfigGenericFanCopyWith<$Res> {
  factory _$ConfigGenericFanCopyWith(_ConfigGenericFan value, $Res Function(_ConfigGenericFan) _then) = __$ConfigGenericFanCopyWithImpl;
@override @useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin
});




}
/// @nodoc
class __$ConfigGenericFanCopyWithImpl<$Res>
    implements _$ConfigGenericFanCopyWith<$Res> {
  __$ConfigGenericFanCopyWithImpl(this._self, this._then);

  final _ConfigGenericFan _self;
  final $Res Function(_ConfigGenericFan) _then;

/// Create a copy of ConfigGenericFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,}) {
  return _then(_ConfigGenericFan(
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
as String?,
  ));
}


}

// dart format on
