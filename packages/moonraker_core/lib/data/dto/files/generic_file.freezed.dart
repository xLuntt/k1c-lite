// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generic_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GenericFile implements DiagnosticableTreeMixin {

@JsonKey(name: 'filename') String get name; String get parentPath; double get modified; int get size; String get permissions;
/// Create a copy of GenericFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GenericFileCopyWith<GenericFile> get copyWith => _$GenericFileCopyWithImpl<GenericFile>(this as GenericFile, _$identity);

  /// Serializes this GenericFile to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GenericFile'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('parentPath', parentPath))..add(DiagnosticsProperty('modified', modified))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('permissions', permissions));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GenericFile&&(identical(other.name, name) || other.name == name)&&(identical(other.parentPath, parentPath) || other.parentPath == parentPath)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.size, size) || other.size == size)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,parentPath,modified,size,permissions);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GenericFile(name: $name, parentPath: $parentPath, modified: $modified, size: $size, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $GenericFileCopyWith<$Res>  {
  factory $GenericFileCopyWith(GenericFile value, $Res Function(GenericFile) _then) = _$GenericFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'filename') String name, String parentPath, double modified, int size, String permissions
});




}
/// @nodoc
class _$GenericFileCopyWithImpl<$Res>
    implements $GenericFileCopyWith<$Res> {
  _$GenericFileCopyWithImpl(this._self, this._then);

  final GenericFile _self;
  final $Res Function(GenericFile) _then;

/// Create a copy of GenericFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? parentPath = null,Object? modified = null,Object? size = null,Object? permissions = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentPath: null == parentPath ? _self.parentPath : parentPath // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GenericFile].
extension GenericFilePatterns on GenericFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GenericFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenericFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GenericFile value)  $default,){
final _that = this;
switch (_that) {
case _GenericFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GenericFile value)?  $default,){
final _that = this;
switch (_that) {
case _GenericFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  String permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenericFile() when $default != null:
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  String permissions)  $default,) {final _that = this;
switch (_that) {
case _GenericFile():
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.permissions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'filename')  String name,  String parentPath,  double modified,  int size,  String permissions)?  $default,) {final _that = this;
switch (_that) {
case _GenericFile() when $default != null:
return $default(_that.name,_that.parentPath,_that.modified,_that.size,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
@StringDoubleConverter()
class _GenericFile extends GenericFile with DiagnosticableTreeMixin {
  const _GenericFile({@JsonKey(name: 'filename') required this.name, required this.parentPath, required this.modified, required this.size, this.permissions = ''}): super._();
  factory _GenericFile.fromJson(Map<String, dynamic> json) => _$GenericFileFromJson(json);

@override@JsonKey(name: 'filename') final  String name;
@override final  String parentPath;
@override final  double modified;
@override final  int size;
@override@JsonKey() final  String permissions;

/// Create a copy of GenericFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GenericFileCopyWith<_GenericFile> get copyWith => __$GenericFileCopyWithImpl<_GenericFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GenericFileToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'GenericFile'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('parentPath', parentPath))..add(DiagnosticsProperty('modified', modified))..add(DiagnosticsProperty('size', size))..add(DiagnosticsProperty('permissions', permissions));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenericFile&&(identical(other.name, name) || other.name == name)&&(identical(other.parentPath, parentPath) || other.parentPath == parentPath)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.size, size) || other.size == size)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,parentPath,modified,size,permissions);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'GenericFile(name: $name, parentPath: $parentPath, modified: $modified, size: $size, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$GenericFileCopyWith<$Res> implements $GenericFileCopyWith<$Res> {
  factory _$GenericFileCopyWith(_GenericFile value, $Res Function(_GenericFile) _then) = __$GenericFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'filename') String name, String parentPath, double modified, int size, String permissions
});




}
/// @nodoc
class __$GenericFileCopyWithImpl<$Res>
    implements _$GenericFileCopyWith<$Res> {
  __$GenericFileCopyWithImpl(this._self, this._then);

  final _GenericFile _self;
  final $Res Function(_GenericFile) _then;

/// Create a copy of GenericFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? parentPath = null,Object? modified = null,Object? size = null,Object? permissions = null,}) {
  return _then(_GenericFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentPath: null == parentPath ? _self.parentPath : parentPath // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as double,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
