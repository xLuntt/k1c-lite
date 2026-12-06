// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_extruder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigExtruder {

 String get name; double get nozzleDiameter; double get maxExtrudeOnlyDistance; double get minTemp; double get minExtrudeTemp; double get maxTemp; double? get maxPower;// Not used anywhere in MR.
 double get filamentDiameter; double? get maxExtrudeOnlyVelocity;// mm/s
 double? get maxExtrudeOnlyAccel;
/// Create a copy of ConfigExtruder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigExtruderCopyWith<ConfigExtruder> get copyWith => _$ConfigExtruderCopyWithImpl<ConfigExtruder>(this as ConfigExtruder, _$identity);

  /// Serializes this ConfigExtruder to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigExtruder&&(identical(other.name, name) || other.name == name)&&(identical(other.nozzleDiameter, nozzleDiameter) || other.nozzleDiameter == nozzleDiameter)&&(identical(other.maxExtrudeOnlyDistance, maxExtrudeOnlyDistance) || other.maxExtrudeOnlyDistance == maxExtrudeOnlyDistance)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.minExtrudeTemp, minExtrudeTemp) || other.minExtrudeTemp == minExtrudeTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.filamentDiameter, filamentDiameter) || other.filamentDiameter == filamentDiameter)&&(identical(other.maxExtrudeOnlyVelocity, maxExtrudeOnlyVelocity) || other.maxExtrudeOnlyVelocity == maxExtrudeOnlyVelocity)&&(identical(other.maxExtrudeOnlyAccel, maxExtrudeOnlyAccel) || other.maxExtrudeOnlyAccel == maxExtrudeOnlyAccel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,nozzleDiameter,maxExtrudeOnlyDistance,minTemp,minExtrudeTemp,maxTemp,maxPower,filamentDiameter,maxExtrudeOnlyVelocity,maxExtrudeOnlyAccel);

@override
String toString() {
  return 'ConfigExtruder(name: $name, nozzleDiameter: $nozzleDiameter, maxExtrudeOnlyDistance: $maxExtrudeOnlyDistance, minTemp: $minTemp, minExtrudeTemp: $minExtrudeTemp, maxTemp: $maxTemp, maxPower: $maxPower, filamentDiameter: $filamentDiameter, maxExtrudeOnlyVelocity: $maxExtrudeOnlyVelocity, maxExtrudeOnlyAccel: $maxExtrudeOnlyAccel)';
}


}

