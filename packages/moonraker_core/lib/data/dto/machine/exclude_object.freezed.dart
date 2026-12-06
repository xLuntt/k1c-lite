// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exclude_object.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExcludeObject {

@JsonKey(name: 'current_object') String? get currentObject;@JsonKey(name: 'excluded_objects') List<String> get excludedObjects;@JsonKey() List<ParsedObject> get objects;
/// Create a copy of ExcludeObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExcludeObjectCopyWith<ExcludeObject> get copyWith => _$ExcludeObjectCopyWithImpl<ExcludeObject>(this as ExcludeObject, _$identity);

  /// Serializes this ExcludeObject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExcludeObject&&(identical(other.currentObject, currentObject) || other.currentObject == currentObject)&&const DeepCollectionEquality().equals(other.excludedObjects, excludedObjects)&&const DeepCollectionEquality().equals(other.objects, objects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentObject,const DeepCollectionEquality().hash(excludedObjects),const DeepCollectionEquality().hash(objects));

@override
String toString() {
  return 'ExcludeObject(currentObject: $currentObject, excludedObjects: $excludedObjects, objects: $objects)';
}


}

/// @nodoc
abstract mixin class $ExcludeObjectCopyWith<$Res>  {
  factory $ExcludeObjectCopyWith(ExcludeObject value, $Res Function(ExcludeObject) _then) = _$ExcludeObjectCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'current_object') String? currentObject,@JsonKey(name: 'excluded_objects') List<String> excludedObjects,@JsonKey() List<ParsedObject> objects
});




}
/// @nodoc
class _$ExcludeObjectCopyWithImpl<$Res>
    implements $ExcludeObjectCopyWith<$Res> {
  _$ExcludeObjectCopyWithImpl(this._self, this._then);

  final ExcludeObject _self;
  final $Res Function(ExcludeObject) _then;

/// Create a copy of ExcludeObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? currentObject = freezed,Object? excludedObjects = null,Object? objects = null,}) {
  return _then(_self.copyWith(
currentObject: freezed == currentObject ? _self.currentObject : currentObject // ignore: cast_nullable_to_non_nullable
as String?,excludedObjects: null == excludedObjects ? _self.excludedObjects : excludedObjects // ignore: cast_nullable_to_non_nullable
as List<String>,objects: null == objects ? _self.objects : objects // ignore: cast_nullable_to_non_nullable
as List<ParsedObject>,
  ));
}

}


/// Adds pattern-matching-related methods to [ExcludeObject].
extension ExcludeObjectPatterns on ExcludeObject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExcludeObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExcludeObject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExcludeObject value)  $default,){
final _that = this;
switch (_that) {
case _ExcludeObject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExcludeObject value)?  $default,){
final _that = this;
switch (_that) {
case _ExcludeObject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_object')  String? currentObject, @JsonKey(name: 'excluded_objects')  List<String> excludedObjects, @JsonKey()  List<ParsedObject> objects)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExcludeObject() when $default != null:
return $default(_that.currentObject,_that.excludedObjects,_that.objects);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'current_object')  String? currentObject, @JsonKey(name: 'excluded_objects')  List<String> excludedObjects, @JsonKey()  List<ParsedObject> objects)  $default,) {final _that = this;
switch (_that) {
case _ExcludeObject():
return $default(_that.currentObject,_that.excludedObjects,_that.objects);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'current_object')  String? currentObject, @JsonKey(name: 'excluded_objects')  List<String> excludedObjects, @JsonKey()  List<ParsedObject> objects)?  $default,) {final _that = this;
switch (_that) {
case _ExcludeObject() when $default != null:
return $default(_that.currentObject,_that.excludedObjects,_that.objects);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ExcludeObject extends ExcludeObject {
  const _ExcludeObject({@JsonKey(name: 'current_object') this.currentObject, @JsonKey(name: 'excluded_objects') final  List<String> excludedObjects = const [], @JsonKey() final  List<ParsedObject> objects = const []}): _excludedObjects = excludedObjects,_objects = objects,super._();
  factory _ExcludeObject.fromJson(Map<String, dynamic> json) => _$ExcludeObjectFromJson(json);

@override@JsonKey(name: 'current_object') final  String? currentObject;
 final  List<String> _excludedObjects;
@override@JsonKey(name: 'excluded_objects') List<String> get excludedObjects {
  if (_excludedObjects is EqualUnmodifiableListView) return _excludedObjects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excludedObjects);
}

 final  List<ParsedObject> _objects;
@override@JsonKey() List<ParsedObject> get objects {
  if (_objects is EqualUnmodifiableListView) return _objects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_objects);
}


/// Create a copy of ExcludeObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExcludeObjectCopyWith<_ExcludeObject> get copyWith => __$ExcludeObjectCopyWithImpl<_ExcludeObject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExcludeObjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExcludeObject&&(identical(other.currentObject, currentObject) || other.currentObject == currentObject)&&const DeepCollectionEquality().equals(other._excludedObjects, _excludedObjects)&&const DeepCollectionEquality().equals(other._objects, _objects));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,currentObject,const DeepCollectionEquality().hash(_excludedObjects),const DeepCollectionEquality().hash(_objects));

@override
String toString() {
  return 'ExcludeObject(currentObject: $currentObject, excludedObjects: $excludedObjects, objects: $objects)';
}


}

