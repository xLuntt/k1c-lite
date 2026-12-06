// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_heater_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigHeaterFan {

 String get name; String? get pin;// Not used anywhere in MR.
 double get maxPower; double get shutdownSpeed; double get cycleTime; bool get hardwarePwm; double get kickStartTime; double get offBelow; String? get tachometerPin; int? get tachometerPpr; double? get tachometerPollInterval; String? get enablePin; double get heaterTemp; double get fanSpeed; List<String> get heater;
/// Create a copy of ConfigHeaterFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigHeaterFanCopyWith<ConfigHeaterFan> get copyWith => _$ConfigHeaterFanCopyWithImpl<ConfigHeaterFan>(this as ConfigHeaterFan, _$identity);

  /// Serializes this ConfigHeaterFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigHeaterFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.heaterTemp, heaterTemp) || other.heaterTemp == heaterTemp)&&(identical(other.fanSpeed, fanSpeed) || other.fanSpeed == fanSpeed)&&const DeepCollectionEquality().equals(other.heater, heater));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,heaterTemp,fanSpeed,const DeepCollectionEquality().hash(heater));

@override
String toString() {
  return 'ConfigHeaterFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, heaterTemp: $heaterTemp, fanSpeed: $fanSpeed, heater: $heater)';
}


}

/// @nodoc
abstract mixin class $ConfigHeaterFanCopyWith<$Res>  {
  factory $ConfigHeaterFanCopyWith(ConfigHeaterFan value, $Res Function(ConfigHeaterFan) _then) = _$ConfigHeaterFanCopyWithImpl;
@useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin, double heaterTemp, double fanSpeed, List<String> heater
});




}
/// @nodoc
class _$ConfigHeaterFanCopyWithImpl<$Res>
    implements $ConfigHeaterFanCopyWith<$Res> {
  _$ConfigHeaterFanCopyWithImpl(this._self, this._then);

  final ConfigHeaterFan _self;
  final $Res Function(ConfigHeaterFan) _then;

/// Create a copy of ConfigHeaterFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? heaterTemp = null,Object? fanSpeed = null,Object? heater = null,}) {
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
as String?,heaterTemp: null == heaterTemp ? _self.heaterTemp : heaterTemp // ignore: cast_nullable_to_non_nullable
as double,fanSpeed: null == fanSpeed ? _self.fanSpeed : fanSpeed // ignore: cast_nullable_to_non_nullable
as double,heater: null == heater ? _self.heater : heater // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigHeaterFan].
extension ConfigHeaterFanPatterns on ConfigHeaterFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigHeaterFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigHeaterFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigHeaterFan value)  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigHeaterFan value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double heaterTemp,  double fanSpeed,  List<String> heater)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigHeaterFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.heaterTemp,_that.fanSpeed,_that.heater);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double heaterTemp,  double fanSpeed,  List<String> heater)  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterFan():
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.heaterTemp,_that.fanSpeed,_that.heater);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? pin,  double maxPower,  double shutdownSpeed,  double cycleTime,  bool hardwarePwm,  double kickStartTime,  double offBelow,  String? tachometerPin,  int? tachometerPpr,  double? tachometerPollInterval,  String? enablePin,  double heaterTemp,  double fanSpeed,  List<String> heater)?  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterFan() when $default != null:
return $default(_that.name,_that.pin,_that.maxPower,_that.shutdownSpeed,_that.cycleTime,_that.hardwarePwm,_that.kickStartTime,_that.offBelow,_that.tachometerPin,_that.tachometerPpr,_that.tachometerPollInterval,_that.enablePin,_that.heaterTemp,_that.fanSpeed,_that.heater);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigHeaterFan extends ConfigHeaterFan {
  const _ConfigHeaterFan({required this.name, this.pin, this.maxPower = 1, this.shutdownSpeed = 0, this.cycleTime = 0.010, this.hardwarePwm = false, this.kickStartTime = 0.100, this.offBelow = 0, this.tachometerPin, this.tachometerPpr = 2, this.tachometerPollInterval = 0.0015, this.enablePin, this.heaterTemp = 50, this.fanSpeed = 1, final  List<String> heater = const []}): _heater = heater,super._();
  factory _ConfigHeaterFan.fromJson(Map<String, dynamic> json) => _$ConfigHeaterFanFromJson(json);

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
@override@JsonKey() final  double heaterTemp;
@override@JsonKey() final  double fanSpeed;
 final  List<String> _heater;
@override@JsonKey() List<String> get heater {
  if (_heater is EqualUnmodifiableListView) return _heater;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_heater);
}


