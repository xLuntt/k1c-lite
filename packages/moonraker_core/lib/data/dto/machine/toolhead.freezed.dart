// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'toolhead.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Toolhead {

@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson) Set<PrinterAxis> get homedAxes; List<double> get position;@JsonKey(name: 'extruder') String get activeExtruder;@JsonKey(name: 'print_time') double? get printTime;@JsonKey(name: 'estimated_print_time') double? get estimatedPrintTime;@JsonKey(name: 'max_velocity') double get maxVelocity;@JsonKey(name: 'max_accel') double get maxAccel;@JsonKey(name: 'max_accel_to_decel') double get maxAccelToDecel;@JsonKey(name: 'square_corner_velocity') double get squareCornerVelocity;
/// Create a copy of Toolhead
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToolheadCopyWith<Toolhead> get copyWith => _$ToolheadCopyWithImpl<Toolhead>(this as Toolhead, _$identity);

  /// Serializes this Toolhead to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Toolhead&&const DeepCollectionEquality().equals(other.homedAxes, homedAxes)&&const DeepCollectionEquality().equals(other.position, position)&&(identical(other.activeExtruder, activeExtruder) || other.activeExtruder == activeExtruder)&&(identical(other.printTime, printTime) || other.printTime == printTime)&&(identical(other.estimatedPrintTime, estimatedPrintTime) || other.estimatedPrintTime == estimatedPrintTime)&&(identical(other.maxVelocity, maxVelocity) || other.maxVelocity == maxVelocity)&&(identical(other.maxAccel, maxAccel) || other.maxAccel == maxAccel)&&(identical(other.maxAccelToDecel, maxAccelToDecel) || other.maxAccelToDecel == maxAccelToDecel)&&(identical(other.squareCornerVelocity, squareCornerVelocity) || other.squareCornerVelocity == squareCornerVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(homedAxes),const DeepCollectionEquality().hash(position),activeExtruder,printTime,estimatedPrintTime,maxVelocity,maxAccel,maxAccelToDecel,squareCornerVelocity);

@override
String toString() {
  return 'Toolhead(homedAxes: $homedAxes, position: $position, activeExtruder: $activeExtruder, printTime: $printTime, estimatedPrintTime: $estimatedPrintTime, maxVelocity: $maxVelocity, maxAccel: $maxAccel, maxAccelToDecel: $maxAccelToDecel, squareCornerVelocity: $squareCornerVelocity)';
}


}

