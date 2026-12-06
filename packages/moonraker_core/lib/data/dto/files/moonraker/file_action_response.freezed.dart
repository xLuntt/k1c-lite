// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_action_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileActionResponse {

 FileAction get action; FileItem get item; FileItem? get sourceItem;
/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileActionResponseCopyWith<FileActionResponse> get copyWith => _$FileActionResponseCopyWithImpl<FileActionResponse>(this as FileActionResponse, _$identity);

  /// Serializes this FileActionResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FileActionResponse&&(identical(other.action, action) || other.action == action)&&(identical(other.item, item) || other.item == item)&&(identical(other.sourceItem, sourceItem) || other.sourceItem == sourceItem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,item,sourceItem);

@override
String toString() {
  return 'FileActionResponse(action: $action, item: $item, sourceItem: $sourceItem)';
}


}

/// @nodoc
abstract mixin class $FileActionResponseCopyWith<$Res>  {
  factory $FileActionResponseCopyWith(FileActionResponse value, $Res Function(FileActionResponse) _then) = _$FileActionResponseCopyWithImpl;
@useResult
$Res call({
 FileAction action, FileItem item, FileItem? sourceItem
});


$FileItemCopyWith<$Res> get item;$FileItemCopyWith<$Res>? get sourceItem;

}
/// @nodoc
class _$FileActionResponseCopyWithImpl<$Res>
    implements $FileActionResponseCopyWith<$Res> {
  _$FileActionResponseCopyWithImpl(this._self, this._then);

  final FileActionResponse _self;
  final $Res Function(FileActionResponse) _then;

/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = null,Object? item = null,Object? sourceItem = freezed,}) {
  return _then(_self.copyWith(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as FileAction,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as FileItem,sourceItem: freezed == sourceItem ? _self.sourceItem : sourceItem // ignore: cast_nullable_to_non_nullable
as FileItem?,
  ));
}
/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FileItemCopyWith<$Res> get item {
  
  return $FileItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FileItemCopyWith<$Res>? get sourceItem {
    if (_self.sourceItem == null) {
    return null;
  }

  return $FileItemCopyWith<$Res>(_self.sourceItem!, (value) {
    return _then(_self.copyWith(sourceItem: value));
  });
}
}


/// Adds pattern-matching-related methods to [FileActionResponse].
extension FileActionResponsePatterns on FileActionResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FileActionResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FileActionResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FileActionResponse value)  $default,){
final _that = this;
switch (_that) {
case _FileActionResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FileActionResponse value)?  $default,){
final _that = this;
switch (_that) {
case _FileActionResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FileAction action,  FileItem item,  FileItem? sourceItem)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FileActionResponse() when $default != null:
return $default(_that.action,_that.item,_that.sourceItem);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FileAction action,  FileItem item,  FileItem? sourceItem)  $default,) {final _that = this;
switch (_that) {
case _FileActionResponse():
return $default(_that.action,_that.item,_that.sourceItem);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FileAction action,  FileItem item,  FileItem? sourceItem)?  $default,) {final _that = this;
switch (_that) {
case _FileActionResponse() when $default != null:
return $default(_that.action,_that.item,_that.sourceItem);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _FileActionResponse implements FileActionResponse {
  const _FileActionResponse({required this.action, required this.item, this.sourceItem});
  factory _FileActionResponse.fromJson(Map<String, dynamic> json) => _$FileActionResponseFromJson(json);

@override final  FileAction action;
@override final  FileItem item;
@override final  FileItem? sourceItem;

/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FileActionResponseCopyWith<_FileActionResponse> get copyWith => __$FileActionResponseCopyWithImpl<_FileActionResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FileActionResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FileActionResponse&&(identical(other.action, action) || other.action == action)&&(identical(other.item, item) || other.item == item)&&(identical(other.sourceItem, sourceItem) || other.sourceItem == sourceItem));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,action,item,sourceItem);

@override
String toString() {
  return 'FileActionResponse(action: $action, item: $item, sourceItem: $sourceItem)';
}


}

/// @nodoc
abstract mixin class _$FileActionResponseCopyWith<$Res> implements $FileActionResponseCopyWith<$Res> {
  factory _$FileActionResponseCopyWith(_FileActionResponse value, $Res Function(_FileActionResponse) _then) = __$FileActionResponseCopyWithImpl;
@override @useResult
$Res call({
 FileAction action, FileItem item, FileItem? sourceItem
});


@override $FileItemCopyWith<$Res> get item;@override $FileItemCopyWith<$Res>? get sourceItem;

}
/// @nodoc
class __$FileActionResponseCopyWithImpl<$Res>
    implements _$FileActionResponseCopyWith<$Res> {
  __$FileActionResponseCopyWithImpl(this._self, this._then);

  final _FileActionResponse _self;
  final $Res Function(_FileActionResponse) _then;

/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = null,Object? item = null,Object? sourceItem = freezed,}) {
  return _then(_FileActionResponse(
action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as FileAction,item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as FileItem,sourceItem: freezed == sourceItem ? _self.sourceItem : sourceItem // ignore: cast_nullable_to_non_nullable
as FileItem?,
  ));
}

/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FileItemCopyWith<$Res> get item {
  
  return $FileItemCopyWith<$Res>(_self.item, (value) {
    return _then(_self.copyWith(item: value));
  });
}/// Create a copy of FileActionResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FileItemCopyWith<$Res>? get sourceItem {
    if (_self.sourceItem == null) {
    return null;
  }

  return $FileItemCopyWith<$Res>(_self.sourceItem!, (value) {
    return _then(_self.copyWith(sourceItem: value));
  });
}
}

// dart format on