/// @nodoc
abstract mixin class _$ExcludeObjectCopyWith<$Res> implements $ExcludeObjectCopyWith<$Res> {
  factory _$ExcludeObjectCopyWith(_ExcludeObject value, $Res Function(_ExcludeObject) _then) = __$ExcludeObjectCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'current_object') String? currentObject,@JsonKey(name: 'excluded_objects') List<String> excludedObjects,@JsonKey() List<ParsedObject> objects
});




}
/// @nodoc
class __$ExcludeObjectCopyWithImpl<$Res>
    implements _$ExcludeObjectCopyWith<$Res> {
  __$ExcludeObjectCopyWithImpl(this._self, this._then);

  final _ExcludeObject _self;
  final $Res Function(_ExcludeObject) _then;

/// Create a copy of ExcludeObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? currentObject = freezed,Object? excludedObjects = null,Object? objects = null,}) {
  return _then(_ExcludeObject(
currentObject: freezed == currentObject ? _self.currentObject : currentObject // ignore: cast_nullable_to_non_nullable
as String?,excludedObjects: null == excludedObjects ? _self._excludedObjects : excludedObjects // ignore: cast_nullable_to_non_nullable
as List<String>,objects: null == objects ? _self._objects : objects // ignore: cast_nullable_to_non_nullable
as List<ParsedObject>,
  ));
}


}


/// @nodoc
mixin _$ParsedObject {

 String get name;@Vector2Converter() Vector2 get center;@Vector2Converter()@JsonKey(name: 'polygon') List<Vector2> get polygons;
/// Create a copy of ParsedObject
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParsedObjectCopyWith<ParsedObject> get copyWith => _$ParsedObjectCopyWithImpl<ParsedObject>(this as ParsedObject, _$identity);

  /// Serializes this ParsedObject to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParsedObject&&(identical(other.name, name) || other.name == name)&&(identical(other.center, center) || other.center == center)&&const DeepCollectionEquality().equals(other.polygons, polygons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,center,const DeepCollectionEquality().hash(polygons));

@override
String toString() {
  return 'ParsedObject(name: $name, center: $center, polygons: $polygons)';
}


}

