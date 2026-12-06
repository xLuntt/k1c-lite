// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_thumbnail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GCodeThumbnail implements DiagnosticableTreeMixin {

@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int get width;@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int get height; int get size;@JsonKey(name: 'relative_path') String get relativePath;
/// Create a copy of GCodeThumbnail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GCodeThumbnailCopyWith<GCodeThumbnail> get copyWith => _$GCodeThumbnailCopyWithImpl<GCodeThumbnail>(this as GCodeThumbnail, _$identity);

  /// Serializes this GCodeThumbnail to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GCodeThumbnail'))
    ..add(DiagnosticsProperty('width', width))..add(DiagnosticsProperty('height', height))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('relativePath', relativePath));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GCodeThumbnail&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.size, size) || other.size == size)&&(identical(other.relativePath, relativePath) || other.relativePath == relativePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,width,height,size,relativePath);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GCodeThumbnail(width: $width, height: $height, size: $size, relativePath: $relativePath)';
}


}

/// @nodoc
abstract mixin class $GCodeThumbnailCopyWith<$Res>  {
  factory $GCodeThumbnailCopyWith(GCodeThumbnail value, $Res Function(GCodeThumbnail) _then) = _$GCodeThumbnailCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int width,@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int height, int size,@JsonKey(name: 'relative_path') String relativePath
});




}
/// @nodoc
class _$GCodeThumbnailCopyWithImpl<$Res>
    implements $GCodeThumbnailCopyWith<$Res> {
  _$GCodeThumbnailCopyWithImpl(this._self, this._then);

  final GCodeThumbnail _self;
  final $Res Function(GCodeThumbnail) _then;

/// Create a copy of GCodeThumbnail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? width = null,Object? height = null,Object? size = null,Object? relativePath = null,}) {
  return _then(_self.copyWith(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GCodeThumbnail].
extension GCodeThumbnailPatterns on GCodeThumbnail {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GCodeThumbnail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GCodeThumbnail() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GCodeThumbnail value)  $default,){
final _that = this;
switch (_that) {
case _GCodeThumbnail():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GCodeThumbnail value)?  $default,){
final _that = this;
switch (_that) {
case _GCodeThumbnail() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int width, @JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int height,  int size, @JsonKey(name: 'relative_path')  String relativePath)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GCodeThumbnail() when $default != null:
return $default(_that.width,_that.height,_that.size,_that.relativePath);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int width, @JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int height,  int size, @JsonKey(name: 'relative_path')  String relativePath)  $default,) {final _that = this;
switch (_that) {
case _GCodeThumbnail():
return $default(_that.width,_that.height,_that.size,_that.relativePath);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int width, @JsonKey(readValue: _potentiallyStringifiedIntegerToJson)  int height,  int size, @JsonKey(name: 'relative_path')  String relativePath)?  $default,) {final _that = this;
switch (_that) {
case _GCodeThumbnail() when $default != null:
return $default(_that.width,_that.height,_that.size,_that.relativePath);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
class _GCodeThumbnail extends GCodeThumbnail with DiagnosticableTreeMixin {
  const _GCodeThumbnail({@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) required this.width, @JsonKey(readValue: _potentiallyStringifiedIntegerToJson) required this.height, required this.size, @JsonKey(name: 'relative_path') required this.relativePath}): super._();
  factory _GCodeThumbnail.fromJson(Map<String, dynamic> json) => _$GCodeThumbnailFromJson(json);

@override@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) final  int width;
@override@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) final  int height;
@override final  int size;
@override@JsonKey(name: 'relative_path') final  String relativePath;

/// Create a copy of GCodeThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GCodeThumbnailCopyWith<_GCodeThumbnail> get copyWith => __$GCodeThumbnailCopyWithImpl<_GCodeThumbnail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GCodeThumbnailToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GCodeThumbnail'))
    ..add(DiagnosticsProperty('width', width))..add(DiagnosticsProperty('height', height))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('relativePath', relativePath));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GCodeThumbnail&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.size, size) || other.size == size)&&(identical(other.relativePath, relativePath) || other.relativePath == relativePath));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,width,height,size,relativePath);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GCodeThumbnail(width: $width, height: $height, size: $size, relativePath: $relativePath)';
}


}

/// @nodoc
abstract mixin class _$GCodeThumbnailCopyWith<$Res> implements $GCodeThumbnailCopyWith<$Res> {
  factory _$GCodeThumbnailCopyWith(_GCodeThumbnail value, $Res Function(_GCodeThumbnail) _then) = __$GCodeThumbnailCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int width,@JsonKey(readValue: _potentiallyStringifiedIntegerToJson) int height, int size,@JsonKey(name: 'relative_path') String relativePath
});




}
/// @nodoc
class __$GCodeThumbnailCopyWithImpl<$Res>
    implements _$GCodeThumbnailCopyWith<$Res> {
  __$GCodeThumbnailCopyWithImpl(this._self, this._then);

  final _GCodeThumbnail _self;
  final $Res Function(_GCodeThumbnail) _then;

/// Create a copy of GCodeThumbnail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? width = null,Object? height = null,Object? size = null,Object? relativePath = null,}) {
  return _then(_GCodeThumbnail(
width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,relativePath: null == relativePath ? _self.relativePath : relativePath // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
