// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'led.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Pixel {

 double get red; double get green; double get blue; double get white; bool get legacy;
/// Create a copy of Pixel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PixelCopyWith<Pixel> get copyWith => _$PixelCopyWithImpl<Pixel>(this as Pixel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pixel&&(identical(other.red, red) || other.red == red)&&(identical(other.green, green) || other.green == green)&&(identical(other.blue, blue) || other.blue == blue)&&(identical(other.white, white) || other.white == white)&&(identical(other.legacy, legacy) || other.legacy == legacy));
}


@override
int get hashCode => Object.hash(runtimeType,red,green,blue,white,legacy);

@override
String toString() {
  return 'Pixel(red: $red, green: $green, blue: $blue, white: $white, legacy: $legacy)';
}


}

/// @nodoc
abstract mixin class $PixelCopyWith<$Res>  {
  factory $PixelCopyWith(Pixel value, $Res Function(Pixel) _then) = _$PixelCopyWithImpl;
@useResult
$Res call({
 double red, double green, double blue, double white, bool legacy
});




}
/// @nodoc
class _$PixelCopyWithImpl<$Res>
    implements $PixelCopyWith<$Res> {
  _$PixelCopyWithImpl(this._self, this._then);

  final Pixel _self;
  final $Res Function(Pixel) _then;

/// Create a copy of Pixel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? red = null,Object? green = null,Object? blue = null,Object? white = null,Object? legacy = null,}) {
  return _then(_self.copyWith(
red: null == red ? _self.red : red // ignore: cast_nullable_to_non_nullable
as double,green: null == green ? _self.green : green // ignore: cast_nullable_to_non_nullable
as double,blue: null == blue ? _self.blue : blue // ignore: cast_nullable_to_non_nullable
as double,white: null == white ? _self.white : white // ignore: cast_nullable_to_non_nullable
as double,legacy: null == legacy ? _self.legacy : legacy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Pixel].
extension PixelPatterns on Pixel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pixel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pixel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pixel value)  $default,){
final _that = this;
switch (_that) {
case _Pixel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pixel value)?  $default,){
final _that = this;
switch (_that) {
case _Pixel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double red,  double green,  double blue,  double white,  bool legacy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pixel() when $default != null:
return $default(_that.red,_that.green,_that.blue,_that.white,_that.legacy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double red,  double green,  double blue,  double white,  bool legacy)  $default,) {final _that = this;
switch (_that) {
case _Pixel():
return $default(_that.red,_that.green,_that.blue,_that.white,_that.legacy);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double red,  double green,  double blue,  double white,  bool legacy)?  $default,) {final _that = this;
switch (_that) {
case _Pixel() when $default != null:
return $default(_that.red,_that.green,_that.blue,_that.white,_that.legacy);case _:
  return null;

}
}

}

/// @nodoc


class _Pixel extends Pixel {
  const _Pixel({this.red = 0, this.green = 0, this.blue = 0, this.white = 0, this.legacy = false}): super._();
  

@override@JsonKey() final  double red;
@override@JsonKey() final  double green;
@override@JsonKey() final  double blue;
@override@JsonKey() final  double white;
@override@JsonKey() final  bool legacy;

/// Create a copy of Pixel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PixelCopyWith<_Pixel> get copyWith => __$PixelCopyWithImpl<_Pixel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pixel&&(identical(other.red, red) || other.red == red)&&(identical(other.green, green) || other.green == green)&&(identical(other.blue, blue) || other.blue == blue)&&(identical(other.white, white) || other.white == white)&&(identical(other.legacy, legacy) || other.legacy == legacy));
}


@override
int get hashCode => Object.hash(runtimeType,red,green,blue,white,legacy);

@override
String toString() {
  return 'Pixel(red: $red, green: $green, blue: $blue, white: $white, legacy: $legacy)';
}


}

/// @nodoc
abstract mixin class _$PixelCopyWith<$Res> implements $PixelCopyWith<$Res> {
  factory _$PixelCopyWith(_Pixel value, $Res Function(_Pixel) _then) = __$PixelCopyWithImpl;
@override @useResult
$Res call({
 double red, double green, double blue, double white, bool legacy
});




}
/// @nodoc
class __$PixelCopyWithImpl<$Res>
    implements _$PixelCopyWith<$Res> {
  __$PixelCopyWithImpl(this._self, this._then);

  final _Pixel _self;
  final $Res Function(_Pixel) _then;

/// Create a copy of Pixel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? red = null,Object? green = null,Object? blue = null,Object? white = null,Object? legacy = null,}) {
  return _then(_Pixel(
red: null == red ? _self.red : red // ignore: cast_nullable_to_non_nullable
as double,green: null == green ? _self.green : green // ignore: cast_nullable_to_non_nullable
as double,blue: null == blue ? _self.blue : blue // ignore: cast_nullable_to_non_nullable
as double,white: null == white ? _self.white : white // ignore: cast_nullable_to_non_nullable
as double,legacy: null == legacy ? _self.legacy : legacy // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