/// Create a copy of ConfigHeaterFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigHeaterFanCopyWith<_ConfigHeaterFan> get copyWith => __$ConfigHeaterFanCopyWithImpl<_ConfigHeaterFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigHeaterFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigHeaterFan&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.shutdownSpeed, shutdownSpeed) || other.shutdownSpeed == shutdownSpeed)&&(identical(other.cycleTime, cycleTime) || other.cycleTime == cycleTime)&&(identical(other.hardwarePwm, hardwarePwm) || other.hardwarePwm == hardwarePwm)&&(identical(other.kickStartTime, kickStartTime) || other.kickStartTime == kickStartTime)&&(identical(other.offBelow, offBelow) || other.offBelow == offBelow)&&(identical(other.tachometerPin, tachometerPin) || other.tachometerPin == tachometerPin)&&(identical(other.tachometerPpr, tachometerPpr) || other.tachometerPpr == tachometerPpr)&&(identical(other.tachometerPollInterval, tachometerPollInterval) || other.tachometerPollInterval == tachometerPollInterval)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.heaterTemp, heaterTemp) || other.heaterTemp == heaterTemp)&&(identical(other.fanSpeed, fanSpeed) || other.fanSpeed == fanSpeed)&&const DeepCollectionEquality().equals(other._heater, _heater));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,maxPower,shutdownSpeed,cycleTime,hardwarePwm,kickStartTime,offBelow,tachometerPin,tachometerPpr,tachometerPollInterval,enablePin,heaterTemp,fanSpeed,const DeepCollectionEquality().hash(_heater));

@override
String toString() {
  return 'ConfigHeaterFan(name: $name, pin: $pin, maxPower: $maxPower, shutdownSpeed: $shutdownSpeed, cycleTime: $cycleTime, hardwarePwm: $hardwarePwm, kickStartTime: $kickStartTime, offBelow: $offBelow, tachometerPin: $tachometerPin, tachometerPpr: $tachometerPpr, tachometerPollInterval: $tachometerPollInterval, enablePin: $enablePin, heaterTemp: $heaterTemp, fanSpeed: $fanSpeed, heater: $heater)';
}


}

/// @nodoc
abstract mixin class _$ConfigHeaterFanCopyWith<$Res> implements $ConfigHeaterFanCopyWith<$Res> {
  factory _$ConfigHeaterFanCopyWith(_ConfigHeaterFan value, $Res Function(_ConfigHeaterFan) _then) = __$ConfigHeaterFanCopyWithImpl;
@override @useResult
$Res call({
 String name, String? pin, double maxPower, double shutdownSpeed, double cycleTime, bool hardwarePwm, double kickStartTime, double offBelow, String? tachometerPin, int? tachometerPpr, double? tachometerPollInterval, String? enablePin, double heaterTemp, double fanSpeed, List<String> heater
});




}
/// @nodoc
class __$ConfigHeaterFanCopyWithImpl<$Res>
    implements _$ConfigHeaterFanCopyWith<$Res> {
  __$ConfigHeaterFanCopyWithImpl(this._self, this._then);

  final _ConfigHeaterFan _self;
  final $Res Function(_ConfigHeaterFan) _then;

/// Create a copy of ConfigHeaterFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? pin = freezed,Object? maxPower = null,Object? shutdownSpeed = null,Object? cycleTime = null,Object? hardwarePwm = null,Object? kickStartTime = null,Object? offBelow = null,Object? tachometerPin = freezed,Object? tachometerPpr = freezed,Object? tachometerPollInterval = freezed,Object? enablePin = freezed,Object? heaterTemp = null,Object? fanSpeed = null,Object? heater = null,}) {
  return _then(_ConfigHeaterFan(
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
as String?,heaterTemp: null == heaterTemp ? _self.heaterTemp : heaterTemp // ignore: cast_nullable_to_non_nullable
as double,fanSpeed: null == fanSpeed ? _self.fanSpeed : fanSpeed // ignore: cast_nullable_to_non_nullable
as double,heater: null == heater ? _self._heater : heater // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
