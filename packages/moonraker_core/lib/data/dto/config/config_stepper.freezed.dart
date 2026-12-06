// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_stepper.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigStepper implements DiagnosticableTreeMixin {

 String get name;// step_pin/dir_pin/rotation_distance are not used anywhere in MR. Some custom firmware forks
// (e.g. Rinkhals' mclib) abstract stepper motor control away and don't report raw pins for it.
// In favor of https://github.com/jbatonnet/Rinkhals/issues/133, https://github.com/Clon1998/mobileraker/issues/505,
// https://github.com/Clon1998/mobileraker/issues/586 these are optional.
 String? get stepPin; String? get dirPin; String? get enablePin; int? get rotationDistance; int? get microsteps; int get fullStepsPerRotation;@JsonKey(fromJson: _unpackGearRatio) List<int> get gearRatio; String? get endstopPin; double get positionMin; double? get positionEndstop; double? get positionMax; double get homingSpeed; double get homingRetractDist; double? get homingRetractSpeed; double? get secondHomingSpeed; bool get homingPositiveDir;
/// Create a copy of ConfigStepper
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigStepperCopyWith<ConfigStepper> get copyWith => _$ConfigStepperCopyWithImpl<ConfigStepper>(this as ConfigStepper, _$identity);

  /// Serializes this ConfigStepper to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigStepper'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('stepPin', stepPin))..add(DiagnosticsProperty('dirPin', dirPin))..add(DiagnosticsProperty('enablePin', enablePin))..add(DiagnosticsProperty('rotationDistance', rotationDistance))..add(DiagnosticsProperty('microsteps', microsteps))..add(DiagnosticsProperty('fullStepsPerRotation', fullStepsPerRotation))..add(DiagnosticsProperty('gearRatio', gearRatio))..add(DiagnosticsProperty('endstopPin', endstopPin))..add(DiagnosticsProperty('positionMin', positionMin))..add(DiagnosticsProperty('positionEndstop', positionEndstop))..add(DiagnosticsProperty('positionMax', positionMax))..add(DiagnosticsProperty('homingSpeed', homingSpeed))..add(DiagnosticsProperty('homingRetractDist', homingRetractDist))..add(DiagnosticsProperty('homingRetractSpeed', homingRetractSpeed))..add(DiagnosticsProperty('secondHomingSpeed', secondHomingSpeed))..add(DiagnosticsProperty('homingPositiveDir', homingPositiveDir));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigStepper&&(identical(other.name, name) || other.name == name)&&(identical(other.stepPin, stepPin) || other.stepPin == stepPin)&&(identical(other.dirPin, dirPin) || other.dirPin == dirPin)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.rotationDistance, rotationDistance) || other.rotationDistance == rotationDistance)&&(identical(other.microsteps, microsteps) || other.microsteps == microsteps)&&(identical(other.fullStepsPerRotation, fullStepsPerRotation) || other.fullStepsPerRotation == fullStepsPerRotation)&&const DeepCollectionEquality().equals(other.gearRatio, gearRatio)&&(identical(other.endstopPin, endstopPin) || other.endstopPin == endstopPin)&&(identical(other.positionMin, positionMin) || other.positionMin == positionMin)&&(identical(other.positionEndstop, positionEndstop) || other.positionEndstop == positionEndstop)&&(identical(other.positionMax, positionMax) || other.positionMax == positionMax)&&(identical(other.homingSpeed, homingSpeed) || other.homingSpeed == homingSpeed)&&(identical(other.homingRetractDist, homingRetractDist) || other.homingRetractDist == homingRetractDist)&&(identical(other.homingRetractSpeed, homingRetractSpeed) || other.homingRetractSpeed == homingRetractSpeed)&&(identical(other.secondHomingSpeed, secondHomingSpeed) || other.secondHomingSpeed == secondHomingSpeed)&&(identical(other.homingPositiveDir, homingPositiveDir) || other.homingPositiveDir == homingPositiveDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,stepPin,dirPin,enablePin,rotationDistance,microsteps,fullStepsPerRotation,const DeepCollectionEquality().hash(gearRatio),endstopPin,positionMin,positionEndstop,positionMax,homingSpeed,homingRetractDist,homingRetractSpeed,secondHomingSpeed,homingPositiveDir);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigStepper(name: $name, stepPin: $stepPin, dirPin: $dirPin, enablePin: $enablePin, rotationDistance: $rotationDistance, microsteps: $microsteps, fullStepsPerRotation: $fullStepsPerRotation, gearRatio: $gearRatio, endstopPin: $endstopPin, positionMin: $positionMin, positionEndstop: $positionEndstop, positionMax: $positionMax, homingSpeed: $homingSpeed, homingRetractDist: $homingRetractDist, homingRetractSpeed: $homingRetractSpeed, secondHomingSpeed: $secondHomingSpeed, homingPositiveDir: $homingPositiveDir)';
}


}

