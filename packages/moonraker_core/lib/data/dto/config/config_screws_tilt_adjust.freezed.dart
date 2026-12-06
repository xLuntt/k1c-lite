// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_screws_tilt_adjust.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigScrewsTiltAdjust {

 String get screwThread; double get horizontalMoveZ; double get speed;@JsonKey(readValue: readScrewList) List<ConfigScrew> get screws;
/// Create a copy of ConfigScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigScrewsTiltAdjustCopyWith<ConfigScrewsTiltAdjust> get copyWith => _$ConfigScrewsTiltAdjustCopyWithImpl<ConfigScrewsTiltAdjust>(this as ConfigScrewsTiltAdjust, _$identity);

  /// Serializes this ConfigScrewsTiltAdjust to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigScrewsTiltAdjust&&(identical(other.screwThread, screwThread) || other.screwThread == screwThread)&&(identical(other.horizontalMoveZ, horizontalMoveZ) || other.horizontalMoveZ == horizontalMoveZ)&&(identical(other.speed, speed) || other.speed == speed)&&const DeepCollectionEquality().equals(other.screws, screws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,screwThread,horizontalMoveZ,speed,const DeepCollectionEquality().hash(screws));

@override
String toString() {
  return 'ConfigScrewsTiltAdjust(screwThread: $screwThread, horizontalMoveZ: $horizontalMoveZ, speed: $speed, screws: $screws)';
}


}

/// @nodoc
abstract mixin class $ConfigScrewsTiltAdjustCopyWith<$Res>  {
  factory $ConfigScrewsTiltAdjustCopyWith(ConfigScrewsTiltAdjust value, $Res Function(ConfigScrewsTiltAdjust) _then) = _$ConfigScrewsTiltAdjustCopyWithImpl;
@useResult
$Res call({
 String screwThread, double horizontalMoveZ, double speed,@JsonKey(readValue: readScrewList) List<ConfigScrew> screws
});




}
/// @nodoc
class _$ConfigScrewsTiltAdjustCopyWithImpl<$Res>
    implements $ConfigScrewsTiltAdjustCopyWith<$Res> {
  _$ConfigScrewsTiltAdjustCopyWithImpl(this._self, this._then);

  final ConfigScrewsTiltAdjust _self;
  final $Res Function(ConfigScrewsTiltAdjust) _then;

/// Create a copy of ConfigScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? screwThread = null,Object? horizontalMoveZ = null,Object? speed = null,Object? screws = null,}) {
  return _then(_self.copyWith(
screwThread: null == screwThread ? _self.screwThread : screwThread // ignore: cast_nullable_to_non_nullable
as String,horizontalMoveZ: null == horizontalMoveZ ? _self.horizontalMoveZ : horizontalMoveZ // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,screws: null == screws ? _self.screws : screws // ignore: cast_nullable_to_non_nullable
as List<ConfigScrew>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigScrewsTiltAdjust].
extension ConfigScrewsTiltAdjustPatterns on ConfigScrewsTiltAdjust {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigScrewsTiltAdjust value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigScrewsTiltAdjust value)  $default,){
final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigScrewsTiltAdjust value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String screwThread,  double horizontalMoveZ,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust() when $default != null:
return $default(_that.screwThread,_that.horizontalMoveZ,_that.speed,_that.screws);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String screwThread,  double horizontalMoveZ,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)  $default,) {final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust():
return $default(_that.screwThread,_that.horizontalMoveZ,_that.speed,_that.screws);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String screwThread,  double horizontalMoveZ,  double speed, @JsonKey(readValue: readScrewList)  List<ConfigScrew> screws)?  $default,) {final _that = this;
switch (_that) {
case _ConfigScrewsTiltAdjust() when $default != null:
return $default(_that.screwThread,_that.horizontalMoveZ,_that.speed,_that.screws);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigScrewsTiltAdjust implements ConfigScrewsTiltAdjust {
  const _ConfigScrewsTiltAdjust({this.screwThread = 'CW-M3', this.horizontalMoveZ = 5, this.speed = 50, @JsonKey(readValue: readScrewList) required final  List<ConfigScrew> screws}): _screws = screws;
  factory _ConfigScrewsTiltAdjust.fromJson(Map<String, dynamic> json) => _$ConfigScrewsTiltAdjustFromJson(json);

@override@JsonKey() final  String screwThread;
@override@JsonKey() final  double horizontalMoveZ;
@override@JsonKey() final  double speed;
 final  List<ConfigScrew> _screws;
@override@JsonKey(readValue: readScrewList) List<ConfigScrew> get screws {
  if (_screws is EqualUnmodifiableListView) return _screws;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_screws);
}


/// Create a copy of ConfigScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigScrewsTiltAdjustCopyWith<_ConfigScrewsTiltAdjust> get copyWith => __$ConfigScrewsTiltAdjustCopyWithImpl<_ConfigScrewsTiltAdjust>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigScrewsTiltAdjustToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigScrewsTiltAdjust&&(identical(other.screwThread, screwThread) || other.screwThread == screwThread)&&(identical(other.horizontalMoveZ, horizontalMoveZ) || other.horizontalMoveZ == horizontalMoveZ)&&(identical(other.speed, speed) || other.speed == speed)&&const DeepCollectionEquality().equals(other._screws, _screws));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,screwThread,horizontalMoveZ,speed,const DeepCollectionEquality().hash(_screws));

@override
String toString() {
  return 'ConfigScrewsTiltAdjust(screwThread: $screwThread, horizontalMoveZ: $horizontalMoveZ, speed: $speed, screws: $screws)';
}


}

/// @nodoc
abstract mixin class _$ConfigScrewsTiltAdjustCopyWith<$Res> implements $ConfigScrewsTiltAdjustCopyWith<$Res> {
  factory _$ConfigScrewsTiltAdjustCopyWith(_ConfigScrewsTiltAdjust value, $Res Function(_ConfigScrewsTiltAdjust) _then) = __$ConfigScrewsTiltAdjustCopyWithImpl;
@override @useResult
$Res call({
 String screwThread, double horizontalMoveZ, double speed,@JsonKey(readValue: readScrewList) List<ConfigScrew> screws
});




}
/// @nodoc
class __$ConfigScrewsTiltAdjustCopyWithImpl<$Res>
    implements _$ConfigScrewsTiltAdjustCopyWith<$Res> {
  __$ConfigScrewsTiltAdjustCopyWithImpl(this._self, this._then);

  final _ConfigScrewsTiltAdjust _self;
  final $Res Function(_ConfigScrewsTiltAdjust) _then;

/// Create a copy of ConfigScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? screwThread = null,Object? horizontalMoveZ = null,Object? speed = null,Object? screws = null,}) {
  return _then(_ConfigScrewsTiltAdjust(
screwThread: null == screwThread ? _self.screwThread : screwThread // ignore: cast_nullable_to_non_nullable
as String,horizontalMoveZ: null == horizontalMoveZ ? _self.horizontalMoveZ : horizontalMoveZ // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,screws: null == screws ? _self._screws : screws // ignore: cast_nullable_to_non_nullable
as List<ConfigScrew>,
  ));
}


}

// dart format on
