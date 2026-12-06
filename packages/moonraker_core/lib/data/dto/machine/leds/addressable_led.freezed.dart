// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'addressable_led.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AddressableLed {

 String get name; ConfigFileObjectIdentifiers get kind;@PixelConverter()@JsonKey(name: 'color_data') List<Pixel> get pixels;
/// Create a copy of AddressableLed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddressableLedCopyWith<AddressableLed> get copyWith => _$AddressableLedCopyWithImpl<AddressableLed>(this as AddressableLed, _$identity);

  /// Serializes this AddressableLed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddressableLed&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other.pixels, pixels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,kind,const DeepCollectionEquality().hash(pixels));

@override
String toString() {
  return 'AddressableLed(name: $name, kind: $kind, pixels: $pixels)';
}


}

/// @nodoc
abstract mixin class $AddressableLedCopyWith<$Res>  {
  factory $AddressableLedCopyWith(AddressableLed value, $Res Function(AddressableLed) _then) = _$AddressableLedCopyWithImpl;
@useResult
$Res call({
 String name, ConfigFileObjectIdentifiers kind,@PixelConverter()@JsonKey(name: 'color_data') List<Pixel> pixels
});




}
/// @nodoc
class _$AddressableLedCopyWithImpl<$Res>
    implements $AddressableLedCopyWith<$Res> {
  _$AddressableLedCopyWithImpl(this._self, this._then);

  final AddressableLed _self;
  final $Res Function(AddressableLed) _then;

/// Create a copy of AddressableLed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? kind = null,Object? pixels = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConfigFileObjectIdentifiers,pixels: null == pixels ? _self.pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<Pixel>,
  ));
}

}


/// Adds pattern-matching-related methods to [AddressableLed].
extension AddressableLedPatterns on AddressableLed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddressableLed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddressableLed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddressableLed value)  $default,){
final _that = this;
switch (_that) {
case _AddressableLed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddressableLed value)?  $default,){
final _that = this;
switch (_that) {
case _AddressableLed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data')  List<Pixel> pixels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddressableLed() when $default != null:
return $default(_that.name,_that.kind,_that.pixels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data')  List<Pixel> pixels)  $default,) {final _that = this;
switch (_that) {
case _AddressableLed():
return $default(_that.name,_that.kind,_that.pixels);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  ConfigFileObjectIdentifiers kind, @PixelConverter()@JsonKey(name: 'color_data')  List<Pixel> pixels)?  $default,) {final _that = this;
switch (_that) {
case _AddressableLed() when $default != null:
return $default(_that.name,_that.kind,_that.pixels);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AddressableLed extends AddressableLed {
  const _AddressableLed({required this.name, required this.kind, @PixelConverter()@JsonKey(name: 'color_data') final  List<Pixel> pixels = const []}): _pixels = pixels,super._();
  factory _AddressableLed.fromJson(Map<String, dynamic> json) => _$AddressableLedFromJson(json);

@override final  String name;
@override final  ConfigFileObjectIdentifiers kind;
 final  List<Pixel> _pixels;
@override@PixelConverter()@JsonKey(name: 'color_data') List<Pixel> get pixels {
  if (_pixels is EqualUnmodifiableListView) return _pixels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pixels);
}


/// Create a copy of AddressableLed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddressableLedCopyWith<_AddressableLed> get copyWith => __$AddressableLedCopyWithImpl<_AddressableLed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AddressableLedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddressableLed&&(identical(other.name, name) || other.name == name)&&(identical(other.kind, kind) || other.kind == kind)&&const DeepCollectionEquality().equals(other._pixels, _pixels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,kind,const DeepCollectionEquality().hash(_pixels));

@override
String toString() {
  return 'AddressableLed(name: $name, kind: $kind, pixels: $pixels)';
}


}

/// @nodoc
abstract mixin class _$AddressableLedCopyWith<$Res> implements $AddressableLedCopyWith<$Res> {
  factory _$AddressableLedCopyWith(_AddressableLed value, $Res Function(_AddressableLed) _then) = __$AddressableLedCopyWithImpl;
@override @useResult
$Res call({
 String name, ConfigFileObjectIdentifiers kind,@PixelConverter()@JsonKey(name: 'color_data') List<Pixel> pixels
});




}
/// @nodoc
class __$AddressableLedCopyWithImpl<$Res>
    implements _$AddressableLedCopyWith<$Res> {
  __$AddressableLedCopyWithImpl(this._self, this._then);

  final _AddressableLed _self;
  final $Res Function(_AddressableLed) _then;

/// Create a copy of AddressableLed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? kind = null,Object? pixels = null,}) {
  return _then(_AddressableLed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ConfigFileObjectIdentifiers,pixels: null == pixels ? _self._pixels : pixels // ignore: cast_nullable_to_non_nullable
as List<Pixel>,
  ));
}


}

// dart format on