/// @nodoc
abstract mixin class $ConfigStepperCopyWith<$Res>  {
  factory $ConfigStepperCopyWith(ConfigStepper value, $Res Function(ConfigStepper) _then) = _$ConfigStepperCopyWithImpl;
@useResult
$Res call({
 String name, String? stepPin, String? dirPin, String? enablePin, int? rotationDistance, int? microsteps, int fullStepsPerRotation,@JsonKey(fromJson: _unpackGearRatio) List<int> gearRatio, String? endstopPin, double positionMin, double? positionEndstop, double? positionMax, double homingSpeed, double homingRetractDist, double? homingRetractSpeed, double? secondHomingSpeed, bool homingPositiveDir
});




}
/// @nodoc
class _$ConfigStepperCopyWithImpl<$Res>
    implements $ConfigStepperCopyWith<$Res> {
  _$ConfigStepperCopyWithImpl(this._self, this._then);

  final ConfigStepper _self;
  final $Res Function(ConfigStepper) _then;

/// Create a copy of ConfigStepper
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? stepPin = freezed,Object? dirPin = freezed,Object? enablePin = freezed,Object? rotationDistance = freezed,Object? microsteps = freezed,Object? fullStepsPerRotation = null,Object? gearRatio = null,Object? endstopPin = freezed,Object? positionMin = null,Object? positionEndstop = freezed,Object? positionMax = freezed,Object? homingSpeed = null,Object? homingRetractDist = null,Object? homingRetractSpeed = freezed,Object? secondHomingSpeed = freezed,Object? homingPositiveDir = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stepPin: freezed == stepPin ? _self.stepPin : stepPin // ignore: cast_nullable_to_non_nullable
as String?,dirPin: freezed == dirPin ? _self.dirPin : dirPin // ignore: cast_nullable_to_non_nullable
as String?,enablePin: freezed == enablePin ? _self.enablePin : enablePin // ignore: cast_nullable_to_non_nullable
as String?,rotationDistance: freezed == rotationDistance ? _self.rotationDistance : rotationDistance // ignore: cast_nullable_to_non_nullable
as int?,microsteps: freezed == microsteps ? _self.microsteps : microsteps // ignore: cast_nullable_to_non_nullable
as int?,fullStepsPerRotation: null == fullStepsPerRotation ? _self.fullStepsPerRotation : fullStepsPerRotation // ignore: cast_nullable_to_non_nullable
as int,gearRatio: null == gearRatio ? _self.gearRatio : gearRatio // ignore: cast_nullable_to_non_nullable
as List<int>,endstopPin: freezed == endstopPin ? _self.endstopPin : endstopPin // ignore: cast_nullable_to_non_nullable
as String?,positionMin: null == positionMin ? _self.positionMin : positionMin // ignore: cast_nullable_to_non_nullable
as double,positionEndstop: freezed == positionEndstop ? _self.positionEndstop : positionEndstop // ignore: cast_nullable_to_non_nullable
as double?,positionMax: freezed == positionMax ? _self.positionMax : positionMax // ignore: cast_nullable_to_non_nullable
as double?,homingSpeed: null == homingSpeed ? _self.homingSpeed : homingSpeed // ignore: cast_nullable_to_non_nullable
as double,homingRetractDist: null == homingRetractDist ? _self.homingRetractDist : homingRetractDist // ignore: cast_nullable_to_non_nullable
as double,homingRetractSpeed: freezed == homingRetractSpeed ? _self.homingRetractSpeed : homingRetractSpeed // ignore: cast_nullable_to_non_nullable
as double?,secondHomingSpeed: freezed == secondHomingSpeed ? _self.secondHomingSpeed : secondHomingSpeed // ignore: cast_nullable_to_non_nullable
as double?,homingPositiveDir: null == homingPositiveDir ? _self.homingPositiveDir : homingPositiveDir // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigStepper].
extension ConfigStepperPatterns on ConfigStepper {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigStepper value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigStepper() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigStepper value)  $default,){
final _that = this;
switch (_that) {
case _ConfigStepper():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigStepper value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigStepper() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? stepPin,  String? dirPin,  String? enablePin,  int? rotationDistance,  int? microsteps,  int fullStepsPerRotation, @JsonKey(fromJson: _unpackGearRatio)  List<int> gearRatio,  String? endstopPin,  double positionMin,  double? positionEndstop,  double? positionMax,  double homingSpeed,  double homingRetractDist,  double? homingRetractSpeed,  double? secondHomingSpeed,  bool homingPositiveDir)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigStepper() when $default != null:
return $default(_that.name,_that.stepPin,_that.dirPin,_that.enablePin,_that.rotationDistance,_that.microsteps,_that.fullStepsPerRotation,_that.gearRatio,_that.endstopPin,_that.positionMin,_that.positionEndstop,_that.positionMax,_that.homingSpeed,_that.homingRetractDist,_that.homingRetractSpeed,_that.secondHomingSpeed,_that.homingPositiveDir);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? stepPin,  String? dirPin,  String? enablePin,  int? rotationDistance,  int? microsteps,  int fullStepsPerRotation, @JsonKey(fromJson: _unpackGearRatio)  List<int> gearRatio,  String? endstopPin,  double positionMin,  double? positionEndstop,  double? positionMax,  double homingSpeed,  double homingRetractDist,  double? homingRetractSpeed,  double? secondHomingSpeed,  bool homingPositiveDir)  $default,) {final _that = this;
switch (_that) {
case _ConfigStepper():
return $default(_that.name,_that.stepPin,_that.dirPin,_that.enablePin,_that.rotationDistance,_that.microsteps,_that.fullStepsPerRotation,_that.gearRatio,_that.endstopPin,_that.positionMin,_that.positionEndstop,_that.positionMax,_that.homingSpeed,_that.homingRetractDist,_that.homingRetractSpeed,_that.secondHomingSpeed,_that.homingPositiveDir);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? stepPin,  String? dirPin,  String? enablePin,  int? rotationDistance,  int? microsteps,  int fullStepsPerRotation, @JsonKey(fromJson: _unpackGearRatio)  List<int> gearRatio,  String? endstopPin,  double positionMin,  double? positionEndstop,  double? positionMax,  double homingSpeed,  double homingRetractDist,  double? homingRetractSpeed,  double? secondHomingSpeed,  bool homingPositiveDir)?  $default,) {final _that = this;
switch (_that) {
case _ConfigStepper() when $default != null:
return $default(_that.name,_that.stepPin,_that.dirPin,_that.enablePin,_that.rotationDistance,_that.microsteps,_that.fullStepsPerRotation,_that.gearRatio,_that.endstopPin,_that.positionMin,_that.positionEndstop,_that.positionMax,_that.homingSpeed,_that.homingRetractDist,_that.homingRetractSpeed,_that.secondHomingSpeed,_that.homingPositiveDir);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigStepper with DiagnosticableTreeMixin implements ConfigStepper {
  const _ConfigStepper({required this.name, this.stepPin, this.dirPin, this.enablePin, this.rotationDistance, this.microsteps, this.fullStepsPerRotation = 200, @JsonKey(fromJson: _unpackGearRatio) final  List<int> gearRatio = const [], this.endstopPin, this.positionMin = 0, this.positionEndstop, this.positionMax, this.homingSpeed = 5, this.homingRetractDist = 5, this.homingRetractSpeed, this.secondHomingSpeed = 2.5, this.homingPositiveDir = false}): _gearRatio = gearRatio;
  factory _ConfigStepper.fromJson(Map<String, dynamic> json) => _$ConfigStepperFromJson(json);

@override final  String name;
// step_pin/dir_pin/rotation_distance are not used anywhere in MR. Some custom firmware forks
// (e.g. Rinkhals' mclib) abstract stepper motor control away and don't report raw pins for it.
// In favor of https://github.com/jbatonnet/Rinkhals/issues/133, https://github.com/Clon1998/mobileraker/issues/505,
// https://github.com/Clon1998/mobileraker/issues/586 these are optional.
@override final  String? stepPin;
@override final  String? dirPin;
@override final  String? enablePin;
@override final  int? rotationDistance;
@override final  int? microsteps;
@override@JsonKey() final  int fullStepsPerRotation;
 final  List<int> _gearRatio;
@override@JsonKey(fromJson: _unpackGearRatio) List<int> get gearRatio {
  if (_gearRatio is EqualUnmodifiableListView) return _gearRatio;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_gearRatio);
}

@override final  String? endstopPin;
@override@JsonKey() final  double positionMin;
@override final  double? positionEndstop;
@override final  double? positionMax;
@override@JsonKey() final  double homingSpeed;
@override@JsonKey() final  double homingRetractDist;
@override final  double? homingRetractSpeed;
@override@JsonKey() final  double? secondHomingSpeed;
@override@JsonKey() final  bool homingPositiveDir;

/// Create a copy of ConfigStepper
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigStepperCopyWith<_ConfigStepper> get copyWith => __$ConfigStepperCopyWithImpl<_ConfigStepper>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigStepperToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigStepper'))
    ..add(DiagnosticsProperty('name', name))..add(DiagnosticsProperty('stepPin', stepPin))..add(DiagnosticsProperty('dirPin', dirPin))..add(DiagnosticsProperty('enablePin', enablePin))..add(DiagnosticsProperty('rotationDistance', rotationDistance))..add(DiagnosticsProperty('microsteps', microsteps))..add(DiagnosticsProperty('fullStepsPerRotation', fullStepsPerRotation))..add(DiagnosticsProperty('gearRatio', gearRatio))..add(DiagnosticsProperty('endstopPin', endstopPin))..add(DiagnosticsProperty('positionMin', positionMin))..add(DiagnosticsProperty('positionEndstop', positionEndstop))..add(DiagnosticsProperty('positionMax', positionMax))..add(DiagnosticsProperty('homingSpeed', homingSpeed))..add(DiagnosticsProperty('homingRetractDist', homingRetractDist))..add(DiagnosticsProperty('homingRetractSpeed', homingRetractSpeed))..add(DiagnosticsProperty('secondHomingSpeed', secondHomingSpeed))..add(DiagnosticsProperty('homingPositiveDir', homingPositiveDir));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigStepper&&(identical(other.name, name) || other.name == name)&&(identical(other.stepPin, stepPin) || other.stepPin == stepPin)&&(identical(other.dirPin, dirPin) || other.dirPin == dirPin)&&(identical(other.enablePin, enablePin) || other.enablePin == enablePin)&&(identical(other.rotationDistance, rotationDistance) || other.rotationDistance == rotationDistance)&&(identical(other.microsteps, microsteps) || other.microsteps == microsteps)&&(identical(other.fullStepsPerRotation, fullStepsPerRotation) || other.fullStepsPerRotation == fullStepsPerRotation)&&const DeepCollectionEquality().equals(other._gearRatio, _gearRatio)&&(identical(other.endstopPin, endstopPin) || other.endstopPin == endstopPin)&&(identical(other.positionMin, positionMin) || other.positionMin == positionMin)&&(identical(other.positionEndstop, positionEndstop) || other.positionEndstop == positionEndstop)&&(identical(other.positionMax, positionMax) || other.positionMax == positionMax)&&(identical(other.homingSpeed, homingSpeed) || other.homingSpeed == homingSpeed)&&(identical(other.homingRetractDist, homingRetractDist) || other.homingRetractDist == homingRetractDist)&&(identical(other.homingRetractSpeed, homingRetractSpeed) || other.homingRetractSpeed == homingRetractSpeed)&&(identical(other.secondHomingSpeed, secondHomingSpeed) || other.secondHomingSpeed == secondHomingSpeed)&&(identical(other.homingPositiveDir, homingPositiveDir) || other.homingPositiveDir == homingPositiveDir));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,stepPin,dirPin,enablePin,rotationDistance,microsteps,fullStepsPerRotation,const DeepCollectionEquality().hash(_gearRatio),endstopPin,positionMin,positionEndstop,positionMax,homingSpeed,homingRetractDist,homingRetractSpeed,secondHomingSpeed,homingPositiveDir);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigStepper(name: $name, stepPin: $stepPin, dirPin: $dirPin, enablePin: $enablePin, rotationDistance: $rotationDistance, microsteps: $microsteps, fullStepsPerRotation: $fullStepsPerRotation, gearRatio: $gearRatio, endstopPin: $endstopPin, positionMin: $positionMin, positionEndstop: $positionEndstop, positionMax: $positionMax, homingSpeed: $homingSpeed, homingRetractDist: $homingRetractDist, homingRetractSpeed: $homingRetractSpeed, secondHomingSpeed: $secondHomingSpeed, homingPositiveDir: $homingPositiveDir)';
}


}

