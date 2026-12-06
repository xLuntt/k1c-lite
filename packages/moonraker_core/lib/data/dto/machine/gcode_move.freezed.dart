// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_move.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GCodeMove {

@Double2PrecisionConverter()@JsonKey(name: 'speed_factor') double get speedFactor; double get speed;@Double2PrecisionConverter()@JsonKey(name: 'extrude_factor') double get extrudeFactor;@JsonKey(name: 'absolute_coordinates') bool get absoluteCoordinates;@JsonKey(name: 'absolute_extrude') bool get absoluteExtrude;@JsonKey(name: 'homing_origin') List<double> get homingOrigin; List<double> get position;@JsonKey(name: 'gcode_position') List<double> get gcodePosition;
/// Create a copy of GCodeMove
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GCodeMoveCopyWith<GCodeMove> get copyWith => _$GCodeMoveCopyWithImpl<GCodeMove>(this as GCodeMove, _$identity);

  /// Serializes this GCodeMove to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GCodeMove&&(identical(other.speedFactor, speedFactor) || other.speedFactor == speedFactor)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.extrudeFactor, extrudeFactor) || other.extrudeFactor == extrudeFactor)&&(identical(other.absoluteCoordinates, absoluteCoordinates) || other.absoluteCoordinates == absoluteCoordinates)&&(identical(other.absoluteExtrude, absoluteExtrude) || other.absoluteExtrude == absoluteExtrude)&&const DeepCollectionEquality().equals(other.homingOrigin, homingOrigin)&&const DeepCollectionEquality().equals(other.position, position)&&const DeepCollectionEquality().equals(other.gcodePosition, gcodePosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speedFactor,speed,extrudeFactor,absoluteCoordinates,absoluteExtrude,const DeepCollectionEquality().hash(homingOrigin),const DeepCollectionEquality().hash(position),const DeepCollectionEquality().hash(gcodePosition));

@override
String toString() {
  return 'GCodeMove(speedFactor: $speedFactor, speed: $speed, extrudeFactor: $extrudeFactor, absoluteCoordinates: $absoluteCoordinates, absoluteExtrude: $absoluteExtrude, homingOrigin: $homingOrigin, position: $position, gcodePosition: $gcodePosition)';
}


}

