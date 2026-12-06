// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_heater_bed.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigHeaterBed implements DiagnosticableTreeMixin {

// heaterPin/sensorType/control are not used anywhere in MR.
 String? get heaterPin; String? get sensorType; String? get sensorPin; String? get control; double get minTemp; double get maxTemp; double get maxPower;
/// Create a copy of ConfigHeaterBed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigHeaterBedCopyWith<ConfigHeaterBed> get copyWith => _$ConfigHeaterBedCopyWithImpl<ConfigHeaterBed>(this as ConfigHeaterBed, _$identity);

  /// Serializes this ConfigHeaterBed to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigHeaterBed'))
    ..add(DiagnosticsProperty('heaterPin', heaterPin))..add(DiagnosticsProperty('sensorType', sensorType))..add(DiagnosticsProperty('sensorPin', sensorPin))..add(DiagnosticsProperty('control', control))..add(DiagnosticsProperty('minTemp', minTemp))..add(DiagnosticsProperty('maxTemp', maxTemp))..add(DiagnosticsProperty('maxPower', maxPower));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigHeaterBed&&(identical(other.heaterPin, heaterPin) || other.heaterPin == heaterPin)&&(identical(other.sensorType, sensorType) || other.sensorType == sensorType)&&(identical(other.sensorPin, sensorPin) || other.sensorPin == sensorPin)&&(identical(other.control, control) || other.control == control)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,heaterPin,sensorType,sensorPin,control,minTemp,maxTemp,maxPower);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigHeaterBed(heaterPin: $heaterPin, sensorType: $sensorType, sensorPin: $sensorPin, control: $control, minTemp: $minTemp, maxTemp: $maxTemp, maxPower: $maxPower)';
}


}

