// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filament_switch_sensor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FilamentSwitchSensor {

 String get name; bool get filamentDetected; bool get enabled;
/// Create a copy of FilamentSwitchSensor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FilamentSwitchSensorCopyWith<FilamentSwitchSensor> get copyWith => _$FilamentSwitchSensorCopyWithImpl<FilamentSwitchSensor>(this as FilamentSwitchSensor, _$identity);

  /// Serializes this FilamentSwitchSensor to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FilamentSwitchSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.filamentDetected, filamentDetected) || other.filamentDetected == filamentDetected)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,filamentDetected,enabled);

@override
String toString() {
  return 'FilamentSwitchSensor(name: $name, filamentDetected: $filamentDetected, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $FilamentSwitchSensorCopyWith<$Res>  {
  factory $FilamentSwitchSensorCopyWith(FilamentSwitchSensor value, $Res Function(FilamentSwitchSensor) _then) = _$FilamentSwitchSensorCopyWithImpl;
@useResult
$Res call({
 String name, bool filamentDetected, bool enabled
});




}
/// @nodoc
class _$FilamentSwitchSensorCopyWithImpl<$Res>
    implements $FilamentSwitchSensorCopyWith<$Res> {
  _$FilamentSwitchSensorCopyWithImpl(this._self, this._then);

  final FilamentSwitchSensor _self;
  final $Res Function(FilamentSwitchSensor) _then;

/// Create a copy of FilamentSwitchSensor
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


/// Adds pattern-matching-related methods to [FilamentSwitchSensor].
extension FilamentSwitchSensorPatterns on FilamentSwitchSensor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FilamentSwitchSensor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FilamentSwitchSensor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FilamentSwitchSensor value)  $default,){
final _that = this;
switch (_that) {
case _FilamentSwitchSensor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FilamentSwitchSensor value)?  $default,){
final _that = this;
switch (_that) {
case _FilamentSwitchSensor() when $default != null:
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
case _FilamentSwitchSensor() when $default != null:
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
case _FilamentSwitchSensor():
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
case _FilamentSwitchSensor() when $default != null:
return $default(_that.name,_that.filamentDetected,_that.enabled);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FilamentSwitchSensor extends FilamentSwitchSensor {
  const _FilamentSwitchSensor({required this.name, this.filamentDetected = true, this.enabled = false}): super._();
  factory _FilamentSwitchSensor.fromJson(Map<String, dynamic> json) => _$FilamentSwitchSensorFromJson(json);

@override final  String name;
@override@JsonKey() final  bool filamentDetected;
@override@JsonKey() final  bool enabled;

/// Create a copy of FilamentSwitchSensor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FilamentSwitchSensorCopyWith<_FilamentSwitchSensor> get copyWith => __$FilamentSwitchSensorCopyWithImpl<_FilamentSwitchSensor>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FilamentSwitchSensorToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FilamentSwitchSensor&&(identical(other.name, name) || other.name == name)&&(identical(other.filamentDetected, filamentDetected) || other.filamentDetected == filamentDetected)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,filamentDetected,enabled);

@override
String toString() {
  return 'FilamentSwitchSensor(name: $name, filamentDetected: $filamentDetected, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class _$FilamentSwitchSensorCopyWith<$Res> implements $FilamentSwitchSensorCopyWith<$Res> {
  factory _$FilamentSwitchSensorCopyWith(_FilamentSwitchSensor value, $Res Function(_FilamentSwitchSensor) _then) = __$FilamentSwitchSensorCopyWithImpl;
@override @useResult
$Res call({
 String name, bool filamentDetected, bool enabled
});




}
/// @nodoc
class __$FilamentSwitchSensorCopyWithImpl<$Res>
    implements _$FilamentSwitchSensorCopyWith<$Res> {
  __$FilamentSwitchSensorCopyWithImpl(this._self, this._then);

  final _FilamentSwitchSensor _self;
  final $Res Function(_FilamentSwitchSensor) _then;

/// Create a copy of FilamentSwitchSensor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? filamentDetected = null,Object? enabled = null,}) {
  return _then(_FilamentSwitchSensor(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,filamentDetected: null == filamentDetected ? _self.filamentDetected : filamentDetected // ignore: cast_nullable_to_non_nullable
as bool,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
