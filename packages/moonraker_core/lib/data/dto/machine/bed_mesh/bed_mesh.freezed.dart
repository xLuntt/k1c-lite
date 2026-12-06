// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bed_mesh.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BedMesh {

@JsonKey(readValue: _profileName) String? get profileName;@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) get meshMin;@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) get meshMax; List<List<double>> get probedMatrix;// Same as probed in profiles
 List<List<double>> get meshMatrix;// The Calculated Mesh based on the probed values
@JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles) List<BedMeshProfile> get profiles;
/// Create a copy of BedMesh
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BedMeshCopyWith<BedMesh> get copyWith => _$BedMeshCopyWithImpl<BedMesh>(this as BedMesh, _$identity);

  /// Serializes this BedMesh to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BedMesh&&(identical(other.profileName, profileName) || other.profileName == profileName)&&(identical(other.meshMin, meshMin) || other.meshMin == meshMin)&&(identical(other.meshMax, meshMax) || other.meshMax == meshMax)&&const DeepCollectionEquality().equals(other.probedMatrix, probedMatrix)&&const DeepCollectionEquality().equals(other.meshMatrix, meshMatrix)&&const DeepCollectionEquality().equals(other.profiles, profiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,profileName,meshMin,meshMax,const DeepCollectionEquality().hash(probedMatrix),const DeepCollectionEquality().hash(meshMatrix),const DeepCollectionEquality().hash(profiles));

@override
String toString() {
  return 'BedMesh(profileName: $profileName, meshMin: $meshMin, meshMax: $meshMax, probedMatrix: $probedMatrix, meshMatrix: $meshMatrix, profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class $BedMeshCopyWith<$Res>  {
  factory $BedMeshCopyWith(BedMesh value, $Res Function(BedMesh) _then) = _$BedMeshCopyWithImpl;
@useResult
$Res call({
@JsonKey(readValue: _profileName) String? profileName,@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) meshMin,@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) meshMax, List<List<double>> probedMatrix, List<List<double>> meshMatrix,@JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles) List<BedMeshProfile> profiles
});




}
/// @nodoc
class _$BedMeshCopyWithImpl<$Res>
    implements $BedMeshCopyWith<$Res> {
  _$BedMeshCopyWithImpl(this._self, this._then);

  final BedMesh _self;
  final $Res Function(BedMesh) _then;

/// Create a copy of BedMesh
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? profileName = freezed,Object? meshMin = null,Object? meshMax = null,Object? probedMatrix = null,Object? meshMatrix = null,Object? profiles = null,}) {
  return _then(_self.copyWith(
profileName: freezed == profileName ? _self.profileName : profileName // ignore: cast_nullable_to_non_nullable
as String?,meshMin: null == meshMin ? _self.meshMin : meshMin // ignore: cast_nullable_to_non_nullable
as (double, double),meshMax: null == meshMax ? _self.meshMax : meshMax // ignore: cast_nullable_to_non_nullable
as (double, double),probedMatrix: null == probedMatrix ? _self.probedMatrix : probedMatrix // ignore: cast_nullable_to_non_nullable
as List<List<double>>,meshMatrix: null == meshMatrix ? _self.meshMatrix : meshMatrix // ignore: cast_nullable_to_non_nullable
as List<List<double>>,profiles: null == profiles ? _self.profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<BedMeshProfile>,
  ));
}

}


/// Adds pattern-matching-related methods to [BedMesh].
extension BedMeshPatterns on BedMesh {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BedMesh value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BedMesh() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BedMesh value)  $default,){
final _that = this;
switch (_that) {
case _BedMesh():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BedMesh value)?  $default,){
final _that = this;
switch (_that) {
case _BedMesh() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(readValue: _profileName)  String? profileName, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMin, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMax,  List<List<double>> probedMatrix,  List<List<double>> meshMatrix, @JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles)  List<BedMeshProfile> profiles)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BedMesh() when $default != null:
return $default(_that.profileName,_that.meshMin,_that.meshMax,_that.probedMatrix,_that.meshMatrix,_that.profiles);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(readValue: _profileName)  String? profileName, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMin, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMax,  List<List<double>> probedMatrix,  List<List<double>> meshMatrix, @JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles)  List<BedMeshProfile> profiles)  $default,) {final _that = this;
switch (_that) {
case _BedMesh():
return $default(_that.profileName,_that.meshMin,_that.meshMax,_that.probedMatrix,_that.meshMatrix,_that.profiles);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(readValue: _profileName)  String? profileName, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMin, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords)  (double, double) meshMax,  List<List<double>> probedMatrix,  List<List<double>> meshMatrix, @JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles)  List<BedMeshProfile> profiles)?  $default,) {final _that = this;
switch (_that) {
case _BedMesh() when $default != null:
return $default(_that.profileName,_that.meshMin,_that.meshMax,_that.probedMatrix,_that.meshMatrix,_that.profiles);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
class _BedMesh extends BedMesh {
  const _BedMesh({@JsonKey(readValue: _profileName) this.profileName, @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) this.meshMin = const (0, 0), @JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) this.meshMax = const (0, 0), final  List<List<double>> probedMatrix = const [], final  List<List<double>> meshMatrix = const [], @JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles) final  List<BedMeshProfile> profiles = const []}): _probedMatrix = probedMatrix,_meshMatrix = meshMatrix,_profiles = profiles,super._();
  factory _BedMesh.fromJson(Map<String, dynamic> json) => _$BedMeshFromJson(json);

