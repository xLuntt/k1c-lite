// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_roots.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileRoot implements DiagnosticableTreeMixin {

 String get name; String get path; String? get permissions;
/// Create a copy of FileRoot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileRootCopyWith<FileRoot> get copyWith => _$FileRootCopyWithImpl<FileRoot>(this as FileRoot, _$identity);

  /// Serializes this FileRoot to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'FileRoot'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('path', path))..add(DiagnosticsProperty('permissions', permissions));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FileRoot&&(identical(other.name, name) || other.name == name)&&(identical(other.path, path) || other.path == path)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,path,permissions);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'FileRoot(name: $name, path: $path, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class $FileRootCopyWith<$Res>  {
  factory $FileRootCopyWith(FileRoot value, $Res Function(FileRoot) _then) = _$FileRootCopyWithImpl;
@useResult
$Res call({
 String name, String path, String? permissions
});




}
/// @nodoc
class _$FileRootCopyWithImpl<$Res>
    implements $FileRootCopyWith<$Res> {
  _$FileRootCopyWithImpl(this._self, this._then);

  final FileRoot _self;
  final $Res Function(FileRoot) _then;

/// Create a copy of FileRoot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? path = null,Object? permissions = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [FileRoot].
extension FileRootPatterns on FileRoot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FileRoot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FileRoot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FileRoot value)  $default,){
final _that = this;
switch (_that) {
case _FileRoot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FileRoot value)?  $default,){
final _that = this;
switch (_that) {
case _FileRoot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String path,  String? permissions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FileRoot() when $default != null:
return $default(_that.name,_that.path,_that.permissions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String path,  String? permissions)  $default,) {final _that = this;
switch (_that) {
case _FileRoot():
return $default(_that.name,_that.path,_that.permissions);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String path,  String? permissions)?  $default,) {final _that = this;
switch (_that) {
case _FileRoot() when $default != null:
return $default(_that.name,_that.path,_that.permissions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FileRoot with DiagnosticableTreeMixin implements FileRoot {
  const _FileRoot({required this.name, required this.path, this.permissions});
  factory _FileRoot.fromJson(Map<String, dynamic> json) => _$FileRootFromJson(json);

@override final  String name;
@override final  String path;
@override final  String? permissions;

/// Create a copy of FileRoot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FileRootCopyWith<_FileRoot> get copyWith => __$FileRootCopyWithImpl<_FileRoot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FileRootToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'FileRoot'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('path', path))..add(DiagnosticsProperty('permissions', permissions));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FileRoot&&(identical(other.name, name) || other.name == name)&&(identical(other.path, path) || other.path == path)&&(identical(other.permissions, permissions) || other.permissions == permissions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,path,permissions);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'FileRoot(name: $name, path: $path, permissions: $permissions)';
}


}

/// @nodoc
abstract mixin class _$FileRootCopyWith<$Res> implements $FileRootCopyWith<$Res> {
  factory _$FileRootCopyWith(_FileRoot value, $Res Function(_FileRoot) _then) = __$FileRootCopyWithImpl;
@override @useResult
$Res call({
 String name, String path, String? permissions
});




}
/// @nodoc
class __$FileRootCopyWithImpl<$Res>
    implements _$FileRootCopyWith<$Res> {
  __$FileRootCopyWithImpl(this._self, this._then);

  final _FileRoot _self;
  final $Res Function(_FileRoot) _then;

/// Create a copy of FileRoot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? path = null,Object? permissions = freezed,}) {
  return _then(_FileRoot(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,permissions: freezed == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
