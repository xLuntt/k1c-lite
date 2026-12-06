// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'print_fan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PrintFan {

 double get speed; double? get rpm;
/// Create a copy of PrintFan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrintFanCopyWith<PrintFan> get copyWith => _$PrintFanCopyWithImpl<PrintFan>(this as PrintFan, _$identity);

  /// Serializes this PrintFan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrintFan&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speed,rpm);

@override
String toString() {
  return 'PrintFan(speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class $PrintFanCopyWith<$Res>  {
  factory $PrintFanCopyWith(PrintFan value, $Res Function(PrintFan) _then) = _$PrintFanCopyWithImpl;
@useResult
$Res call({
 double speed, double? rpm
});




}
/// @nodoc
class _$PrintFanCopyWithImpl<$Res>
    implements $PrintFanCopyWith<$Res> {
  _$PrintFanCopyWithImpl(this._self, this._then);

  final PrintFan _self;
  final $Res Function(PrintFan) _then;

/// Create a copy of PrintFan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speed = null,Object? rpm = freezed,}) {
  return _then(_self.copyWith(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [PrintFan].
extension PrintFanPatterns on PrintFan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintFan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintFan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintFan value)  $default,){
final _that = this;
switch (_that) {
case _PrintFan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintFan value)?  $default,){
final _that = this;
switch (_that) {
case _PrintFan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double speed,  double? rpm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintFan() when $default != null:
return $default(_that.speed,_that.rpm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double speed,  double? rpm)  $default,) {final _that = this;
switch (_that) {
case _PrintFan():
return $default(_that.speed,_that.rpm);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double speed,  double? rpm)?  $default,) {final _that = this;
switch (_that) {
case _PrintFan() when $default != null:
return $default(_that.speed,_that.rpm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _PrintFan extends PrintFan {
  const _PrintFan({this.speed = 0, this.rpm}): super._();
  factory _PrintFan.fromJson(Map<String, dynamic> json) => _$PrintFanFromJson(json);

@override@JsonKey() final  double speed;
@override final  double? rpm;

/// Create a copy of PrintFan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintFanCopyWith<_PrintFan> get copyWith => __$PrintFanCopyWithImpl<_PrintFan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintFanToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintFan&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.rpm, rpm) || other.rpm == rpm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speed,rpm);

@override
String toString() {
  return 'PrintFan(speed: $speed, rpm: $rpm)';
}


}

/// @nodoc
abstract mixin class _$PrintFanCopyWith<$Res> implements $PrintFanCopyWith<$Res> {
  factory _$PrintFanCopyWith(_PrintFan value, $Res Function(_PrintFan) _then) = __$PrintFanCopyWithImpl;
@override @useResult
$Res call({
 double speed, double? rpm
});




}
/// @nodoc
class __$PrintFanCopyWithImpl<$Res>
    implements _$PrintFanCopyWith<$Res> {
  __$PrintFanCopyWithImpl(this._self, this._then);

  final _PrintFan _self;
  final $Res Function(_PrintFan) _then;

/// Create a copy of PrintFan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speed = null,Object? rpm = freezed,}) {
  return _then(_PrintFan(
speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,rpm: freezed == rpm ? _self.rpm : rpm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