/// @nodoc
abstract mixin class $ConfigHeaterBedCopyWith<$Res>  {
  factory $ConfigHeaterBedCopyWith(ConfigHeaterBed value, $Res Function(ConfigHeaterBed) _then) = _$ConfigHeaterBedCopyWithImpl;
@useResult
$Res call({
 String? heaterPin, String? sensorType, String? sensorPin, String? control, double minTemp, double maxTemp, double maxPower
});




}
/// @nodoc
class _$ConfigHeaterBedCopyWithImpl<$Res>
    implements $ConfigHeaterBedCopyWith<$Res> {
  _$ConfigHeaterBedCopyWithImpl(this._self, this._then);

  final ConfigHeaterBed _self;
  final $Res Function(ConfigHeaterBed) _then;

/// Create a copy of ConfigHeaterBed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? heaterPin = freezed,Object? sensorType = freezed,Object? sensorPin = freezed,Object? control = freezed,Object? minTemp = null,Object? maxTemp = null,Object? maxPower = null,}) {
  return _then(_self.copyWith(
heaterPin: freezed == heaterPin ? _self.heaterPin : heaterPin // ignore: cast_nullable_to_non_nullable
as String?,sensorType: freezed == sensorType ? _self.sensorType : sensorType // ignore: cast_nullable_to_non_nullable
as String?,sensorPin: freezed == sensorPin ? _self.sensorPin : sensorPin // ignore: cast_nullable_to_non_nullable
as String?,control: freezed == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as String?,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,maxPower: null == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigHeaterBed].
extension ConfigHeaterBedPatterns on ConfigHeaterBed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigHeaterBed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigHeaterBed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigHeaterBed value)  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterBed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigHeaterBed value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigHeaterBed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? heaterPin,  String? sensorType,  String? sensorPin,  String? control,  double minTemp,  double maxTemp,  double maxPower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigHeaterBed() when $default != null:
return $default(_that.heaterPin,_that.sensorType,_that.sensorPin,_that.control,_that.minTemp,_that.maxTemp,_that.maxPower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? heaterPin,  String? sensorType,  String? sensorPin,  String? control,  double minTemp,  double maxTemp,  double maxPower)  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterBed():
return $default(_that.heaterPin,_that.sensorType,_that.sensorPin,_that.control,_that.minTemp,_that.maxTemp,_that.maxPower);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? heaterPin,  String? sensorType,  String? sensorPin,  String? control,  double minTemp,  double maxTemp,  double maxPower)?  $default,) {final _that = this;
switch (_that) {
case _ConfigHeaterBed() when $default != null:
return $default(_that.heaterPin,_that.sensorType,_that.sensorPin,_that.control,_that.minTemp,_that.maxTemp,_that.maxPower);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigHeaterBed with DiagnosticableTreeMixin implements ConfigHeaterBed {
  const _ConfigHeaterBed({this.heaterPin, this.sensorType, this.sensorPin, this.control, required this.minTemp, required this.maxTemp, this.maxPower = 1});
  factory _ConfigHeaterBed.fromJson(Map<String, dynamic> json) => _$ConfigHeaterBedFromJson(json);

// heaterPin/sensorType/control are not used anywhere in MR.
@override final  String? heaterPin;
@override final  String? sensorType;
@override final  String? sensorPin;
@override final  String? control;
@override final  double minTemp;
@override final  double maxTemp;
@override@JsonKey() final  double maxPower;

/// Create a copy of ConfigHeaterBed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigHeaterBedCopyWith<_ConfigHeaterBed> get copyWith => __$ConfigHeaterBedCopyWithImpl<_ConfigHeaterBed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigHeaterBedToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigHeaterBed'))
    ..add(DiagnosticsProperty('heaterPin', heaterPin))..add(DiagnosticsProperty('sensorType', sensorType))..add(DiagnosticsProperty('sensorPin', sensorPin))..add(DiagnosticsProperty('control', control))..add(DiagnosticsProperty('minTemp', minTemp))..add(DiagnosticsProperty('maxTemp', maxTemp))..add(DiagnosticsProperty('maxPower', maxPower));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigHeaterBed&&(identical(other.heaterPin, heaterPin) || other.heaterPin == heaterPin)&&(identical(other.sensorType, sensorType) || other.sensorType == sensorType)&&(identical(other.sensorPin, sensorPin) || other.sensorPin == sensorPin)&&(identical(other.control, control) || other.control == control)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,heaterPin,sensorType,sensorPin,control,minTemp,maxTemp,maxPower);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigHeaterBed(heaterPin: $heaterPin, sensorType: $sensorType, sensorPin: $sensorPin, control: $control, minTemp: $minTemp, maxTemp: $maxTemp, maxPower: $maxPower)';
}


}

/// @nodoc
abstract mixin class _$ConfigHeaterBedCopyWith<$Res> implements $ConfigHeaterBedCopyWith<$Res> {
  factory _$ConfigHeaterBedCopyWith(_ConfigHeaterBed value, $Res Function(_ConfigHeaterBed) _then) = __$ConfigHeaterBedCopyWithImpl;
@override @useResult
$Res call({
 String? heaterPin, String? sensorType, String? sensorPin, String? control, double minTemp, double maxTemp, double maxPower
});




}
/// @nodoc
class __$ConfigHeaterBedCopyWithImpl<$Res>
    implements _$ConfigHeaterBedCopyWith<$Res> {
  __$ConfigHeaterBedCopyWithImpl(this._self, this._then);

  final _ConfigHeaterBed _self;
  final $Res Function(_ConfigHeaterBed) _then;

/// Create a copy of ConfigHeaterBed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? heaterPin = freezed,Object? sensorType = freezed,Object? sensorPin = freezed,Object? control = freezed,Object? minTemp = null,Object? maxTemp = null,Object? maxPower = null,}) {
  return _then(_ConfigHeaterBed(
heaterPin: freezed == heaterPin ? _self.heaterPin : heaterPin // ignore: cast_nullable_to_non_nullable
as String?,sensorType: freezed == sensorType ? _self.sensorType : sensorType // ignore: cast_nullable_to_non_nullable
as String?,sensorPin: freezed == sensorPin ? _self.sensorPin : sensorPin // ignore: cast_nullable_to_non_nullable
as String?,control: freezed == control ? _self.control : control // ignore: cast_nullable_to_non_nullable
as String?,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,maxPower: null == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
