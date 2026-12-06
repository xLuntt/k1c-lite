// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'heater_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HeaterFan {

 String get name; double get speed; double? get rpm;
/// Create a copy of HeaterFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeaterFanCopyWith<HeaterFan> get copyWith => _$HeaterFanCopyWithImpl<HeaterFan>(this as HeaterFan, _$identity);

  /// Serializes this HeaterFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeaterFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm);

@override
String toString() {
  return 'HeaterFan(name: $name, speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class $HeaterFanCopyWith<$Res>  {
  factory $HeaterFanCopyWith(HeaterFan value, $Res Function(HeaterFan) _then) = _$HeaterFanCopyWithImpl;
@useResult
$Res call({
 String name, double speed, double? rpm
});




}
/// @nodoc
class _$HeaterFanCopyWithImpl<$Res>
    implements $HeaterFanCopyWith<$Res> {
  _$HeaterFanCopyWithImpl(this._self, this._then);

  final HeaterFan _self;
  final $Res Function(HeaterFan) _then;

/// Create a copy of HeaterFan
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


/// Adds pattern-matching-related methods to [HeaterFan].
extension HeaterFanPatterns on HeaterFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeaterFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeaterFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeaterFan value)  $default,){
final _that = this;
switch (_that) {
case _HeaterFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeaterFan value)?  $default,){
final _that = this;
switch (_that) {
case _HeaterFan() when $default != null:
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
case _HeaterFan() when $default != null:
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
case _HeaterFan():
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
case _HeaterFan() when $default != null:
return $default(_that.name,_that.speed,_that.rpm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _HeaterFan extends HeaterFan {
  const _HeaterFan({required this.name, this.speed = 0, this.rpm}): super._();
  factory _HeaterFan.fromJson(Map<String, dynamic> json) => _$HeaterFanFromJson(json);

@override final  String name;
@override@JsonKey() final  double speed;
@override final  double? rpm;

/// Create a copy of HeaterFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeaterFanCopyWith<_HeaterFan> get copyWith => __$HeaterFanCopyWithImpl<_HeaterFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HeaterFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeaterFan&&(identical(other.name, name) || other.name == name)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,speed,rpm);

@override
String toString() {
  return 'HeaterFan(name: $name, speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class _$HeaterFanCopyWith<$Res> implements $HeaterFanCopyWith<$Res> {
  factory _$HeaterFanCopyWith(_HeaterFan value, $Res Function(_HeaterFan) _then) = __$HeaterFanCopyWithImpl;
@override @useResult
$Res call({
 String name, double speed, double? rpm
});




}
/// @nodoc
class __$HeaterFanCopyWithImpl<$Res>
    implements _$HeaterFanCopyWith<$Res> {
  __$HeaterFanCopyWithImpl(this._self, this._then);

  final _HeaterFan _self;
  final $Res Function(_HeaterFan) _then;

/// Create a copy of HeaterFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? speed = null,Object? rpm = freezed,}) {
  return _then(_HeaterFan(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