/// @nodoc
abstract mixin class $ParsedObjectCopyWith<$Res>  {
  factory $ParsedObjectCopyWith(ParsedObject value, $Res Function(ParsedObject) _then) = _$ParsedObjectCopyWithImpl;
@useResult
$Res call({
 String name,@Vector2Converter() Vector2 center,@Vector2Converter()@JsonKey(name: 'polygon') List<Vector2> polygons
});




}
/// @nodoc
class _$ParsedObjectCopyWithImpl<$Res>
    implements $ParsedObjectCopyWith<$Res> {
  _$ParsedObjectCopyWithImpl(this._self, this._then);

  final ParsedObject _self;
  final $Res Function(ParsedObject) _then;

/// Create a copy of ParsedObject
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? center = null,Object? polygons = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as Vector2,polygons: null == polygons ? _self.polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<Vector2>,
  ));
}

}


/// Adds pattern-matching-related methods to [ParsedObject].
extension ParsedObjectPatterns on ParsedObject {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParsedObject value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParsedObject() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParsedObject value)  $default,){
final _that = this;
switch (_that) {
case _ParsedObject():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParsedObject value)?  $default,){
final _that = this;
switch (_that) {
case _ParsedObject() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @Vector2Converter()  Vector2 center, @Vector2Converter()@JsonKey(name: 'polygon')  List<Vector2> polygons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParsedObject() when $default != null:
return $default(_that.name,_that.center,_that.polygons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @Vector2Converter()  Vector2 center, @Vector2Converter()@JsonKey(name: 'polygon')  List<Vector2> polygons)  $default,) {final _that = this;
switch (_that) {
case _ParsedObject():
return $default(_that.name,_that.center,_that.polygons);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @Vector2Converter()  Vector2 center, @Vector2Converter()@JsonKey(name: 'polygon')  List<Vector2> polygons)?  $default,) {final _that = this;
switch (_that) {
case _ParsedObject() when $default != null:
return $default(_that.name,_that.center,_that.polygons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParsedObject implements ParsedObject {
  const _ParsedObject({required this.name, @Vector2Converter() required this.center, @Vector2Converter()@JsonKey(name: 'polygon') final  List<Vector2> polygons = const []}): _polygons = polygons;
  factory _ParsedObject.fromJson(Map<String, dynamic> json) => _$ParsedObjectFromJson(json);

@override final  String name;
@override@Vector2Converter() final  Vector2 center;
 final  List<Vector2> _polygons;
@override@Vector2Converter()@JsonKey(name: 'polygon') List<Vector2> get polygons {
  if (_polygons is EqualUnmodifiableListView) return _polygons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_polygons);
}


/// Create a copy of ParsedObject
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParsedObjectCopyWith<_ParsedObject> get copyWith => __$ParsedObjectCopyWithImpl<_ParsedObject>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParsedObjectToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParsedObject&&(identical(other.name, name) || other.name == name)&&(identical(other.center, center) || other.center == center)&&const DeepCollectionEquality().equals(other._polygons, _polygons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,center,const DeepCollectionEquality().hash(_polygons));

@override
String toString() {
  return 'ParsedObject(name: $name, center: $center, polygons: $polygons)';
}


}

/// @nodoc
abstract mixin class _$ParsedObjectCopyWith<$Res> implements $ParsedObjectCopyWith<$Res> {
  factory _$ParsedObjectCopyWith(_ParsedObject value, $Res Function(_ParsedObject) _then) = __$ParsedObjectCopyWithImpl;
@override @useResult
$Res call({
 String name,@Vector2Converter() Vector2 center,@Vector2Converter()@JsonKey(name: 'polygon') List<Vector2> polygons
});




}
/// @nodoc
class __$ParsedObjectCopyWithImpl<$Res>
    implements _$ParsedObjectCopyWith<$Res> {
  __$ParsedObjectCopyWithImpl(this._self, this._then);

  final _ParsedObject _self;
  final $Res Function(_ParsedObject) _then;

/// Create a copy of ParsedObject
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? center = null,Object? polygons = null,}) {
  return _then(_ParsedObject(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,center: null == center ? _self.center : center // ignore: cast_nullable_to_non_nullable
as Vector2,polygons: null == polygons ? _self._polygons : polygons // ignore: cast_nullable_to_non_nullable
as List<Vector2>,
  ));
}


}

// dart format on
