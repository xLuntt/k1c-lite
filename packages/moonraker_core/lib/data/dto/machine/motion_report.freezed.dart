// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'motion_report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MotionReport {

@JsonKey(name: 'live_position') List<double> get livePosition;@JsonKey(name: 'live_velocity') double get liveVelocity;@JsonKey(name: 'live_extruder_velocity') double get liveExtruderVelocity;
/// Create a copy of MotionReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MotionReportCopyWith<MotionReport> get copyWith => _$MotionReportCopyWithImpl<MotionReport>(this as MotionReport, _$identity);

  /// Serializes this MotionReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MotionReport&&const DeepCollectionEquality().equals(other.livePosition, livePosition)&&(identical(other.liveVelocity, liveVelocity) || other.liveVelocity == liveVelocity)&&(identical(other.liveExtruderVelocity, liveExtruderVelocity) || other.liveExtruderVelocity == liveExtruderVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(livePosition),liveVelocity,liveExtruderVelocity);

@override
String toString() {
  return 'MotionReport(livePosition: $livePosition, liveVelocity: $liveVelocity, liveExtruderVelocity: $liveExtruderVelocity)';
}


}

/// @nodoc
abstract mixin class $MotionReportCopyWith<$Res>  {
  factory $MotionReportCopyWith(MotionReport value, $Res Function(MotionReport) _then) = _$MotionReportCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'live_position') List<double> livePosition,@JsonKey(name: 'live_velocity') double liveVelocity,@JsonKey(name: 'live_extruder_velocity') double liveExtruderVelocity
});




}
/// @nodoc
class _$MotionReportCopyWithImpl<$Res>
    implements $MotionReportCopyWith<$Res> {
  _$MotionReportCopyWithImpl(this._self, this._then);

  final MotionReport _self;
  final $Res Function(MotionReport) _then;

/// Create a copy of MotionReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? livePosition = null,Object? liveVelocity = null,Object? liveExtruderVelocity = null,}) {
  return _then(_self.copyWith(
livePosition: null == livePosition ? _self.livePosition : livePosition // ignore: cast_nullable_to_non_nullable
as List<double>,liveVelocity: null == liveVelocity ? _self.liveVelocity : liveVelocity // ignore: cast_nullable_to_non_nullable
as double,liveExtruderVelocity: null == liveExtruderVelocity ? _self.liveExtruderVelocity : liveExtruderVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MotionReport].
extension MotionReportPatterns on MotionReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MotionReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MotionReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MotionReport value)  $default,){
final _that = this;
switch (_that) {
case _MotionReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MotionReport value)?  $default,){
final _that = this;
switch (_that) {
case _MotionReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'live_position')  List<double> livePosition, @JsonKey(name: 'live_velocity')  double liveVelocity, @JsonKey(name: 'live_extruder_velocity')  double liveExtruderVelocity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MotionReport() when $default != null:
return $default(_that.livePosition,_that.liveVelocity,_that.liveExtruderVelocity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'live_position')  List<double> livePosition, @JsonKey(name: 'live_velocity')  double liveVelocity, @JsonKey(name: 'live_extruder_velocity')  double liveExtruderVelocity)  $default,) {final _that = this;
switch (_that) {
case _MotionReport():
return $default(_that.livePosition,_that.liveVelocity,_that.liveExtruderVelocity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'live_position')  List<double> livePosition, @JsonKey(name: 'live_velocity')  double liveVelocity, @JsonKey(name: 'live_extruder_velocity')  double liveExtruderVelocity)?  $default,) {final _that = this;
switch (_that) {
case _MotionReport() when $default != null:
return $default(_that.livePosition,_that.liveVelocity,_that.liveExtruderVelocity);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _MotionReport implements MotionReport {
  const _MotionReport({@JsonKey(name: 'live_position') final  List<double> livePosition = const [0.0, 0.0, 0.0, 0.0], @JsonKey(name: 'live_velocity') this.liveVelocity = 0, @JsonKey(name: 'live_extruder_velocity') this.liveExtruderVelocity = 0}): _livePosition = livePosition;
  factory _MotionReport.fromJson(Map<String, dynamic> json) => _$MotionReportFromJson(json);

 final  List<double> _livePosition;
@override@JsonKey(name: 'live_position') List<double> get livePosition {
  if (_livePosition is EqualUnmodifiableListView) return _livePosition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_livePosition);
}

@override@JsonKey(name: 'live_velocity') final  double liveVelocity;
@override@JsonKey(name: 'live_extruder_velocity') final  double liveExtruderVelocity;

/// Create a copy of MotionReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MotionReportCopyWith<_MotionReport> get copyWith => __$MotionReportCopyWithImpl<_MotionReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MotionReportToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MotionReport&&const DeepCollectionEquality().equals(other._livePosition, _livePosition)&&(identical(other.liveVelocity, liveVelocity) || other.liveVelocity == liveVelocity)&&(identical(other.liveExtruderVelocity, liveExtruderVelocity) || other.liveExtruderVelocity == liveExtruderVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_livePosition),liveVelocity,liveExtruderVelocity);

@override
String toString() {
  return 'MotionReport(livePosition: $livePosition, liveVelocity: $liveVelocity, liveExtruderVelocity: $liveExtruderVelocity)';
}


}

/// @nodoc
abstract mixin class _$MotionReportCopyWith<$Res> implements $MotionReportCopyWith<$Res> {
  factory _$MotionReportCopyWith(_MotionReport value, $Res Function(_MotionReport) _then) = __$MotionReportCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'live_position') List<double> livePosition,@JsonKey(name: 'live_velocity') double liveVelocity,@JsonKey(name: 'live_extruder_velocity') double liveExtruderVelocity
});




}
/// @nodoc
class __$MotionReportCopyWithImpl<$Res>
    implements _$MotionReportCopyWith<$Res> {
  __$MotionReportCopyWithImpl(this._self, this._then);

  final _MotionReport _self;
  final $Res Function(_MotionReport) _then;

/// Create a copy of MotionReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? livePosition = null,Object? liveVelocity = null,Object? liveExtruderVelocity = null,}) {
  return _then(_MotionReport(
livePosition: null == livePosition ? _self._livePosition : livePosition // ignore: cast_nullable_to_non_nullable
as List<double>,liveVelocity: null == liveVelocity ? _self.liveVelocity : liveVelocity // ignore: cast_nullable_to_non_nullable
as double,liveExtruderVelocity: null == liveExtruderVelocity ? _self.liveExtruderVelocity : liveExtruderVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
