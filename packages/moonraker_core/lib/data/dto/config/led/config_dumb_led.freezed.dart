// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_dumb_led.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigDumbLed {

 String get name; String? get redPin; String? get greenPin; String? get bluePin; String? get whitePin; double get initialRed; double get initialGreen; double get initialBlue; double get initialWhite;
/// Create a copy of ConfigDumbLed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigDumbLedCopyWith<ConfigDumbLed> get copyWith => _$ConfigDumbLedCopyWithImpl<ConfigDumbLed>(this as ConfigDumbLed, _$identity);

  /// Serializes this ConfigDumbLed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigDumbLed&&(identical(other.name, name) || other.name == name)&&(identical(other.redPin, redPin) || other.redPin == redPin)&&(identical(other.greenPin, greenPin) || other.greenPin == greenPin)&&(identical(other.bluePin, bluePin) || other.bluePin == bluePin)&&(identical(other.whitePin, whitePin) || other.whitePin == whitePin)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,redPin,greenPin,bluePin,whitePin,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigDumbLed(name: $name, redPin: $redPin, greenPin: $greenPin, bluePin: $bluePin, whitePin: $whitePin, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class $ConfigDumbLedCopyWith<$Res>  {
  factory $ConfigDumbLedCopyWith(ConfigDumbLed value, $Res Function(ConfigDumbLed) _then) = _$ConfigDumbLedCopyWithImpl;
@useResult
$Res call({
 String name, String? redPin, String? greenPin, String? bluePin, String? whitePin, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class _$ConfigDumbLedCopyWithImpl<$Res>
    implements $ConfigDumbLedCopyWith<$Res> {
  _$ConfigDumbLedCopyWithImpl(this._self, this._then);

  final ConfigDumbLed _self;
  final $Res Function(ConfigDumbLed) _then;

/// Create a copy of ConfigDumbLed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? redPin = freezed,Object? greenPin = freezed,Object? bluePin = freezed,Object? whitePin = freezed,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,redPin: freezed == redPin ? _self.redPin : redPin // ignore: cast_nullable_to_non_nullable
as String?,greenPin: freezed == greenPin ? _self.greenPin : greenPin // ignore: cast_nullable_to_non_nullable
as String?,bluePin: freezed == bluePin ? _self.bluePin : bluePin // ignore: cast_nullable_to_non_nullable
as String?,whitePin: freezed == whitePin ? _self.whitePin : whitePin // ignore: cast_nullable_to_non_nullable
as String?,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigDumbLed].
extension ConfigDumbLedPatterns on ConfigDumbLed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigDumbLed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigDumbLed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigDumbLed value)  $default,){
final _that = this;
switch (_that) {
case _ConfigDumbLed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigDumbLed value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigDumbLed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? redPin,  String? greenPin,  String? bluePin,  String? whitePin,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigDumbLed() when $default != null:
return $default(_that.name,_that.redPin,_that.greenPin,_that.bluePin,_that.whitePin,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? redPin,  String? greenPin,  String? bluePin,  String? whitePin,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)  $default,) {final _that = this;
switch (_that) {
case _ConfigDumbLed():
return $default(_that.name,_that.redPin,_that.greenPin,_that.bluePin,_that.whitePin,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? redPin,  String? greenPin,  String? bluePin,  String? whitePin,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,) {final _that = this;
switch (_that) {
case _ConfigDumbLed() when $default != null:
return $default(_that.name,_that.redPin,_that.greenPin,_that.bluePin,_that.whitePin,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigDumbLed extends ConfigDumbLed {
  const _ConfigDumbLed({required this.name, this.redPin, this.greenPin, this.bluePin, this.whitePin, this.initialRed = 0, this.initialGreen = 0, this.initialBlue = 0, this.initialWhite = 0}): super._();
  factory _ConfigDumbLed.fromJson(Map<String, dynamic> json) => _$ConfigDumbLedFromJson(json);

@override final  String name;
@override final  String? redPin;
@override final  String? greenPin;
@override final  String? bluePin;
@override final  String? whitePin;
@override@JsonKey() final  double initialRed;
@override@JsonKey() final  double initialGreen;
@override@JsonKey() final  double initialBlue;
@override@JsonKey() final  double initialWhite;

/// Create a copy of ConfigDumbLed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigDumbLedCopyWith<_ConfigDumbLed> get copyWith => __$ConfigDumbLedCopyWithImpl<_ConfigDumbLed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigDumbLedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigDumbLed&&(identical(other.name, name) || other.name == name)&&(identical(other.redPin, redPin) || other.redPin == redPin)&&(identical(other.greenPin, greenPin) || other.greenPin == greenPin)&&(identical(other.bluePin, bluePin) || other.bluePin == bluePin)&&(identical(other.whitePin, whitePin) || other.whitePin == whitePin)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,redPin,greenPin,bluePin,whitePin,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigDumbLed(name: $name, redPin: $redPin, greenPin: $greenPin, bluePin: $bluePin, whitePin: $whitePin, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class _$ConfigDumbLedCopyWith<$Res> implements $ConfigDumbLedCopyWith<$Res> {
  factory _$ConfigDumbLedCopyWith(_ConfigDumbLed value, $Res Function(_ConfigDumbLed) _then) = __$ConfigDumbLedCopyWithImpl;
@override @useResult
$Res call({
 String name, String? redPin, String? greenPin, String? bluePin, String? whitePin, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class __$ConfigDumbLedCopyWithImpl<$Res>
    implements _$ConfigDumbLedCopyWith<$Res> {
  __$ConfigDumbLedCopyWithImpl(this._self, this._then);

  final _ConfigDumbLed _self;
  final $Res Function(_ConfigDumbLed) _then;

/// Create a copy of ConfigDumbLed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? redPin = freezed,Object? greenPin = freezed,Object? bluePin = freezed,Object? whitePin = freezed,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_ConfigDumbLed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,redPin: freezed == redPin ? _self.redPin : redPin // ignore: cast_nullable_to_non_nullable
as String?,greenPin: freezed == greenPin ? _self.greenPin : greenPin // ignore: cast_nullable_to_non_nullable
as String?,bluePin: freezed == bluePin ? _self.bluePin : bluePin // ignore: cast_nullable_to_non_nullable
as String?,whitePin: freezed == whitePin ? _self.whitePin : whitePin // ignore: cast_nullable_to_non_nullable
as String?,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
