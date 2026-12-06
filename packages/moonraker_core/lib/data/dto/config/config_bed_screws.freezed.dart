// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_bed_screws.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigBedScrews {

 double get horizontalMoveZ; double get probeHeight; double get probeSpeed; double get speed;@JsonKey(readValue: readScrewList) List<ConfigScrew> get screws;
/// Create a copy of ConfigBedScrews
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigBedScrewsCopyWith<ConfigBedScrews> get copyWith => _$ConfigBedScrewsCopyWithImpl<ConfigBedScrews>(this as ConfigBedScrews, _$identity);

  /// Serializes this ConfigBedScrews to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigBedScrews&&(identical(other.horizontalMoveZ, horizontalMoveZ) || other.horizontalMoveZ == horizontalMoveZ)&&(identical(other.probeHeight, probeHeight) || other.probeHeight == probeHeight)&&(identical(other.probeSpeed, probeSpeed) || other.probeSpeed == probeSpeed)&&(identical(other.speed, speed) || other.speed == speed)&&const DeepCollectionEquality().equals(other.screws, screws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,horizontalMoveZ,probeHeight,probeSpeed,speed,const DeepCollectionEquality().hash(screws));

@override
String toString() {
  return 'ConfigBedScrews(horizontalMoveZ: $horizontalMoveZ, probeHeight: $probeHeight, probeSpeed: $probeSpeed, speed: $speed, screws: $screws)';
}


}

/// @nodoc
abstract mixin class $ConfigBedScrewsCopyWith<$Res>  {
  factory $ConfigBedScrewsCopyWith(ConfigBedScrews value, $Res Function(ConfigBedScrews) _then) = _$ConfigBedScrewsCopyWithImpl;
@useResult
$Res call({
 double horizontalMoveZ, double probeHeight, double probeSpeed, double speed,@JsonKey(readValue: readScrewList) List<ConfigScrew> screws
});




}
/// @nodoc
class _$ConfigBedScrewsCopyWithImpl<$Res>
    implements $ConfigBedScrewsCopyWith<$Res> {
  _$ConfigBedScrewsCopyWithImpl(this._self, this._then);

  final ConfigBedScrews _self;
  final $Res Function(ConfigBedScrews) _then;

/// Create a copy of ConfigBedScrews
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? horizontalMoveZ = null,Object? probeHeight = null,Object? probeSpeed = null,Object? speed = null,Object? screws = null,}) {
  return _then(_self.copyWith(
horizontalMoveZ: null == horizontalMoveZ ? _self.horizontalMoveZ : horizontalMoveZ // ignore: cast_nullable_to_non_nullable
as double,probeHeight: null == probeHeight ? _self.probeHeight : probeHeight // ignore: cast_nullable_to_non_nullable
as double,probeSpeed: null == probeSpeed ? _self.probeSpeed : probeSpeed // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,screws: null == screws ? _self.screws : screws // ignore: cast_nullable_to_non_nullable
as List<ConfigScrew>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigBedScrews].
extension ConfigBedScrewsPatterns on ConfigBedScrews {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigBedScrews value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigBedScrews() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigBedScrews value)  $default,){
final _that = this;
switch (_that) {
case _ConfigBedScrews():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigBedScrews value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigBedScrews() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double horizontalMoveZ,  double probeHeight,  double probeSpeed,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigBedScrews() when $default != null:
return $default(_that.horizontalMoveZ,_that.probeHeight,_that.probeSpeed,_that.speed,_that.screws);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double horizontalMoveZ,  double probeHeight,  double probeSpeed,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)  $default,) {final _that = this;
switch (_that) {
case _ConfigBedScrews():
return $default(_that.horizontalMoveZ,_that.probeHeight,_that.probeSpeed,_that.speed,_that.screws);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double horizontalMoveZ,  double probeHeight,  double probeSpeed,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)?  $default,) {final _that = this;
switch (_that) {
case _ConfigBedScrews() when $default != null:
return $default(_that.horizontalMoveZ,_that.probeHeight,_that.probeSpeed,_that.speed,_that.screws);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigBedScrews implements ConfigBedScrews {
  const _ConfigBedScrews({this.horizontalMoveZ = 5, this.probeHeight = 0, this.probeSpeed = 50, this.speed = 5, @JsonKey(readValue: readScrewList) required final  List<ConfigScrew> screws}): _screws = screws;
  factory _ConfigBedScrews.fromJson(Map<String, dynamic> json) => _$ConfigBedScrewsFromJson(json);

@override@JsonKey() final  double horizontalMoveZ;
@override@JsonKey() final  double probeHeight;
@override@JsonKey() final  double probeSpeed;
@override@JsonKey() final  double speed;
 final  List<ConfigScrew> _screws;
@override@JsonKey(readValue: readScrewList) List<ConfigScrew> get screws {
  if (_screws is EqualUnmodifiableListView) return _screws;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screws);
}


/// Create a copy of ConfigBedScrews
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigBedScrewsCopyWith<_ConfigBedScrews> get copyWith => __$ConfigBedScrewsCopyWithImpl<_ConfigBedScrews>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigBedScrewsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigBedScrews&&(identical(other.horizontalMoveZ, horizontalMoveZ) || other.horizontalMoveZ == horizontalMoveZ)&&(identical(other.probeHeight, probeHeight) || other.probeHeight == probeHeight)&&(identical(other.probeSpeed, probeSpeed) || other.probeSpeed == probeSpeed)&&(identical(other.speed, speed) || other.speed == speed)&&const DeepCollectionEquality().equals(other._screws, _screws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,horizontalMoveZ,probeHeight,probeSpeed,speed,const DeepCollectionEquality().hash(_screws));

@override
String toString() {
  return 'ConfigBedScrews(horizontalMoveZ: $horizontalMoveZ, probeHeight: $probeHeight, probeSpeed: $probeSpeed, speed: $speed, screws: $screws)';
}


}

/// @nodoc
abstract mixin class _$ConfigBedScrewsCopyWith<$Res> implements $ConfigBedScrewsCopyWith<$Res> {
  factory _$ConfigBedScrewsCopyWith(_ConfigBedScrews value, $Res Function(_ConfigBedScrews) _then) = __$ConfigBedScrewsCopyWithImpl;
@override @useResult
$Res call({
 double horizontalMoveZ, double probeHeight, double probeSpeed, double speed,@JsonKey(readValue: readScrewList) List<ConfigScrew> screws
});




}
/// @nodoc
class __$ConfigBedScrewsCopyWithImpl<$Res>
    implements _$ConfigBedScrewsCopyWith<$Res> {
  __$ConfigBedScrewsCopyWithImpl(this._self, this._then);

  final _ConfigBedScrews _self;
  final $Res Function(_ConfigBedScrews) _then;

/// Create a copy of ConfigBedScrews
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? horizontalMoveZ = null,Object? probeHeight = null,Object? probeSpeed = null,Object? speed = null,Object? screws = null,}) {
  return _then(_ConfigBedScrews(
horizontalMoveZ: null == horizontalMoveZ ? _self.horizontalMoveZ : horizontalMoveZ // ignore: cast_nullable_to_non_nullable
as double,probeHeight: null == probeHeight ? _self.probeHeight : probeHeight // ignore: cast_nullable_to_non_nullable
as double,probeSpeed: null == probeSpeed ? _self.probeSpeed : probeSpeed // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,screws: null == screws ? _self._screws : screws // ignore: cast_nullable_to_non_nullable
as List<ConfigScrew>,
  ));
}


}

// dart format on
