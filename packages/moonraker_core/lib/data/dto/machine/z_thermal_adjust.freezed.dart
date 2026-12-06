// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'z_thermal_adjust.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ZThermalAdjust {

 bool get enabled; double get temperature; double get measuredMinTemp; double get measuredMaxTemp; double get currentZAdjust; double get zAdjustRefTemperature;
/// Create a copy of ZThermalAdjust
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ZThermalAdjustCopyWith<ZThermalAdjust> get copyWith => _$ZThermalAdjustCopyWithImpl<ZThermalAdjust>(this as ZThermalAdjust, _$identity);

  /// Serializes this ZThermalAdjust to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ZThermalAdjust&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.measuredMinTemp, measuredMinTemp) || other.measuredMinTemp == measuredMinTemp)&&(identical(other.measuredMaxTemp, measuredMaxTemp) || other.measuredMaxTemp == measuredMaxTemp)&&(identical(other.currentZAdjust, currentZAdjust) || other.currentZAdjust == currentZAdjust)&&(identical(other.zAdjustRefTemperature, zAdjustRefTemperature) || other.zAdjustRefTemperature == zAdjustRefTemperature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,temperature,measuredMinTemp,measuredMaxTemp,currentZAdjust,zAdjustRefTemperature);

@override
String toString() {
  return 'ZThermalAdjust(enabled: $enabled, temperature: $temperature, measuredMinTemp: $measuredMinTemp, measuredMaxTemp: $measuredMaxTemp, currentZAdjust: $currentZAdjust, zAdjustRefTemperature: $zAdjustRefTemperature)';
}


}

/// @nodoc
abstract mixin class $ZThermalAdjustCopyWith<$Res>  {
  factory $ZThermalAdjustCopyWith(ZThermalAdjust value, $Res Function(ZThermalAdjust) _then) = _$ZThermalAdjustCopyWithImpl;
@useResult
$Res call({
 bool enabled, double temperature, double measuredMinTemp, double measuredMaxTemp, double currentZAdjust, double zAdjustRefTemperature
});




}
/// @nodoc
class _$ZThermalAdjustCopyWithImpl<$Res>
    implements $ZThermalAdjustCopyWith<$Res> {
  _$ZThermalAdjustCopyWithImpl(this._self, this._then);

  final ZThermalAdjust _self;
  final $Res Function(ZThermalAdjust) _then;

/// Create a copy of ZThermalAdjust
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? temperature = null,Object? measuredMinTemp = null,Object? measuredMaxTemp = null,Object? currentZAdjust = null,Object? zAdjustRefTemperature = null,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,measuredMinTemp: null == measuredMinTemp ? _self.measuredMinTemp : measuredMinTemp // ignore: cast_nullable_to_non_nullable
as double,measuredMaxTemp: null == measuredMaxTemp ? _self.measuredMaxTemp : measuredMaxTemp // ignore: cast_nullable_to_non_nullable
as double,currentZAdjust: null == currentZAdjust ? _self.currentZAdjust : currentZAdjust // ignore: cast_nullable_to_non_nullable
as double,zAdjustRefTemperature: null == zAdjustRefTemperature ? _self.zAdjustRefTemperature : zAdjustRefTemperature // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ZThermalAdjust].
extension ZThermalAdjustPatterns on ZThermalAdjust {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ZThermalAdjust value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ZThermalAdjust() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ZThermalAdjust value)  $default,){
final _that = this;
switch (_that) {
case _ZThermalAdjust():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ZThermalAdjust value)?  $default,){
final _that = this;
switch (_that) {
case _ZThermalAdjust() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  double temperature,  double measuredMinTemp,  double measuredMaxTemp,  double currentZAdjust,  double zAdjustRefTemperature)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ZThermalAdjust() when $default != null:
return $default(_that.enabled,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp,_that.currentZAdjust,_that.zAdjustRefTemperature);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  double temperature,  double measuredMinTemp,  double measuredMaxTemp,  double currentZAdjust,  double zAdjustRefTemperature)  $default,) {final _that = this;
switch (_that) {
case _ZThermalAdjust():
return $default(_that.enabled,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp,_that.currentZAdjust,_that.zAdjustRefTemperature);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  double temperature,  double measuredMinTemp,  double measuredMaxTemp,  double currentZAdjust,  double zAdjustRefTemperature)?  $default,) {final _that = this;
switch (_that) {
case _ZThermalAdjust() when $default != null:
return $default(_that.enabled,_that.temperature,_that.measuredMinTemp,_that.measuredMaxTemp,_that.currentZAdjust,_that.zAdjustRefTemperature);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ZThermalAdjust extends ZThermalAdjust {
  const _ZThermalAdjust({this.enabled = false, this.temperature = 0, this.measuredMinTemp = 0, this.measuredMaxTemp = 0, this.currentZAdjust = 0, this.zAdjustRefTemperature = 0}): super._();
  factory _ZThermalAdjust.fromJson(Map<String, dynamic> json) => _$ZThermalAdjustFromJson(json);

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  double temperature;
@override@JsonKey() final  double measuredMinTemp;
@override@JsonKey() final  double measuredMaxTemp;
@override@JsonKey() final  double currentZAdjust;
@override@JsonKey() final  double zAdjustRefTemperature;

/// Create a copy of ZThermalAdjust
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ZThermalAdjustCopyWith<_ZThermalAdjust> get copyWith => __$ZThermalAdjustCopyWithImpl<_ZThermalAdjust>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ZThermalAdjustToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ZThermalAdjust&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.measuredMinTemp, measuredMinTemp) || other.measuredMinTemp == measuredMinTemp)&&(identical(other.measuredMaxTemp, measuredMaxTemp) || other.measuredMaxTemp == measuredMaxTemp)&&(identical(other.currentZAdjust, currentZAdjust) || other.currentZAdjust == currentZAdjust)&&(identical(other.zAdjustRefTemperature, zAdjustRefTemperature) || other.zAdjustRefTemperature == zAdjustRefTemperature));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,enabled,temperature,measuredMinTemp,measuredMaxTemp,currentZAdjust,zAdjustRefTemperature);

