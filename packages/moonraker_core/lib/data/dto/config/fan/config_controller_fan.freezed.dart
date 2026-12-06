// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_controller_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigControllerFan {

 String get name; String? get pin;// Not used anywhere in MR.
 double get maxPower; double get shutdownSpeed; double get cycleTime; bool get hardwarePwm; double get kickStartTime; double get offBelow; String? get tachometerPin; int? get tachometerPpr; double? get tachometerPollInterval; String? get enablePin; double get fanSpeed; int get idleTimeout; double get idleSpeed; List<String> get heater; List<String> get stepper;
/// Create a copy of ConfigControllerFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigControllerFanCopyWith<ConfigControllerFan> get copyWith => _$ConfigControllerFanCopyWithImpl<ConfigControllerFan>(this as ConfigControllerFan, _$identity);

  /// Serializes this ConfigControllerFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigControllerFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.fanSpeed, fanSpeed) || other.fanSpeed == fanSpeed)&&(identical(other.idleTimeout, idleTimeout) || other.idleTimeout == idleTimeout)&&(identical(other.idleSpeed, idleSpeed) || other.idleSpeed == idleSpeed)&&const DeepCollectionEquality().equals(other.heater, heater)&&const DeepCollectionEquality().equals(other.stepper, stepper));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,fanSpeed,idleTimeout,idleSpeed,const DeepCollectionEquality().hash(heater),const DeepCollectionEquality().hash(stepper));

@override
String toString() {
  return 'ConfigControllerFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, fanSpeed: $fanSpeed, idleTimeout: $idleTimeout, idleSpeed: $idleSpeed, heater: $heater, stepper: $stepper)';
}


}

/// @nodoc
abstract mixin class $ConfigControllerFanCopyWith<$Res>  {
  factory $ConfigControllerFanCopyWith(ConfigControllerFan value, $Res Function(ConfigControllerFan) _then) = _$ConfigControllerFanCopyWithImpl;
@useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin, double fanSpeed, int idleTimeout, double idleSpeed, List<String> heater, List<String> stepper
});




}
/// @nodoc
class _$ConfigControllerFanCopyWithImpl<$Res>
    implements $ConfigControllerFanCopyWith<$Res> {
  _$ConfigControllerFanCopyWithImpl(this._self, this._then);

  final ConfigControllerFan _self;
  final $Res Function(ConfigControllerFan) _then;

/// Create a copy of ConfigControllerFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? fanSpeed = null,Object? idleTimeout = null,Object? idleSpeed = null,Object? heater = null,Object? stepper = null,}) {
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
as String?,fanSpeed: null == fanSpeed ? _self.fanSpeed : fanSpeed // ignore: cast_nullable_to_non_nullable
as double,idleTimeout: null == idleTimeout ? _self.idleTimeout : idleTimeout // ignore: cast_nullable_to_non_nullable
as int,idleSpeed: null == idleSpeed ? _self.idleSpeed : idleSpeed // ignore: cast_nullable_to_non_nullable
as double,heater: null == heater ? _self.heater : heater // ignore: cast_nullable_to_non_nullable
as List<String>,stepper: null == stepper ? _self.stepper : stepper // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigControllerFan].
extension ConfigControllerFanPatterns on ConfigControllerFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigControllerFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigControllerFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigControllerFan value)  $default,){
final _that = this;
switch (_that) {
case _ConfigControllerFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigControllerFan value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigControllerFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double fanSpeed,  int idleTimeout,  double idleSpeed,  List<String> heater,  List<String> stepper)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigControllerFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.fanSpeed,_that.idleTimeout,_that.idleSpeed,_that.heater,_that.stepper);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double fanSpeed,  int idleTimeout,  double idleSpeed,  List<String> heater,  List<String> stepper)  $default,) {final _that = this;
switch (_that) {
case _ConfigControllerFan():
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.fanSpeed,_that.idleTimeout,_that.idleSpeed,_that.heater,_that.stepper);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double fanSpeed,  int idleTimeout,  double idleSpeed,  List<String> heater,  List<String> stepper)?  $default,) {final _that = this;
switch (_that) {
case _ConfigControllerFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.fanSpeed,_that.idleTimeout,_that.idleSpeed,_that.heater,_that.stepper);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigControllerFan extends ConfigControllerFan {
  const _ConfigControllerFan({required this.name, this.pin, this.maxPower = 1, this.shutdownSpeed = 0, this.cycleTime = 0.010, this.hardwarePwm = false, this.kickStartTime = 0.100, this.offBelow = 0, this.tachometerPin, this.tachometerPpr = 2, this.tachometerPollInterval = 0.0015, this.enablePin, this.fanSpeed = 1, this.idleTimeout = 30, this.idleSpeed = 1.0, final  List<String> heater = const [], final  List<String> stepper = const []}): _heater = heater,_stepper = stepper,super._();
  factory _ConfigControllerFan.fromJson(Map<String, dynamic> json) => _$ConfigControllerFanFromJson(json);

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
@override@JsonKey() final  double fanSpeed;
@override@JsonKey() final  int idleTimeout;
@override@JsonKey() final  double idleSpeed;
 final  List<String> _heater;
@override@JsonKey() List<String> get heater {
  if (_heater is EqualUnmodifiableListView) return _heater;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_heater);
}

 final  List<String> _stepper;
@override@JsonKey() List<String> get stepper {
  if (_stepper is EqualUnmodifiableListView) return _stepper;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stepper);
}