/// @nodoc
abstract mixin class $ToolheadCopyWith<$Res>  {
  factory $ToolheadCopyWith(Toolhead value, $Res Function(Toolhead) _then) = _$ToolheadCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson) Set<PrinterAxis> homedAxes, List<double> position,@JsonKey(name: 'extruder') String activeExtruder,@JsonKey(name: 'print_time') double? printTime,@JsonKey(name: 'estimated_print_time') double? estimatedPrintTime,@JsonKey(name: 'max_velocity') double maxVelocity,@JsonKey(name: 'max_accel') double maxAccel,@JsonKey(name: 'max_accel_to_decel') double maxAccelToDecel,@JsonKey(name: 'square_corner_velocity') double squareCornerVelocity
});




}
/// @nodoc
class _$ToolheadCopyWithImpl<$Res>
    implements $ToolheadCopyWith<$Res> {
  _$ToolheadCopyWithImpl(this._self, this._then);

  final Toolhead _self;
  final $Res Function(Toolhead) _then;

/// Create a copy of Toolhead
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? homedAxes = null,Object? position = null,Object? activeExtruder = null,Object? printTime = freezed,Object? estimatedPrintTime = freezed,Object? maxVelocity = null,Object? maxAccel = null,Object? maxAccelToDecel = null,Object? squareCornerVelocity = null,}) {
  return _then(_self.copyWith(
homedAxes: null == homedAxes ? _self.homedAxes : homedAxes // ignore: cast_nullable_to_non_nullable
as Set<PrinterAxis>,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as List<double>,activeExtruder: null == activeExtruder ? _self.activeExtruder : activeExtruder // ignore: cast_nullable_to_non_nullable
as String,printTime: freezed == printTime ? _self.printTime : printTime // ignore: cast_nullable_to_non_nullable
as double?,estimatedPrintTime: freezed == estimatedPrintTime ? _self.estimatedPrintTime : estimatedPrintTime // ignore: cast_nullable_to_non_nullable
as double?,maxVelocity: null == maxVelocity ? _self.maxVelocity : maxVelocity // ignore: cast_nullable_to_non_nullable
as double,maxAccel: null == maxAccel ? _self.maxAccel : maxAccel // ignore: cast_nullable_to_non_nullable
as double,maxAccelToDecel: null == maxAccelToDecel ? _self.maxAccelToDecel : maxAccelToDecel // ignore: cast_nullable_to_non_nullable
as double,squareCornerVelocity: null == squareCornerVelocity ? _self.squareCornerVelocity : squareCornerVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Toolhead].
extension ToolheadPatterns on Toolhead {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Toolhead value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Toolhead() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Toolhead value)  $default,){
final _that = this;
switch (_that) {
case _Toolhead():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Toolhead value)?  $default,){
final _that = this;
switch (_that) {
case _Toolhead() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson)  Set<PrinterAxis> homedAxes,  List<double> position, @JsonKey(name: 'extruder')  String activeExtruder, @JsonKey(name: 'print_time')  double? printTime, @JsonKey(name: 'estimated_print_time')  double? estimatedPrintTime, @JsonKey(name: 'max_velocity')  double maxVelocity, @JsonKey(name: 'max_accel')  double maxAccel, @JsonKey(name: 'max_accel_to_decel')  double maxAccelToDecel, @JsonKey(name: 'square_corner_velocity')  double squareCornerVelocity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Toolhead() when $default != null:
return $default(_that.homedAxes,_that.position,_that.activeExtruder,_that.printTime,_that.estimatedPrintTime,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson)  Set<PrinterAxis> homedAxes,  List<double> position, @JsonKey(name: 'extruder')  String activeExtruder, @JsonKey(name: 'print_time')  double? printTime, @JsonKey(name: 'estimated_print_time')  double? estimatedPrintTime, @JsonKey(name: 'max_velocity')  double maxVelocity, @JsonKey(name: 'max_accel')  double maxAccel, @JsonKey(name: 'max_accel_to_decel')  double maxAccelToDecel, @JsonKey(name: 'square_corner_velocity')  double squareCornerVelocity)  $default,) {final _that = this;
switch (_that) {
case _Toolhead():
return $default(_that.homedAxes,_that.position,_that.activeExtruder,_that.printTime,_that.estimatedPrintTime,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson)  Set<PrinterAxis> homedAxes,  List<double> position, @JsonKey(name: 'extruder')  String activeExtruder, @JsonKey(name: 'print_time')  double? printTime, @JsonKey(name: 'estimated_print_time')  double? estimatedPrintTime, @JsonKey(name: 'max_velocity')  double maxVelocity, @JsonKey(name: 'max_accel')  double maxAccel, @JsonKey(name: 'max_accel_to_decel')  double maxAccelToDecel, @JsonKey(name: 'square_corner_velocity')  double squareCornerVelocity)?  $default,) {final _that = this;
switch (_that) {
case _Toolhead() when $default != null:
return $default(_that.homedAxes,_that.position,_that.activeExtruder,_that.printTime,_that.estimatedPrintTime,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _Toolhead extends Toolhead {
  const _Toolhead({@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson) final  Set<PrinterAxis> homedAxes = const <PrinterAxis>{}, final  List<double> position = const [0.0, 0.0, 0.0, 0.0], @JsonKey(name: 'extruder') this.activeExtruder = 'extruder', @JsonKey(name: 'print_time') this.printTime, @JsonKey(name: 'estimated_print_time') this.estimatedPrintTime, @JsonKey(name: 'max_velocity') this.maxVelocity = 500, @JsonKey(name: 'max_accel') this.maxAccel = 3000, @JsonKey(name: 'max_accel_to_decel') this.maxAccelToDecel = 3000, @JsonKey(name: 'square_corner_velocity') this.squareCornerVelocity = 1500}): _homedAxes = homedAxes,_position = position,super._();
  factory _Toolhead.fromJson(Map<String, dynamic> json) => _$ToolheadFromJson(json);

 final  Set<PrinterAxis> _homedAxes;
@override@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson) Set<PrinterAxis> get homedAxes {
  if (_homedAxes is EqualUnmodifiableSetView) return _homedAxes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_homedAxes);
}

 final  List<double> _position;
@override@JsonKey() List<double> get position {
  if (_position is EqualUnmodifiableListView) return _position;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_position);
}

@override@JsonKey(name: 'extruder') final  String activeExtruder;
@override@JsonKey(name: 'print_time') final  double? printTime;
@override@JsonKey(name: 'estimated_print_time') final  double? estimatedPrintTime;
@override@JsonKey(name: 'max_velocity') final  double maxVelocity;
@override@JsonKey(name: 'max_accel') final  double maxAccel;
@override@JsonKey(name: 'max_accel_to_decel') final  double maxAccelToDecel;
@override@JsonKey(name: 'square_corner_velocity') final  double squareCornerVelocity;