@override
String toString() {
  return 'ZThermalAdjust(enabled: $enabled, temperature: $temperature, measuredMinTemp: $measuredMinTemp, measuredMaxTemp: $measuredMaxTemp, currentZAdjust: $currentZAdjust, zAdjustRefTemperature: $zAdjustRefTemperature)';
}


}

/// @nodoc
abstract mixin class _$ZThermalAdjustCopyWith<$Res> implements $ZThermalAdjustCopyWith<$Res> {
  factory _$ZThermalAdjustCopyWith(_ZThermalAdjust value, $Res Function(_ZThermalAdjust) _then) = __$ZThermalAdjustCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, double temperature, double measuredMinTemp, double measuredMaxTemp, double currentZAdjust, double zAdjustRefTemperature
});




}
/// @nodoc
class __$ZThermalAdjustCopyWithImpl<$Res>
    implements _$ZThermalAdjustCopyWith<$Res> {
  __$ZThermalAdjustCopyWithImpl(this._self, this._then);

  final _ZThermalAdjust _self;
  final $Res Function(_ZThermalAdjust) _then;

/// Create a copy of ZThermalAdjust
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? temperature = null,Object? measuredMinTemp = null,Object? measuredMaxTemp = null,Object? currentZAdjust = null,Object? zAdjustRefTemperature = null,}) {
  return _then(_ZThermalAdjust(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,measuredMinTemp: null == measuredMinTemp ? _self.measuredMinTemp : measuredMinTemp // ignore: cast_nullable_to_non_nullable
as double,measuredMaxTemp: null == measuredMaxTemp ? _self.measuredMaxTemp : measuredMaxTemp // ignore: cast_nullable_to_non_nullable
as double,currentZAdjust: null == currentZAdjust ? _self.currentZAdjust : currentZAdjust // ignore: cast_nullable_to_non_nullable
as double,zAdjustRefTemperature: null == zAdjustRefTemperature ? _self.zAdjustRefTemperature : zAdjustRefTemperature // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