/// @nodoc
abstract mixin class $GCodeMoveCopyWith<$Res>  {
  factory $GCodeMoveCopyWith(GCodeMove value, $Res Function(GCodeMove) _then) = _$GCodeMoveCopyWithImpl;
@useResult
$Res call({
@Double2PrecisionConverter()@JsonKey(name: 'speed_factor') double speedFactor, double speed,@Double2PrecisionConverter()@JsonKey(name: 'extrude_factor') double extrudeFactor,@JsonKey(name: 'absolute_coordinates') bool absoluteCoordinates,@JsonKey(name: 'absolute_extrude') bool absoluteExtrude,@JsonKey(name: 'homing_origin') List<double> homingOrigin, List<double> position,@JsonKey(name: 'gcode_position') List<double> gcodePosition
});




}
/// @nodoc
class _$GCodeMoveCopyWithImpl<$Res>
    implements $GCodeMoveCopyWith<$Res> {
  _$GCodeMoveCopyWithImpl(this._self, this._then);

  final GCodeMove _self;
  final $Res Function(GCodeMove) _then;

/// Create a copy of GCodeMove
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? speedFactor = null,Object? speed = null,Object? extrudeFactor = null,Object? absoluteCoordinates = null,Object? absoluteExtrude = null,Object? homingOrigin = null,Object? position = null,Object? gcodePosition = null,}) {
  return _then(_self.copyWith(
speedFactor: null == speedFactor ? _self.speedFactor : speedFactor // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,extrudeFactor: null == extrudeFactor ? _self.extrudeFactor : extrudeFactor // ignore: cast_nullable_to_non_nullable
as double,absoluteCoordinates: null == absoluteCoordinates ? _self.absoluteCoordinates : absoluteCoordinates // ignore: cast_nullable_to_non_nullable
as bool,absoluteExtrude: null == absoluteExtrude ? _self.absoluteExtrude : absoluteExtrude // ignore: cast_nullable_to_non_nullable
as bool,homingOrigin: null == homingOrigin ? _self.homingOrigin : homingOrigin // ignore: cast_nullable_to_non_nullable
as List<double>,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as List<double>,gcodePosition: null == gcodePosition ? _self.gcodePosition : gcodePosition // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [GCodeMove].
extension GCodeMovePatterns on GCodeMove {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GCodeMove value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GCodeMove() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GCodeMove value)  $default,){
final _that = this;
switch (_that) {
case _GCodeMove():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GCodeMove value)?  $default,){
final _that = this;
switch (_that) {
case _GCodeMove() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@Double2PrecisionConverter()@JsonKey(name: 'speed_factor')  double speedFactor,  double speed, @Double2PrecisionConverter()@JsonKey(name: 'extrude_factor')  double extrudeFactor, @JsonKey(name: 'absolute_coordinates')  bool absoluteCoordinates, @JsonKey(name: 'absolute_extrude')  bool absoluteExtrude, @JsonKey(name: 'homing_origin')  List<double> homingOrigin,  List<double> position, @JsonKey(name: 'gcode_position')  List<double> gcodePosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GCodeMove() when $default != null:
return $default(_that.speedFactor,_that.speed,_that.extrudeFactor,_that.absoluteCoordinates,_that.absoluteExtrude,_that.homingOrigin,_that.position,_that.gcodePosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@Double2PrecisionConverter()@JsonKey(name: 'speed_factor')  double speedFactor,  double speed, @Double2PrecisionConverter()@JsonKey(name: 'extrude_factor')  double extrudeFactor, @JsonKey(name: 'absolute_coordinates')  bool absoluteCoordinates, @JsonKey(name: 'absolute_extrude')  bool absoluteExtrude, @JsonKey(name: 'homing_origin')  List<double> homingOrigin,  List<double> position, @JsonKey(name: 'gcode_position')  List<double> gcodePosition)  $default,) {final _that = this;
switch (_that) {
case _GCodeMove():
return $default(_that.speedFactor,_that.speed,_that.extrudeFactor,_that.absoluteCoordinates,_that.absoluteExtrude,_that.homingOrigin,_that.position,_that.gcodePosition);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@Double2PrecisionConverter()@JsonKey(name: 'speed_factor')  double speedFactor,  double speed, @Double2PrecisionConverter()@JsonKey(name: 'extrude_factor')  double extrudeFactor, @JsonKey(name: 'absolute_coordinates')  bool absoluteCoordinates, @JsonKey(name: 'absolute_extrude')  bool absoluteExtrude, @JsonKey(name: 'homing_origin')  List<double> homingOrigin,  List<double> position, @JsonKey(name: 'gcode_position')  List<double> gcodePosition)?  $default,) {final _that = this;
switch (_that) {
case _GCodeMove() when $default != null:
return $default(_that.speedFactor,_that.speed,_that.extrudeFactor,_that.absoluteCoordinates,_that.absoluteExtrude,_that.homingOrigin,_that.position,_that.gcodePosition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _GCodeMove extends GCodeMove {
  const _GCodeMove({@Double2PrecisionConverter()@JsonKey(name: 'speed_factor') this.speedFactor = 0, this.speed = 0, @Double2PrecisionConverter()@JsonKey(name: 'extrude_factor') this.extrudeFactor = 0, @JsonKey(name: 'absolute_coordinates') this.absoluteCoordinates = false, @JsonKey(name: 'absolute_extrude') this.absoluteExtrude = false, @JsonKey(name: 'homing_origin') final  List<double> homingOrigin = const [0.0, 0.0, 0.0, 0.0], final  List<double> position = const [0.0, 0.0, 0.0, 0.0], @JsonKey(name: 'gcode_position') final  List<double> gcodePosition = const [0.0, 0.0, 0.0, 0.0]}): _homingOrigin = homingOrigin,_position = position,_gcodePosition = gcodePosition,super._();
  factory _GCodeMove.fromJson(Map<String, dynamic> json) => _$GCodeMoveFromJson(json);

@override@Double2PrecisionConverter()@JsonKey(name: 'speed_factor') final  double speedFactor;
@override@JsonKey() final  double speed;
@override@Double2PrecisionConverter()@JsonKey(name: 'extrude_factor') final  double extrudeFactor;
@override@JsonKey(name: 'absolute_coordinates') final  bool absoluteCoordinates;
@override@JsonKey(name: 'absolute_extrude') final  bool absoluteExtrude;
 final  List<double> _homingOrigin;
@override@JsonKey(name: 'homing_origin') List<double> get homingOrigin {
  if (_homingOrigin is EqualUnmodifiableListView) return _homingOrigin;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_homingOrigin);
}

 final  List<double> _position;
@override@JsonKey() List<double> get position {
  if (_position is EqualUnmodifiableListView) return _position;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_position);
}

 final  List<double> _gcodePosition;
@override@JsonKey(name: 'gcode_position') List<double> get gcodePosition {
  if (_gcodePosition is EqualUnmodifiableListView) return _gcodePosition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gcodePosition);
}


/// Create a copy of GCodeMove
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GCodeMoveCopyWith<_GCodeMove> get copyWith => __$GCodeMoveCopyWithImpl<_GCodeMove>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GCodeMoveToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GCodeMove&&(identical(other.speedFactor, speedFactor) || other.speedFactor == speedFactor)&&(identical(other.speed, speed) || other.speed == speed)&&(identical(other.extrudeFactor, extrudeFactor) || other.extrudeFactor == extrudeFactor)&&(identical(other.absoluteCoordinates, absoluteCoordinates) || other.absoluteCoordinates == absoluteCoordinates)&&(identical(other.absoluteExtrude, absoluteExtrude) || other.absoluteExtrude == absoluteExtrude)&&const DeepCollectionEquality().equals(other._homingOrigin, _homingOrigin)&&const DeepCollectionEquality().equals(other._position, _position)&&const DeepCollectionEquality().equals(other._gcodePosition, _gcodePosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,speedFactor,speed,extrudeFactor,absoluteCoordinates,absoluteExtrude,const DeepCollectionEquality().hash(_homingOrigin),const DeepCollectionEquality().hash(_position),const DeepCollectionEquality().hash(_gcodePosition));

@override
String toString() {
  return 'GCodeMove(speedFactor: $speedFactor, speed: $speed, extrudeFactor: $extrudeFactor, absoluteCoordinates: $absoluteCoordinates, absoluteExtrude: $absoluteExtrude, homingOrigin: $homingOrigin, position: $position, gcodePosition: $gcodePosition)';
}


}

/// @nodoc
abstract mixin class _$GCodeMoveCopyWith<$Res> implements $GCodeMoveCopyWith<$Res> {
  factory _$GCodeMoveCopyWith(_GCodeMove value, $Res Function(_GCodeMove) _then) = __$GCodeMoveCopyWithImpl;
@override @useResult
$Res call({
@Double2PrecisionConverter()@JsonKey(name: 'speed_factor') double speedFactor, double speed,@Double2PrecisionConverter()@JsonKey(name: 'extrude_factor') double extrudeFactor,@JsonKey(name: 'absolute_coordinates') bool absoluteCoordinates,@JsonKey(name: 'absolute_extrude') bool absoluteExtrude,@JsonKey(name: 'homing_origin') List<double> homingOrigin, List<double> position,@JsonKey(name: 'gcode_position') List<double> gcodePosition
});




}
/// @nodoc
class __$GCodeMoveCopyWithImpl<$Res>
    implements _$GCodeMoveCopyWith<$Res> {
  __$GCodeMoveCopyWithImpl(this._self, this._then);

  final _GCodeMove _self;
  final $Res Function(_GCodeMove) _then;

/// Create a copy of GCodeMove
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? speedFactor = null,Object? speed = null,Object? extrudeFactor = null,Object? absoluteCoordinates = null,Object? absoluteExtrude = null,Object? homingOrigin = null,Object? position = null,Object? gcodePosition = null,}) {
  return _then(_GCodeMove(
speedFactor: null == speedFactor ? _self.speedFactor : speedFactor // ignore: cast_nullable_to_non_nullable
as double,speed: null == speed ? _self.speed : speed // ignore: cast_nullable_to_non_nullable
as double,extrudeFactor: null == extrudeFactor ? _self.extrudeFactor : extrudeFactor // ignore: cast_nullable_to_non_nullable
as double,absoluteCoordinates: null == absoluteCoordinates ? _self.absoluteCoordinates : absoluteCoordinates // ignore: cast_nullable_to_non_nullable
as bool,absoluteExtrude: null == absoluteExtrude ? _self.absoluteExtrude : absoluteExtrude // ignore: cast_nullable_to_non_nullable
as bool,homingOrigin: null == homingOrigin ? _self._homingOrigin : homingOrigin // ignore: cast_nullable_to_non_nullable
as List<double>,position: null == position ? _self._position : position // ignore: cast_nullable_to_non_nullable
as List<double>,gcodePosition: null == gcodePosition ? _self._gcodePosition : gcodePosition // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

// dart format on
