// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_pca_led.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigPcaLed {

 String get name; double get initialRed; double get initialGreen; double get initialBlue; double get initialWhite;
/// Create a copy of ConfigPcaLed
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigPcaLedCopyWith<ConfigPcaLed> get copyWith => _$ConfigPcaLedCopyWithImpl<ConfigPcaLed>(this as ConfigPcaLed, _$identity);

  /// Serializes this ConfigPcaLed to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigPcaLed&&(identical(other.name, name) || other.name == name)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigPcaLed(name: $name, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class $ConfigPcaLedCopyWith<$Res>  {
  factory $ConfigPcaLedCopyWith(ConfigPcaLed value, $Res Function(ConfigPcaLed) _then) = _$ConfigPcaLedCopyWithImpl;
@useResult
$Res call({
 String name, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class _$ConfigPcaLedCopyWithImpl<$Res>
    implements $ConfigPcaLedCopyWith<$Res> {
  _$ConfigPcaLedCopyWithImpl(this._self, this._then);

  final ConfigPcaLed _self;
  final $Res Function(ConfigPcaLed) _then;

/// Create a copy of ConfigPcaLed
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigPcaLed].
extension ConfigPcaLedPatterns on ConfigPcaLed {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigPcaLed value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigPcaLed() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigPcaLed value)  $default,){
final _that = this;
switch (_that) {
case _ConfigPcaLed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigPcaLed value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigPcaLed() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigPcaLed() when $default != null:
return $default(_that.name,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)  $default,) {final _that = this;
switch (_that) {
case _ConfigPcaLed():
return $default(_that.name,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,) {final _that = this;
switch (_that) {
case _ConfigPcaLed() when $default != null:
return $default(_that.name,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigPcaLed extends ConfigPcaLed {
  const _ConfigPcaLed({required this.name, this.initialRed = 0, this.initialGreen = 0, this.initialBlue = 0, this.initialWhite = 0}): super._();
  factory _ConfigPcaLed.fromJson(Map<String, dynamic> json) => _$ConfigPcaLedFromJson(json);

@override final  String name;
@override@JsonKey() final  double initialRed;
@override@JsonKey() final  double initialGreen;
@override@JsonKey() final  double initialBlue;
@override@JsonKey() final  double initialWhite;

/// Create a copy of ConfigPcaLed
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigPcaLedCopyWith<_ConfigPcaLed> get copyWith => __$ConfigPcaLedCopyWithImpl<_ConfigPcaLed>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigPcaLedToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigPcaLed&&(identical(other.name, name) || other.name == name)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigPcaLed(name: $name, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class _$ConfigPcaLedCopyWith<$Res> implements $ConfigPcaLedCopyWith<$Res> {
  factory _$ConfigPcaLedCopyWith(_ConfigPcaLed value, $Res Function(_ConfigPcaLed) _then) = __$ConfigPcaLedCopyWithImpl;
@override @useResult
$Res call({
 String name, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class __$ConfigPcaLedCopyWithImpl<$Res>
    implements _$ConfigPcaLedCopyWith<$Res> {
  __$ConfigPcaLedCopyWithImpl(this._self, this._then);

  final _ConfigPcaLed _self;
  final $Res Function(_ConfigPcaLed) _then;

/// Create a copy of ConfigPcaLed
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_ConfigPcaLed(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