/// @nodoc
abstract mixin class _$ConfigStepperCopyWith<$Res> implements $ConfigStepperCopyWith<$Res> {
  factory _$ConfigStepperCopyWith(_ConfigStepper value, $Res Function(_ConfigStepper) _then) = __$ConfigStepperCopyWithImpl;
@override @useResult
$Res call({
 String name, String? stepPin, String? dirPin, String? enablePin, int? rotationDistance, int? microsteps, int fullStepsPerRotation,@JsonKey(fromJson: _unpackGearRatio) List<int> gearRatio, String? endstopPin, double positionMin, double? positionEndstop, double? positionMax, double homingSpeed, double homingRetractDist, double? homingRetractSpeed, double? secondHomingSpeed, bool homingPositiveDir
});




}
/// @nodoc
class __$ConfigStepperCopyWithImpl<$Res>
    implements _$ConfigStepperCopyWith<$Res> {
  __$ConfigStepperCopyWithImpl(this._self, this._then);

  final _ConfigStepper _self;
  final $Res Function(_ConfigStepper) _then;

/// Create a copy of ConfigStepper
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? stepPin = freezed,Object? dirPin = freezed,Object? enablePin = freezed,Object? rotationDistance = freezed,Object? microsteps = freezed,Object? fullStepsPerRotation = null,Object? gearRatio = null,Object? endstopPin = freezed,Object? positionMin = null,Object? positionEndstop = freezed,Object? positionMax = freezed,Object? homingSpeed = null,Object? homingRetractDist = null,Object? homingRetractSpeed = freezed,Object? secondHomingSpeed = freezed,Object? homingPositiveDir = null,}) {
  return _then(_ConfigStepper(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,stepPin: freezed == stepPin ? _self.stepPin : stepPin // ignore: cast_nullable_to_non_nullable
as String?,dirPin: freezed == dirPin ? _self.dirPin : dirPin // ignore: cast_nullable_to_non_nullable
as String?,enablePin: freezed == enablePin ? _self.enablePin : enablePin // ignore: cast_nullable_to_non_nullable
as String?,rotationDistance: freezed == rotationDistance ? _self.rotationDistance : rotationDistance // ignore: cast_nullable_to_non_nullable
as int?,microsteps: freezed == microsteps ? _self.microsteps : microsteps // ignore: cast_nullable_to_non_nullable
as int?,fullStepsPerRotation: null == fullStepsPerRotation ? _self.fullStepsPerRotation : fullStepsPerRotation // ignore: cast_nullable_to_non_nullable
as int,gearRatio: null == gearRatio ? _self._gearRatio : gearRatio // ignore: cast_nullable_to_non_nullable
as List<int>,endstopPin: freezed == endstopPin ? _self.endstopPin : endstopPin // ignore: cast_nullable_to_non_nullable
as String?,positionMin: null == positionMin ? _self.positionMin : positionMin // ignore: cast_nullable_to_non_nullable
as double,positionEndstop: freezed == positionEndstop ? _self.positionEndstop : positionEndstop // ignore: cast_nullable_to_non_nullable
as double?,positionMax: freezed == positionMax ? _self.positionMax : positionMax // ignore: cast_nullable_to_non_nullable
as double?,homingSpeed: null == homingSpeed ? _self.homingSpeed : homingSpeed // ignore: cast_nullable_to_non_nullable
as double,homingRetractDist: null == homingRetractDist ? _self.homingRetractDist : homingRetractDist // ignore: cast_nullable_to_non_nullable
as double,homingRetractSpeed: freezed == homingRetractSpeed ? _self.homingRetractSpeed : homingRetractSpeed // ignore: cast_nullable_to_non_nullable
as double?,secondHomingSpeed: freezed == secondHomingSpeed ? _self.secondHomingSpeed : secondHomingSpeed // ignore: cast_nullable_to_non_nullable
as double?,homingPositiveDir: null == homingPositiveDir ? _self.homingPositiveDir : homingPositiveDir // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