@override@JsonKey(readValue: _profileName) final  String? profileName;
@override@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) final  (double, double) meshMin;
@override@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) final  (double, double) meshMax;
 final  List<List<double>> _probedMatrix;
@override@JsonKey() List<List<double>> get probedMatrix {
  if (_probedMatrix is EqualUnmodifiableListView) return _probedMatrix;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_probedMatrix);
}

// Same as probed in profiles
 final  List<List<double>> _meshMatrix;
// Same as probed in profiles
@override@JsonKey() List<List<double>> get meshMatrix {
  if (_meshMatrix is EqualUnmodifiableListView) return _meshMatrix;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meshMatrix);
}

// The Calculated Mesh based on the probed values
 final  List<BedMeshProfile> _profiles;
// The Calculated Mesh based on the probed values
@override@JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles) List<BedMeshProfile> get profiles {
  if (_profiles is EqualUnmodifiableListView) return _profiles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_profiles);
}


/// Create a copy of BedMesh
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BedMeshCopyWith<_BedMesh> get copyWith => __$BedMeshCopyWithImpl<_BedMesh>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BedMeshToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BedMesh&&(identical(other.profileName, profileName) || other.profileName == profileName)&&(identical(other.meshMin, meshMin) || other.meshMin == meshMin)&&(identical(other.meshMax, meshMax) || other.meshMax == meshMax)&&const DeepCollectionEquality().equals(other._probedMatrix, _probedMatrix)&&const DeepCollectionEquality().equals(other._meshMatrix, _meshMatrix)&&const DeepCollectionEquality().equals(other._profiles, _profiles));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,profileName,meshMin,meshMax,const DeepCollectionEquality().hash(_probedMatrix),const DeepCollectionEquality().hash(_meshMatrix),const DeepCollectionEquality().hash(_profiles));

@override
String toString() {
  return 'BedMesh(profileName: $profileName, meshMin: $meshMin, meshMax: $meshMax, probedMatrix: $probedMatrix, meshMatrix: $meshMatrix, profiles: $profiles)';
}


}

/// @nodoc
abstract mixin class _$BedMeshCopyWith<$Res> implements $BedMeshCopyWith<$Res> {
  factory _$BedMeshCopyWith(_BedMesh value, $Res Function(_BedMesh) _then) = __$BedMeshCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(readValue: _profileName) String? profileName,@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) meshMin,@JsonKey(readValue: _readCord, fromJson: _bypass, toJson: _writeMeshCords) (double, double) meshMax, List<List<double>> probedMatrix, List<List<double>> meshMatrix,@JsonKey(fromJson: _parseProfiles, toJson: _deparseProfiles) List<BedMeshProfile> profiles
});




}
/// @nodoc
class __$BedMeshCopyWithImpl<$Res>
    implements _$BedMeshCopyWith<$Res> {
  __$BedMeshCopyWithImpl(this._self, this._then);

  final _BedMesh _self;
  final $Res Function(_BedMesh) _then;

/// Create a copy of BedMesh
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? profileName = freezed,Object? meshMin = null,Object? meshMax = null,Object? probedMatrix = null,Object? meshMatrix = null,Object? profiles = null,}) {
  return _then(_BedMesh(
profileName: freezed == profileName ? _self.profileName : profileName // ignore: cast_nullable_to_non_nullable
as String?,meshMin: null == meshMin ? _self.meshMin : meshMin // ignore: cast_nullable_to_non_nullable
as (double, double),meshMax: null == meshMax ? _self.meshMax : meshMax // ignore: cast_nullable_to_non_nullable
as (double, double),probedMatrix: null == probedMatrix ? _self._probedMatrix : probedMatrix // ignore: cast_nullable_to_non_nullable
as List<List<double>>,meshMatrix: null == meshMatrix ? _self._meshMatrix : meshMatrix // ignore: cast_nullable_to_non_nullable
as List<List<double>>,profiles: null == profiles ? _self._profiles : profiles // ignore: cast_nullable_to_non_nullable
as List<BedMeshProfile>,
  ));
}


}

// dart format on