/// @nodoc
abstract mixin class $ConfigExtruderCopyWith<$Res>  {
  factory $ConfigExtruderCopyWith(ConfigExtruder value, $Res Function(ConfigExtruder) _then) = _$ConfigExtruderCopyWithImpl;
@useResult
$Res call({
 String name, double nozzleDiameter, double maxExtrudeOnlyDistance, double minTemp, double minExtrudeTemp, double maxTemp, double? maxPower, double filamentDiameter, double? maxExtrudeOnlyVelocity, double? maxExtrudeOnlyAccel
});




}
/// @nodoc
class _$ConfigExtruderCopyWithImpl<$Res>
    implements $ConfigExtruderCopyWith<$Res> {
  _$ConfigExtruderCopyWithImpl(this._self, this._then);

  final ConfigExtruder _self;
  final $Res Function(ConfigExtruder) _then;

/// Create a copy of ConfigExtruder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? nozzleDiameter = null,Object? maxExtrudeOnlyDistance = null,Object? minTemp = null,Object? minExtrudeTemp = null,Object? maxTemp = null,Object? maxPower = freezed,Object? filamentDiameter = null,Object? maxExtrudeOnlyVelocity = freezed,Object? maxExtrudeOnlyAccel = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nozzleDiameter: null == nozzleDiameter ? _self.nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as double,maxExtrudeOnlyDistance: null == maxExtrudeOnlyDistance ? _self.maxExtrudeOnlyDistance : maxExtrudeOnlyDistance // ignore: cast_nullable_to_non_nullable
as double,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,minExtrudeTemp: null == minExtrudeTemp ? _self.minExtrudeTemp : minExtrudeTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,maxPower: freezed == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double?,filamentDiameter: null == filamentDiameter ? _self.filamentDiameter : filamentDiameter // ignore: cast_nullable_to_non_nullable
as double,maxExtrudeOnlyVelocity: freezed == maxExtrudeOnlyVelocity ? _self.maxExtrudeOnlyVelocity : maxExtrudeOnlyVelocity // ignore: cast_nullable_to_non_nullable
as double?,maxExtrudeOnlyAccel: freezed == maxExtrudeOnlyAccel ? _self.maxExtrudeOnlyAccel : maxExtrudeOnlyAccel // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigExtruder].
extension ConfigExtruderPatterns on ConfigExtruder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigExtruder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigExtruder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigExtruder value)  $default,){
final _that = this;
switch (_that) {
case _ConfigExtruder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigExtruder value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigExtruder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double nozzleDiameter,  double maxExtrudeOnlyDistance,  double minTemp,  double minExtrudeTemp,  double maxTemp,  double? maxPower,  double filamentDiameter,  double? maxExtrudeOnlyVelocity,  double? maxExtrudeOnlyAccel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigExtruder() when $default != null:
return $default(_that.name,_that.nozzleDiameter,_that.maxExtrudeOnlyDistance,_that.minTemp,_that.minExtrudeTemp,_that.maxTemp,_that.maxPower,_that.filamentDiameter,_that.maxExtrudeOnlyVelocity,_that.maxExtrudeOnlyAccel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double nozzleDiameter,  double maxExtrudeOnlyDistance,  double minTemp,  double minExtrudeTemp,  double maxTemp,  double? maxPower,  double filamentDiameter,  double? maxExtrudeOnlyVelocity,  double? maxExtrudeOnlyAccel)  $default,) {final _that = this;
switch (_that) {
case _ConfigExtruder():
return $default(_that.name,_that.nozzleDiameter,_that.maxExtrudeOnlyDistance,_that.minTemp,_that.minExtrudeTemp,_that.maxTemp,_that.maxPower,_that.filamentDiameter,_that.maxExtrudeOnlyVelocity,_that.maxExtrudeOnlyAccel);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double nozzleDiameter,  double maxExtrudeOnlyDistance,  double minTemp,  double minExtrudeTemp,  double maxTemp,  double? maxPower,  double filamentDiameter,  double? maxExtrudeOnlyVelocity,  double? maxExtrudeOnlyAccel)?  $default,) {final _that = this;
switch (_that) {
case _ConfigExtruder() when $default != null:
return $default(_that.name,_that.nozzleDiameter,_that.maxExtrudeOnlyDistance,_that.minTemp,_that.minExtrudeTemp,_that.maxTemp,_that.maxPower,_that.filamentDiameter,_that.maxExtrudeOnlyVelocity,_that.maxExtrudeOnlyAccel);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigExtruder implements ConfigExtruder {
  const _ConfigExtruder({required this.name, required this.nozzleDiameter, required this.maxExtrudeOnlyDistance, required this.minTemp, required this.minExtrudeTemp, required this.maxTemp, this.maxPower, required this.filamentDiameter, required this.maxExtrudeOnlyVelocity, required this.maxExtrudeOnlyAccel});
  factory _ConfigExtruder.fromJson(Map<String, dynamic> json) => _$ConfigExtruderFromJson(json);

@override final  String name;
@override final  double nozzleDiameter;
@override final  double maxExtrudeOnlyDistance;
@override final  double minTemp;
@override final  double minExtrudeTemp;
@override final  double maxTemp;
@override final  double? maxPower;
// Not used anywhere in MR.
@override final  double filamentDiameter;
@override final  double? maxExtrudeOnlyVelocity;
// mm/s
@override final  double? maxExtrudeOnlyAccel;

/// Create a copy of ConfigExtruder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigExtruderCopyWith<_ConfigExtruder> get copyWith => __$ConfigExtruderCopyWithImpl<_ConfigExtruder>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigExtruderToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigExtruder&&(identical(other.name, name) || other.name == name)&&(identical(other.nozzleDiameter, nozzleDiameter) || other.nozzleDiameter == nozzleDiameter)&&(identical(other.maxExtrudeOnlyDistance, maxExtrudeOnlyDistance) || other.maxExtrudeOnlyDistance == maxExtrudeOnlyDistance)&&(identical(other.minTemp, minTemp) || other.minTemp == minTemp)&&(identical(other.minExtrudeTemp, minExtrudeTemp) || other.minExtrudeTemp == minExtrudeTemp)&&(identical(other.maxTemp, maxTemp) || other.maxTemp == maxTemp)&&(identical(other.maxPower, maxPower) || other.maxPower == maxPower)&&(identical(other.filamentDiameter, filamentDiameter) || other.filamentDiameter == filamentDiameter)&&(identical(other.maxExtrudeOnlyVelocity, maxExtrudeOnlyVelocity) || other.maxExtrudeOnlyVelocity == maxExtrudeOnlyVelocity)&&(identical(other.maxExtrudeOnlyAccel, maxExtrudeOnlyAccel) || other.maxExtrudeOnlyAccel == maxExtrudeOnlyAccel));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,nozzleDiameter,maxExtrudeOnlyDistance,minTemp,minExtrudeTemp,maxTemp,maxPower,filamentDiameter,maxExtrudeOnlyVelocity,maxExtrudeOnlyAccel);

@override
String toString() {
  return 'ConfigExtruder(name: $name, nozzleDiameter: $nozzleDiameter, maxExtrudeOnlyDistance: $maxExtrudeOnlyDistance, minTemp: $minTemp, minExtrudeTemp: $minExtrudeTemp, maxTemp: $maxTemp, maxPower: $maxPower, filamentDiameter: $filamentDiameter, maxExtrudeOnlyVelocity: $maxExtrudeOnlyVelocity, maxExtrudeOnlyAccel: $maxExtrudeOnlyAccel)';
}


}

/// @nodoc
abstract mixin class _$ConfigExtruderCopyWith<$Res> implements $ConfigExtruderCopyWith<$Res> {
  factory _$ConfigExtruderCopyWith(_ConfigExtruder value, $Res Function(_ConfigExtruder) _then) = __$ConfigExtruderCopyWithImpl;
@override @useResult
$Res call({
 String name, double nozzleDiameter, double maxExtrudeOnlyDistance, double minTemp, double minExtrudeTemp, double maxTemp, double? maxPower, double filamentDiameter, double? maxExtrudeOnlyVelocity, double? maxExtrudeOnlyAccel
});




}
/// @nodoc
class __$ConfigExtruderCopyWithImpl<$Res>
    implements _$ConfigExtruderCopyWith<$Res> {
  __$ConfigExtruderCopyWithImpl(this._self, this._then);

  final _ConfigExtruder _self;
  final $Res Function(_ConfigExtruder) _then;

/// Create a copy of ConfigExtruder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? nozzleDiameter = null,Object? maxExtrudeOnlyDistance = null,Object? minTemp = null,Object? minExtrudeTemp = null,Object? maxTemp = null,Object? maxPower = freezed,Object? filamentDiameter = null,Object? maxExtrudeOnlyVelocity = freezed,Object? maxExtrudeOnlyAccel = freezed,}) {
  return _then(_ConfigExtruder(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nozzleDiameter: null == nozzleDiameter ? _self.nozzleDiameter : nozzleDiameter // ignore: cast_nullable_to_non_nullable
as double,maxExtrudeOnlyDistance: null == maxExtrudeOnlyDistance ? _self.maxExtrudeOnlyDistance : maxExtrudeOnlyDistance // ignore: cast_nullable_to_non_nullable
as double,minTemp: null == minTemp ? _self.minTemp : minTemp // ignore: cast_nullable_to_non_nullable
as double,minExtrudeTemp: null == minExtrudeTemp ? _self.minExtrudeTemp : minExtrudeTemp // ignore: cast_nullable_to_non_nullable
as double,maxTemp: null == maxTemp ? _self.maxTemp : maxTemp // ignore: cast_nullable_to_non_nullable
as double,maxPower: freezed == maxPower ? _self.maxPower : maxPower // ignore: cast_nullable_to_non_nullable
as double?,filamentDiameter: null == filamentDiameter ? _self.filamentDiameter : filamentDiameter // ignore: cast_nullable_to_non_nullable
as double,maxExtrudeOnlyVelocity: freezed == maxExtrudeOnlyVelocity ? _self.maxExtrudeOnlyVelocity : maxExtrudeOnlyVelocity // ignore: cast_nullable_to_non_nullable
as double?,maxExtrudeOnlyAccel: freezed == maxExtrudeOnlyAccel ? _self.maxExtrudeOnlyAccel : maxExtrudeOnlyAccel // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
