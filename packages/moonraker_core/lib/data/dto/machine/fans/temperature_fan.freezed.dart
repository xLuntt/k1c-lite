// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'temperature_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TemperatureFan {

 String get name; double get speed; double? get rpm; double get temperature; double get target;
/// Create a copy of TemperatureFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemperatureFanCopyWith<TemperatureFan> get copyWith => _$TemperatureFanCopyWithImpl<TemperatureFan>(this as TemperatureFan, _$identity);

  /// Serializes this TemperatureFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemperatureFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm,temperature,target);

@override
String toString() {
  return 'TemperatureFan(name: $name, speed: $speed, rpm: $rpm, temperature: $temperature, target: $target)';
}


}

/// @nodoc
abstract mixin class $TemperatureFanCopyWith<$Res>  {
  factory $TemperatureFanCopyWith(TemperatureFan value, $Res Function(TemperatureFan) _then) = _$TemperatureFanCopyWithImpl;
@useResult
$Res call({
 String name, double speed, double? rpm, double temperature, double target
});




}
/// @nodoc
class _$TemperatureFanCopyWithImpl<$Res>
    implements $TemperatureFanCopyWith<$Res> {
  _$TemperatureFanCopyWithImpl(this._self, this._then);

  final TemperatureFan _self;
  final $Res Function(TemperatureFan) _then;

/// Create a copy of TemperatureFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? speed = null,Object? rpm = freezed,Object? temperature = null,Object? target = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TemperatureFan].
extension TemperatureFanPatterns on TemperatureFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemperatureFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemperatureFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemperatureFan value)  $default,){
final _that = this;
switch (_that) {
case _TemperatureFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemperatureFan value)?  $default,){
final _that = this;
switch (_that) {
case _TemperatureFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double speed,  double? rpm,  double temperature,  double target)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemperatureFan() when $default != null:
return $default(_that.name,_that.speed,_that.rpm,_that.temperature,_that.target);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double speed,  double? rpm,  double temperature,  double target)  $default,) {final _that = this;
switch (_that) {
case _TemperatureFan():
return $default(_that.name,_that.speed,_that.rpm,_that.temperature,_that.target);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double speed,  double? rpm,  double temperature,  double target)?  $default,) {final _that = this;
switch (_that) {
case _TemperatureFan() when $default != null:
return $default(_that.name,_that.speed,_that.rpm,_that.temperature,_that.target);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _TemperatureFan extends TemperatureFan {
  const _TemperatureFan({required this.name, this.speed = 0, this.rpm, this.temperature = 0, this.target = 0}): super._();
  factory _TemperatureFan.fromJson(Map<String, dynamic> json) => _$TemperatureFanFromJson(json);

@override final  String name;
@override@JsonKey() final  double speed;
@override final  double? rpm;
@override@JsonKey() final  double temperature;
@override@JsonKey() final  double target;

/// Create a copy of TemperatureFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemperatureFanCopyWith<_TemperatureFan> get copyWith => __$TemperatureFanCopyWithImpl<_TemperatureFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemperatureFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemperatureFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.target, target) || other.target == target));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm,temperature,target);

@override
String toString() {
  return 'TemperatureFan(name: $name, speed: $speed, rpm: $rpm, temperature: $temperature, target: $target)';
}


}

/// @nodoc
abstract mixin class _$TemperatureFanCopyWith<$Res> implements $TemperatureFanCopyWith<$Res> {
  factory _$TemperatureFanCopyWith(_TemperatureFan value, $Res Function(_TemperatureFan) _then) = __$TemperatureFanCopyWithImpl;
@override @useResult
$Res call({
 String name, double speed, double? rpm, double temperature, double target
});




}
/// @nodoc
class __$TemperatureFanCopyWithImpl<$Res>
    implements _$TemperatureFanCopyWith<$Res> {
  __$TemperatureFanCopyWithImpl(this._self, this._then);

  final _TemperatureFan _self;
  final $Res Function(_TemperatureFan) _then;

/// Create a copy of TemperatureFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? speed = null,Object? rpm = freezed,Object? temperature = null,Object? target = null,}) {
  return _then(_TemperatureFan(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
