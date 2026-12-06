// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bed_mesh_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BedMeshProfile {

 String get name;/// List of Z values. Outer list is X, inner list is Y, value is Z
// @JsonKey(fromJson: _bedMeshPoints, readValue: _bedMeshPointsCords, includeToJson: false)
// @Default([])
// List<MeshPoint> points,
 List<List<double>> get points; BedMeshParams get meshParams;
/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BedMeshProfileCopyWith<BedMeshProfile> get copyWith => _$BedMeshProfileCopyWithImpl<BedMeshProfile>(this as BedMeshProfile, _$identity);

  /// Serializes this BedMeshProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BedMeshProfile&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.points, points)&&(identical(other.meshParams, meshParams) || other.meshParams == meshParams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(points),meshParams);

@override
String toString() {
  return 'BedMeshProfile(name: $name, points: $points, meshParams: $meshParams)';
}


}

/// @nodoc
abstract mixin class $BedMeshProfileCopyWith<$Res>  {
  factory $BedMeshProfileCopyWith(BedMeshProfile value, $Res Function(BedMeshProfile) _then) = _$BedMeshProfileCopyWithImpl;
@useResult
$Res call({
 String name, List<List<double>> points, BedMeshParams meshParams
});


$BedMeshParamsCopyWith<$Res> get meshParams;

}
/// @nodoc
class _$BedMeshProfileCopyWithImpl<$Res>
    implements $BedMeshProfileCopyWith<$Res> {
  _$BedMeshProfileCopyWithImpl(this._self, this._then);

  final BedMeshProfile _self;
  final $Res Function(BedMeshProfile) _then;

/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? points = null,Object? meshParams = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self.points : points // ignore: cast_nullable_to_non_nullable
as List<List<double>>,meshParams: null == meshParams ? _self.meshParams : meshParams // ignore: cast_nullable_to_non_nullable
as BedMeshParams,
  ));
}
/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedMeshParamsCopyWith<$Res> get meshParams {
  
  return $BedMeshParamsCopyWith<$Res>(_self.meshParams, (value) {
    return _then(_self.copyWith(meshParams: value));
  });
}
}


/// Adds pattern-matching-related methods to [BedMeshProfile].
extension BedMeshProfilePatterns on BedMeshProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BedMeshProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BedMeshProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BedMeshProfile value)  $default,){
final _that = this;
switch (_that) {
case _BedMeshProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BedMeshProfile value)?  $default,){
final _that = this;
switch (_that) {
case _BedMeshProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<List<double>> points,  BedMeshParams meshParams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BedMeshProfile() when $default != null:
return $default(_that.name,_that.points,_that.meshParams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<List<double>> points,  BedMeshParams meshParams)  $default,) {final _that = this;
switch (_that) {
case _BedMeshProfile():
return $default(_that.name,_that.points,_that.meshParams);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<List<double>> points,  BedMeshParams meshParams)?  $default,) {final _that = this;
switch (_that) {
case _BedMeshProfile() when $default != null:
return $default(_that.name,_that.points,_that.meshParams);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _BedMeshProfile extends BedMeshProfile {
  const _BedMeshProfile({required this.name, final  List<List<double>> points = const [], required this.meshParams}): _points = points,super._();
  factory _BedMeshProfile.fromJson(Map<String, dynamic> json) => _$BedMeshProfileFromJson(json);

@override final  String name;
/// List of Z values. Outer list is X, inner list is Y, value is Z
// @JsonKey(fromJson: _bedMeshPoints, readValue: _bedMeshPointsCords, includeToJson: false)
// @Default([])
// List<MeshPoint> points,
 final  List<List<double>> _points;
/// List of Z values. Outer list is X, inner list is Y, value is Z
// @JsonKey(fromJson: _bedMeshPoints, readValue: _bedMeshPointsCords, includeToJson: false)
// @Default([])
// List<MeshPoint> points,
@override@JsonKey() List<List<double>> get points {
  if (_points is EqualUnmodifiableListView) return _points;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_points);
}

@override final  BedMeshParams meshParams;

/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BedMeshProfileCopyWith<_BedMeshProfile> get copyWith => __$BedMeshProfileCopyWithImpl<_BedMeshProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BedMeshProfileToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BedMeshProfile&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._points, _points)&&(identical(other.meshParams, meshParams) || other.meshParams == meshParams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_points),meshParams);

@override
String toString() {
  return 'BedMeshProfile(name: $name, points: $points, meshParams: $meshParams)';
}


}

