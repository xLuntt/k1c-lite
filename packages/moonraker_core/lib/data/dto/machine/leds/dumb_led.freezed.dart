// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dumb_led.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DumbLed {

 String get name; ConfigFileObjectIdentifiers get kind;@PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed) Pixel get color;
/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DumbLedCopyWith<DumbLed> get copyWith => _$DumbLedCopyWithImpl<DumbLed>(this as DumbLed, _$identity);

  /// Serializes this DumbLed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DumbLed&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,kind,color);

@override
String toString() {
  return 'DumbLed(name: $name, kind: $kind, color: $color)';
}


}

/// @nodoc
abstract mixin class $DumbLedCopyWith<$Res>  {
  factory $DumbLedCopyWith(DumbLed value, $Res Function(DumbLed) _then) = _$DumbLedCopyWithImpl;
@useResult
$Res call({
 String name, ConfigFileObjectIdentifiers kind,@PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed) Pixel color
});


$PixelCopyWith<$Res> get color;

}
/// @nodoc
class _$DumbLedCopyWithImpl<$Res>
    implements $DumbLedCopyWith<$Res> {
  _$DumbLedCopyWithImpl(this._self, this._then);

  final DumbLed _self;
  final $Res Function(DumbLed) _then;

/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? kind = null,Object? color = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConfigFileObjectIdentifiers,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Pixel,
  ));
}
/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixelCopyWith<$Res> get color {
  
  return $PixelCopyWith<$Res>(_self.color, (value) {
    return _then(_self.copyWith(color: value));
  });
}
}


/// Adds pattern-matching-related methods to [DumbLed].
extension DumbLedPatterns on DumbLed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DumbLed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DumbLed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DumbLed value)  $default,){
final _that = this;
switch (_that) {
case _DumbLed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DumbLed value)?  $default,){
final _that = this;
switch (_that) {
case _DumbLed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed)  Pixel color)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DumbLed() when $default != null:
return $default(_that.name,_that.kind,_that.color);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed)  Pixel color)  $default,) {final _that = this;
switch (_that) {
case _DumbLed():
return $default(_that.name,_that.kind,_that.color);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed)  Pixel color)?  $default,) {final _that = this;
switch (_that) {
case _DumbLed() when $default != null:
return $default(_that.name,_that.kind,_that.color);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DumbLed extends DumbLed {
  const _DumbLed({required this.name, required this.kind, @PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed) this.color = const Pixel()}): super._();
  factory _DumbLed.fromJson(Map<String, dynamic> json) => _$DumbLedFromJson(json);

@override final  String name;
@override final  ConfigFileObjectIdentifiers kind;
@override@PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed) final  Pixel color;

/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DumbLedCopyWith<_DumbLed> get copyWith => __$DumbLedCopyWithImpl<_DumbLed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DumbLedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DumbLed&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,kind,color);

@override
String toString() {
  return 'DumbLed(name: $name, kind: $kind, color: $color)';
}


}

/// @nodoc
abstract mixin class _$DumbLedCopyWith<$Res> implements $DumbLedCopyWith<$Res> {
  factory _$DumbLedCopyWith(_DumbLed value, $Res Function(_DumbLed) _then) = __$DumbLedCopyWithImpl;
@override @useResult
$Res call({
 String name, ConfigFileObjectIdentifiers kind,@PixelConverter()@JsonKey(name: 'color_data', readValue: _extractFirstLed) Pixel color
});


@override $PixelCopyWith<$Res> get color;

}
/// @nodoc
class __$DumbLedCopyWithImpl<$Res>
    implements _$DumbLedCopyWith<$Res> {
  __$DumbLedCopyWithImpl(this._self, this._then);

  final _DumbLed _self;
  final $Res Function(_DumbLed) _then;

/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? color = null,}) {
  return _then(_DumbLed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConfigFileObjectIdentifiers,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as Pixel,
  ));
}

/// Create a copy of DumbLed
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PixelCopyWith<$Res> get color {
  
  return $PixelCopyWith<$Res>(_self.color, (value) {
    return _then(_self.copyWith(color: value));
  });
}
}

// dart format on
