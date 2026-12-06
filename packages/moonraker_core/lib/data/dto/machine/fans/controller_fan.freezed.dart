// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'controller_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ControllerFan {

 String get name; double get speed; double? get rpm;
/// Create a copy of ControllerFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ControllerFanCopyWith<ControllerFan> get copyWith => _$ControllerFanCopyWithImpl<ControllerFan>(this as ControllerFan, _$identity);

  /// Serializes this ControllerFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ControllerFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm);

@override
String toString() {
  return 'ControllerFan(name: $name, speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class $ControllerFanCopyWith<$Res>  {
  factory $ControllerFanCopyWith(ControllerFan value, $Res Function(ControllerFan) _then) = _$ControllerFanCopyWithImpl;
@useResult
$Res call({
 String name, double speed, double? rpm
});




}
/// @nodoc
class _$ControllerFanCopyWithImpl<$Res>
    implements $ControllerFanCopyWith<$Res> {
  _$ControllerFanCopyWithImpl(this._self, this._then);

  final ControllerFan _self;
  final $Res Function(ControllerFan) _then;

/// Create a copy of ControllerFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? speed = null,Object? rpm = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ControllerFan].
extension ControllerFanPatterns on ControllerFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ControllerFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ControllerFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ControllerFan value)  $default,){
final _that = this;
switch (_that) {
case _ControllerFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ControllerFan value)?  $default,){
final _that = this;
switch (_that) {
case _ControllerFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double speed,  double? rpm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ControllerFan() when $default != null:
return $default(_that.name,_that.speed,_that.rpm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double speed,  double? rpm)  $default,) {final _that = this;
switch (_that) {
case _ControllerFan():
return $default(_that.name,_that.speed,_that.rpm);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double speed,  double? rpm)?  $default,) {final _that = this;
switch (_that) {
case _ControllerFan() when $default != null:
return $default(_that.name,_that.speed,_that.rpm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _ControllerFan extends ControllerFan {
  const _ControllerFan({required this.name, this.speed = 0, this.rpm}): super._();
  factory _ControllerFan.fromJson(Map<String, dynamic> json) => _$ControllerFanFromJson(json);

@override final  String name;
@override@JsonKey() final  double speed;
@override final  double? rpm;

/// Create a copy of ControllerFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ControllerFanCopyWith<_ControllerFan> get copyWith => __$ControllerFanCopyWithImpl<_ControllerFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ControllerFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ControllerFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm);

@override
String toString() {
  return 'ControllerFan(name: $name, speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class _$ControllerFanCopyWith<$Res> implements $ControllerFanCopyWith<$Res> {
  factory _$ControllerFanCopyWith(_ControllerFan value, $Res Function(_ControllerFan) _then) = __$ControllerFanCopyWithImpl;
@override @useResult
$Res call({
 String name, double speed, double? rpm
});




}
/// @nodoc
class __$ControllerFanCopyWithImpl<$Res>
    implements _$ControllerFanCopyWith<$Res> {
  __$ControllerFanCopyWithImpl(this._self, this._then);

  final _ControllerFan _self;
  final $Res Function(_ControllerFan) _then;

/// Create a copy of ControllerFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? speed = null,Object? rpm = freezed,}) {
  return _then(_ControllerFan(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