/// @nodoc
abstract mixin class _$BedMeshProfileCopyWith<$Res> implements $BedMeshProfileCopyWith<$Res> {
  factory _$BedMeshProfileCopyWith(_BedMeshProfile value, $Res Function(_BedMeshProfile) _then) = __$BedMeshProfileCopyWithImpl;
@override @useResult
$Res call({
 String name, List<List<double>> points, BedMeshParams meshParams
});


@override $BedMeshParamsCopyWith<$Res> get meshParams;

}
/// @nodoc
class __$BedMeshProfileCopyWithImpl<$Res>
    implements _$BedMeshProfileCopyWith<$Res> {
  __$BedMeshProfileCopyWithImpl(this._self, this._then);

  final _BedMeshProfile _self;
  final $Res Function(_BedMeshProfile) _then;

/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? points = null,Object? meshParams = null,}) {
  return _then(_BedMeshProfile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,points: null == points ? _self._points : points // ignore: cast_nullable_to_non_nullable
as List<List<double>>,meshParams: null == meshParams ? _self.meshParams : meshParams // ignore: cast_nullable_to_non_nullable
as BedMeshParams,
  ));
}

/// Create a copy of BedMeshProfile
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BedMeshParamsCopyWith<$Res> get meshParams {
  
  return $BedMeshParamsCopyWith<$Res>(_self.meshParams, (value) {
    return _then(_self.copyWith(meshParams: value));
  });
}
}


/// @nodoc
mixin _$BedMeshParams {

 double get minX; double get maxX; double get minY; double get maxY; int get xCount; int get yCount;@JsonKey(name: 'mesh_x_pps') int get meshXPPS;@JsonKey(name: 'mesh_y_pps') int get meshYPPS; String get algo; double get tension;
/// Create a copy of BedMeshParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BedMeshParamsCopyWith<BedMeshParams> get copyWith => _$BedMeshParamsCopyWithImpl<BedMeshParams>(this as BedMeshParams, _$identity);

  /// Serializes this BedMeshParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BedMeshParams&&(identical(other.minX, minX) || other.minX == minX)&&(identical(other.maxX, maxX) || other.maxX == maxX)&&(identical(other.minY, minY) || other.minY == minY)&&(identical(other.maxY, maxY) || other.maxY == maxY)&&(identical(other.xCount, xCount) || other.xCount == xCount)&&(identical(other.yCount, yCount) || other.yCount == yCount)&&(identical(other.meshXPPS, meshXPPS) || other.meshXPPS == meshXPPS)&&(identical(other.meshYPPS, meshYPPS) || other.meshYPPS == meshYPPS)&&(identical(other.algo, algo) || other.algo == algo)&&(identical(other.tension, tension) || other.tension == tension));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minX,maxX,minY,maxY,xCount,yCount,meshXPPS,meshYPPS,algo,tension);

@override
String toString() {
  return 'BedMeshParams(minX: $minX, maxX: $maxX, minY: $minY, maxY: $maxY, xCount: $xCount, yCount: $yCount, meshXPPS: $meshXPPS, meshYPPS: $meshYPPS, algo: $algo, tension: $tension)';
}


}