/// Create a copy of ConfigControllerFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigControllerFanCopyWith<_ConfigControllerFan> get copyWith => __$ConfigControllerFanCopyWithImpl<_ConfigControllerFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigControllerFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigControllerFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.fanSpeed, fanSpeed) || other.fanSpeed == fanSpeed)&&(identical(other.idleTimeout, idleTimeout) || other.idleTimeout == idleTimeout)&&(identical(other.idleSpeed, idleSpeed) || other.idleSpeed == idleSpeed)&&const DeepCollectionEquality().equals(other._heater, _heater)&&const DeepCollectionEquality().equals(other._stepper, _stepper));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,fanSpeed,idleTimeout,idleSpeed,const DeepCollectionEquality().hash(_heater),const DeepCollectionEquality().hash(_stepper));

@override
String toString() {
  return 'ConfigControllerFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, fanSpeed: $fanSpeed, idleTimeout: $idleTimeout, idleSpeed: $idleSpeed, heater: $heater, stepper: $stepper)';
}


}

/// @nodoc
abstract mixin class _$ConfigControllerFanCopyWith<$Res> implements $ConfigControllerFanCopyWith<$Res> {
  factory _$ConfigControllerFanCopyWith(_ConfigControllerFan value, $Res Function(_ConfigControllerFan) _then) = __$ConfigControllerFanCopyWithImpl;
@override @useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin, double fanSpeed, int idleTimeout, double idleSpeed, List<String> heater, List<String> stepper
});




}
/// @nodoc
class __$ConfigControllerFanCopyWithImpl<$Res>
    implements _$ConfigControllerFanCopyWith<$Res> {
  __$ConfigControllerFanCopyWithImpl(this._self, this._then);

  final _ConfigControllerFan _self;
  final $Res Function(_ConfigControllerFan) _then;

/// Create a copy of ConfigControllerFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? fanSpeed = null,Object? idleTimeout = null,Object? idleSpeed = null,Object? heater = null,Object? stepper = null,}) {
  return _then(_ConfigControllerFan(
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
as String?,fanSpeed: null == fanSpeed ? _self.fanSpeed : fanSpeed // ignore: cast_nullable_to_non_nullable
as double,idleTimeout: null == idleTimeout ? _self.idleTimeout : idleTimeout // ignore: cast_nullable_to_non_nullable
as int,idleSpeed: null == idleSpeed ? _self.idleSpeed : idleSpeed // ignore: cast_nullable_to_non_nullable
as double,heater: null == heater ? _self._heater : heater // ignore: cast_nullable_to_non_nullable
as List<String>,stepper: null == stepper ? _self._stepper : stepper // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