/// Create a copy of Toolhead
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToolheadCopyWith<_Toolhead> get copyWith => __$ToolheadCopyWithImpl<_Toolhead>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ToolheadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Toolhead&&const DeepCollectionEquality().equals(other._homedAxes, _homedAxes)&&const DeepCollectionEquality().equals(other._position, _position)&&(identical(other.activeExtruder, activeExtruder) || other.activeExtruder == activeExtruder)&&(identical(other.printTime, printTime) || other.printTime == printTime)&&(identical(other.estimatedPrintTime, estimatedPrintTime) || other.estimatedPrintTime == estimatedPrintTime)&&(identical(other.maxVelocity, maxVelocity) || other.maxVelocity == maxVelocity)&&(identical(other.maxAccel, maxAccel) || other.maxAccel == maxAccel)&&(identical(other.maxAccelToDecel, maxAccelToDecel) || other.maxAccelToDecel == maxAccelToDecel)&&(identical(other.squareCornerVelocity, squareCornerVelocity) || other.squareCornerVelocity == squareCornerVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_homedAxes),const DeepCollectionEquality().hash(_position),activeExtruder,printTime,estimatedPrintTime,maxVelocity,maxAccel,maxAccelToDecel,squareCornerVelocity);

@override
String toString() {
  return 'Toolhead(homedAxes: $homedAxes, position: $position, activeExtruder: $activeExtruder, printTime: $printTime, estimatedPrintTime: $estimatedPrintTime, maxVelocity: $maxVelocity, maxAccel: $maxAccel, maxAccelToDecel: $maxAccelToDecel, squareCornerVelocity: $squareCornerVelocity)';
}


}

/// @nodoc
abstract mixin class _$ToolheadCopyWith<$Res> implements $ToolheadCopyWith<$Res> {
  factory _$ToolheadCopyWith(_Toolhead value, $Res Function(_Toolhead) _then) = __$ToolheadCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'homed_axes', fromJson: _homedAxisFromJson, toJson: _homedAxisToJson) Set<PrinterAxis> homedAxes, List<double> position,@JsonKey(name: 'extruder') String activeExtruder,@JsonKey(name: 'print_time') double? printTime,@JsonKey(name: 'estimated_print_time') double? estimatedPrintTime,@JsonKey(name: 'max_velocity') double maxVelocity,@JsonKey(name: 'max_accel') double maxAccel,@JsonKey(name: 'max_accel_to_decel') double maxAccelToDecel,@JsonKey(name: 'square_corner_velocity') double squareCornerVelocity
});




}
/// @nodoc
class __$ToolheadCopyWithImpl<$Res>
    implements _$ToolheadCopyWith<$Res> {
  __$ToolheadCopyWithImpl(this._self, this._then);

  final _Toolhead _self;
  final $Res Function(_Toolhead) _then;

/// Create a copy of Toolhead
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? homedAxes = null,Object? position = null,Object? activeExtruder = null,Object? printTime = freezed,Object? estimatedPrintTime = freezed,Object? maxVelocity = null,Object? maxAccel = null,Object? maxAccelToDecel = null,Object? squareCornerVelocity = null,}) {
  return _then(_Toolhead(
homedAxes: null == homedAxes ? _self._homedAxes : homedAxes // ignore: cast_nullable_to_non_nullable
as Set<PrinterAxis>,position: null == position ? _self._position : position // ignore: cast_nullable_to_non_nullable
as List<double>,activeExtruder: null == activeExtruder ? _self.activeExtruder : activeExtruder // ignore: cast_nullable_to_non_nullable
as String,printTime: freezed == printTime ? _self.printTime : printTime // ignore: cast_nullable_to_non_nullable
as double?,estimatedPrintTime: freezed == estimatedPrintTime ? _self.estimatedPrintTime : estimatedPrintTime // ignore: cast_nullable_to_non_nullable
as double?,maxVelocity: null == maxVelocity ? _self.maxVelocity : maxVelocity // ignore: cast_nullable_to_non_nullable
as double,maxAccel: null == maxAccel ? _self.maxAccel : maxAccel // ignore: cast_nullable_to_non_nullable
as double,maxAccelToDecel: null == maxAccelToDecel ? _self.maxAccelToDecel : maxAccelToDecel // ignore: cast_nullable_to_non_nullable
as double,squareCornerVelocity: null == squareCornerVelocity ? _self.squareCornerVelocity : squareCornerVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
