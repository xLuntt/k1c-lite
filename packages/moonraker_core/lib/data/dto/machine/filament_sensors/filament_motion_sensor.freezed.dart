// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filament_motion_sensor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FilamentMotionSensor {

 String get name; bool get filamentDetected; bool get enabled;
/// Create a copy of FilamentMotionSensor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilamentMotionSensorCopyWith<FilamentMotionSensor> get copyWith => _$FilamentMotionSensorCopyWithImpl<FilamentMotionSensor>(this as FilamentMotionSensor, _$identity);

  /// Serializes this FilamentMotionSensor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilamentMotionSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.filamentDetected, filamentDetected) || other.filamentDetected == filamentDetected)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,filamentDetected,enabled);

@override
String toString() {
  return 'FilamentMotionSensor(name: $name, filamentDetected: $filamentDetected, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $FilamentMotionSensorCopyWith<$Res>  {
  factory $FilamentMotionSensorCopyWith(FilamentMotionSensor value, $Res Function(FilamentMotionSensor) _then) = _$FilamentMotionSensorCopyWithImpl;
@useResult
$Res call({
 String name, bool filamentDetected, bool enabled
});




}
/// @nodoc
class _$FilamentMotionSensorCopyWithImpl<$Res>
    implements $FilamentMotionSensorCopyWith<$Res> {
  _$FilamentMotionSensorCopyWithImpl(this._self, this._then);

  final FilamentMotionSensor _self;
  final $Res Function(FilamentMotionSensor) _then;

/// Create a copy of FilamentMotionSensor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? filamentDetected = null,Object? enabled = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filamentDetected: null == filamentDetected ? _self.filamentDetected : filamentDetected // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FilamentMotionSensor].
extension FilamentMotionSensorPatterns on FilamentMotionSensor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilamentMotionSensor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilamentMotionSensor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilamentMotionSensor value)  $default,){
final _that = this;
switch (_that) {
case _FilamentMotionSensor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilamentMotionSensor value)?  $default,){
final _that = this;
switch (_that) {
case _FilamentMotionSensor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  bool filamentDetected,  bool enabled)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FilamentMotionSensor() when $default != null:
return $default(_that.name,_that.filamentDetected,_that.enabled);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  bool filamentDetected,  bool enabled)  $default,) {final _that = this;
switch (_that) {
case _FilamentMotionSensor():
return $default(_that.name,_that.filamentDetected,_that.enabled);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  bool filamentDetected,  bool enabled)?  $default,) {final _that = this;
switch (_that) {
case _FilamentMotionSensor() when $default != null:
return $default(_that.name,_that.filamentDetected,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FilamentMotionSensor extends FilamentMotionSensor {
  const _FilamentMotionSensor({required this.name, this.filamentDetected = true, this.enabled = false}): super._();
  factory _FilamentMotionSensor.fromJson(Map<String, dynamic> json) => _$FilamentMotionSensorFromJson(json);

@override final  String name;
@override@JsonKey() final  bool filamentDetected;
@override@JsonKey() final  bool enabled;

/// Create a copy of FilamentMotionSensor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilamentMotionSensorCopyWith<_FilamentMotionSensor> get copyWith => __$FilamentMotionSensorCopyWithImpl<_FilamentMotionSensor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilamentMotionSensorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilamentMotionSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.filamentDetected, filamentDetected) || other.filamentDetected == filamentDetected)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,filamentDetected,enabled);

@override
String toString() {
  return 'FilamentMotionSensor(name: $name, filamentDetected: $filamentDetected, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$FilamentMotionSensorCopyWith<$Res> implements $FilamentMotionSensorCopyWith<$Res> {
  factory _$FilamentMotionSensorCopyWith(_FilamentMotionSensor value, $Res Function(_FilamentMotionSensor) _then) = __$FilamentMotionSensorCopyWithImpl;
@override @useResult
$Res call({
 String name, bool filamentDetected, bool enabled
});




}
/// @nodoc
class __$FilamentMotionSensorCopyWithImpl<$Res>
    implements _$FilamentMotionSensorCopyWith<$Res> {
  __$FilamentMotionSensorCopyWithImpl(this._self, this._then);

  final _FilamentMotionSensor _self;
  final $Res Function(_FilamentMotionSensor) _then;

/// Create a copy of FilamentMotionSensor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? filamentDetected = null,Object? enabled = null,}) {
  return _then(_FilamentMotionSensor(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filamentDetected: null == filamentDetected ? _self.filamentDetected : filamentDetected // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