/// @nodoc
abstract mixin class $BedMeshParamsCopyWith<$Res>  {
  factory $BedMeshParamsCopyWith(BedMeshParams value, $Res Function(BedMeshParams) _then) = _$BedMeshParamsCopyWithImpl;
@useResult
$Res call({
 double minX, double maxX, double minY, double maxY, int xCount, int yCount,@JsonKey(name: 'mesh_x_pps') int meshXPPS,@JsonKey(name: 'mesh_y_pps') int meshYPPS, String algo, double tension
});




}
/// @nodoc
class _$BedMeshParamsCopyWithImpl<$Res>
    implements $BedMeshParamsCopyWith<$Res> {
  _$BedMeshParamsCopyWithImpl(this._self, this._then);

  final BedMeshParams _self;
  final $Res Function(BedMeshParams) _then;

/// Create a copy of BedMeshParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minX = null,Object? maxX = null,Object? minY = null,Object? maxY = null,Object? xCount = null,Object? yCount = null,Object? meshXPPS = null,Object? meshYPPS = null,Object? algo = null,Object? tension = null,}) {
  return _then(_self.copyWith(
minX: null == minX ? _self.minX : minX // ignore: cast_nullable_to_non_nullable
as double,maxX: null == maxX ? _self.maxX : maxX // ignore: cast_nullable_to_non_nullable
as double,minY: null == minY ? _self.minY : minY // ignore: cast_nullable_to_non_nullable
as double,maxY: null == maxY ? _self.maxY : maxY // ignore: cast_nullable_to_non_nullable
as double,xCount: null == xCount ? _self.xCount : xCount // ignore: cast_nullable_to_non_nullable
as int,yCount: null == yCount ? _self.yCount : yCount // ignore: cast_nullable_to_non_nullable
as int,meshXPPS: null == meshXPPS ? _self.meshXPPS : meshXPPS // ignore: cast_nullable_to_non_nullable
as int,meshYPPS: null == meshYPPS ? _self.meshYPPS : meshYPPS // ignore: cast_nullable_to_non_nullable
as int,algo: null == algo ? _self.algo : algo // ignore: cast_nullable_to_non_nullable
as String,tension: null == tension ? _self.tension : tension // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [BedMeshParams].
extension BedMeshParamsPatterns on BedMeshParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BedMeshParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BedMeshParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BedMeshParams value)  $default,){
final _that = this;
switch (_that) {
case _BedMeshParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BedMeshParams value)?  $default,){
final _that = this;
switch (_that) {
case _BedMeshParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double minX,  double maxX,  double minY,  double maxY,  int xCount,  int yCount, @JsonKey(name: 'mesh_x_pps')  int meshXPPS, @JsonKey(name: 'mesh_y_pps')  int meshYPPS,  String algo,  double tension)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BedMeshParams() when $default != null:
return $default(_that.minX,_that.maxX,_that.minY,_that.maxY,_that.xCount,_that.yCount,_that.meshXPPS,_that.meshYPPS,_that.algo,_that.tension);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double minX,  double maxX,  double minY,  double maxY,  int xCount,  int yCount, @JsonKey(name: 'mesh_x_pps')  int meshXPPS, @JsonKey(name: 'mesh_y_pps')  int meshYPPS,  String algo,  double tension)  $default,) {final _that = this;
switch (_that) {
case _BedMeshParams():
return $default(_that.minX,_that.maxX,_that.minY,_that.maxY,_that.xCount,_that.yCount,_that.meshXPPS,_that.meshYPPS,_that.algo,_that.tension);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double minX,  double maxX,  double minY,  double maxY,  int xCount,  int yCount, @JsonKey(name: 'mesh_x_pps')  int meshXPPS, @JsonKey(name: 'mesh_y_pps')  int meshYPPS,  String algo,  double tension)?  $default,) {final _that = this;
switch (_that) {
case _BedMeshParams() when $default != null:
return $default(_that.minX,_that.maxX,_that.minY,_that.maxY,_that.xCount,_that.yCount,_that.meshXPPS,_that.meshYPPS,_that.algo,_that.tension);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _BedMeshParams implements BedMeshParams {
  const _BedMeshParams({required this.minX, required this.maxX, required this.minY, required this.maxY, required this.xCount, required this.yCount, @JsonKey(name: 'mesh_x_pps') required this.meshXPPS, @JsonKey(name: 'mesh_y_pps') required this.meshYPPS, required this.algo, required this.tension});
  factory _BedMeshParams.fromJson(Map<String, dynamic> json) => _$BedMeshParamsFromJson(json);

@override final  double minX;
@override final  double maxX;
@override final  double minY;
@override final  double maxY;
@override final  int xCount;
@override final  int yCount;
@override@JsonKey(name: 'mesh_x_pps') final  int meshXPPS;
@override@JsonKey(name: 'mesh_y_pps') final  int meshYPPS;
@override final  String algo;
@override final  double tension;

/// Create a copy of BedMeshParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BedMeshParamsCopyWith<_BedMeshParams> get copyWith => __$BedMeshParamsCopyWithImpl<_BedMeshParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BedMeshParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BedMeshParams&&(identical(other.minX, minX) || other.minX == minX)&&(identical(other.maxX, maxX) || other.maxX == maxX)&&(identical(other.minY, minY) || other.minY == minY)&&(identical(other.maxY, maxY) || other.maxY == maxY)&&(identical(other.xCount, xCount) || other.xCount == xCount)&&(identical(other.yCount, yCount) || other.yCount == yCount)&&(identical(other.meshXPPS, meshXPPS) || other.meshXPPS == meshXPPS)&&(identical(other.meshYPPS, meshYPPS) || other.meshYPPS == meshYPPS)&&(identical(other.algo, algo) || other.algo == algo)&&(identical(other.tension, tension) || other.tension == tension));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,minX,maxX,minY,maxY,xCount,yCount,meshXPPS,meshYPPS,algo,tension);

@override
String toString() {
  return 'BedMeshParams(minX: $minX, maxX: $maxX, minY: $minY, maxY: $maxY, xCount: $xCount, yCount: $yCount, meshXPPS: $meshXPPS, meshYPPS: $meshYPPS, algo: $algo, tension: $tension)';
}


}

/// @nodoc
abstract mixin class _$BedMeshParamsCopyWith<$Res> implements $BedMeshParamsCopyWith<$Res> {
  factory _$BedMeshParamsCopyWith(_BedMeshParams value, $Res Function(_BedMeshParams) _then) = __$BedMeshParamsCopyWithImpl;
@override @useResult
$Res call({
 double minX, double maxX, double minY, double maxY, int xCount, int yCount,@JsonKey(name: 'mesh_x_pps') int meshXPPS,@JsonKey(name: 'mesh_y_pps') int meshYPPS, String algo, double tension
});




}
/// @nodoc
class __$BedMeshParamsCopyWithImpl<$Res>
    implements _$BedMeshParamsCopyWith<$Res> {
  __$BedMeshParamsCopyWithImpl(this._self, this._then);

  final _BedMeshParams _self;
  final $Res Function(_BedMeshParams) _then;

/// Create a copy of BedMeshParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minX = null,Object? maxX = null,Object? minY = null,Object? maxY = null,Object? xCount = null,Object? yCount = null,Object? meshXPPS = null,Object? meshYPPS = null,Object? algo = null,Object? tension = null,}) {
  return _then(_BedMeshParams(
minX: null == minX ? _self.minX : minX // ignore: cast_nullable_to_non_nullable
as double,maxX: null == maxX ? _self.maxX : maxX // ignore: cast_nullable_to_non_nullable
as double,minY: null == minY ? _self.minY : minY // ignore: cast_nullable_to_non_nullable
as double,maxY: null == maxY ? _self.maxY : maxY // ignore: cast_nullable_to_non_nullable
as double,xCount: null == xCount ? _self.xCount : xCount // ignore: cast_nullable_to_non_nullable
as int,yCount: null == yCount ? _self.yCount : yCount // ignore: cast_nullable_to_non_nullable
as int,meshXPPS: null == meshXPPS ? _self.meshXPPS : meshXPPS // ignore: cast_nullable_to_non_nullable
as int,meshYPPS: null == meshYPPS ? _self.meshYPPS : meshYPPS // ignore: cast_nullable_to_non_nullable
as int,algo: null == algo ? _self.algo : algo // ignore: cast_nullable_to_non_nullable
as String,tension: null == tension ? _self.tension : tension // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
