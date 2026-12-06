// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_neopixel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigNeopixel {

 String get name;// pin/chainCount are not used anywhere in MR.
 String? get pin; int? get chainCount;@JsonKey(fromJson: versionedColorOrder) String get colorOrder; double get initialRed; double get initialGreen; double get initialBlue; double get initialWhite;
/// Create a copy of ConfigNeopixel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigNeopixelCopyWith<ConfigNeopixel> get copyWith => _$ConfigNeopixelCopyWithImpl<ConfigNeopixel>(this as ConfigNeopixel, _$identity);

  /// Serializes this ConfigNeopixel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigNeopixel&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.chainCount, chainCount) || other.chainCount == chainCount)&&(identical(other.colorOrder, colorOrder) || other.colorOrder == colorOrder)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,chainCount,colorOrder,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigNeopixel(name: $name, pin: $pin, chainCount: $chainCount, colorOrder: $colorOrder, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class $ConfigNeopixelCopyWith<$Res>  {
  factory $ConfigNeopixelCopyWith(ConfigNeopixel value, $Res Function(ConfigNeopixel) _then) = _$ConfigNeopixelCopyWithImpl;
@useResult
$Res call({
 String name, String? pin, int? chainCount,@JsonKey(fromJson: versionedColorOrder) String colorOrder, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class _$ConfigNeopixelCopyWithImpl<$Res>
    implements $ConfigNeopixelCopyWith<$Res> {
  _$ConfigNeopixelCopyWithImpl(this._self, this._then);

  final ConfigNeopixel _self;
  final $Res Function(ConfigNeopixel) _then;

/// Create a copy of ConfigNeopixel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? pin = freezed,Object? chainCount = freezed,Object? colorOrder = null,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String?,chainCount: freezed == chainCount ? _self.chainCount : chainCount // ignore: cast_nullable_to_non_nullable
as int?,colorOrder: null == colorOrder ? _self.colorOrder : colorOrder // ignore: cast_nullable_to_non_nullable
as String,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigNeopixel].
extension ConfigNeopixelPatterns on ConfigNeopixel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigNeopixel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigNeopixel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigNeopixel value)  $default,){
final _that = this;
switch (_that) {
case _ConfigNeopixel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigNeopixel value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigNeopixel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? pin,  int? chainCount, @JsonKey(fromJson: versionedColorOrder)  String colorOrder,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigNeopixel() when $default != null:
return $default(_that.name,_that.pin,_that.chainCount,_that.colorOrder,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? pin,  int? chainCount, @JsonKey(fromJson: versionedColorOrder)  String colorOrder,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)  $default,) {final _that = this;
switch (_that) {
case _ConfigNeopixel():
return $default(_that.name,_that.pin,_that.chainCount,_that.colorOrder,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? pin,  int? chainCount, @JsonKey(fromJson: versionedColorOrder)  String colorOrder,  double initialRed,  double initialGreen,  double initialBlue,  double initialWhite)?  $default,) {final _that = this;
switch (_that) {
case _ConfigNeopixel() when $default != null:
return $default(_that.name,_that.pin,_that.chainCount,_that.colorOrder,_that.initialRed,_that.initialGreen,_that.initialBlue,_that.initialWhite);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigNeopixel extends ConfigNeopixel {
  const _ConfigNeopixel({required this.name, this.pin, this.chainCount, @JsonKey(fromJson: versionedColorOrder) this.colorOrder = 'RGB', this.initialRed = 0, this.initialGreen = 0, this.initialBlue = 0, this.initialWhite = 0}): super._();
  factory _ConfigNeopixel.fromJson(Map<String, dynamic> json) => _$ConfigNeopixelFromJson(json);

@override final  String name;
// pin/chainCount are not used anywhere in MR.
@override final  String? pin;
@override final  int? chainCount;
@override@JsonKey(fromJson: versionedColorOrder) final  String colorOrder;
@override@JsonKey() final  double initialRed;
@override@JsonKey() final  double initialGreen;
@override@JsonKey() final  double initialBlue;
@override@JsonKey() final  double initialWhite;

/// Create a copy of ConfigNeopixel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigNeopixelCopyWith<_ConfigNeopixel> get copyWith => __$ConfigNeopixelCopyWithImpl<_ConfigNeopixel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigNeopixelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigNeopixel&&(identical(other.name, name) || other.name == name)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.chainCount, chainCount) || other.chainCount == chainCount)&&(identical(other.colorOrder, colorOrder) || other.colorOrder == colorOrder)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue)&&(identical(other.initialWhite, initialWhite) || other.initialWhite == initialWhite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,pin,chainCount,colorOrder,initialRed,initialGreen,initialBlue,initialWhite);

@override
String toString() {
  return 'ConfigNeopixel(name: $name, pin: $pin, chainCount: $chainCount, colorOrder: $colorOrder, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue, initialWhite: $initialWhite)';
}


}

/// @nodoc
abstract mixin class _$ConfigNeopixelCopyWith<$Res> implements $ConfigNeopixelCopyWith<$Res> {
  factory _$ConfigNeopixelCopyWith(_ConfigNeopixel value, $Res Function(_ConfigNeopixel) _then) = __$ConfigNeopixelCopyWithImpl;
@override @useResult
$Res call({
 String name, String? pin, int? chainCount,@JsonKey(fromJson: versionedColorOrder) String colorOrder, double initialRed, double initialGreen, double initialBlue, double initialWhite
});




}
/// @nodoc
class __$ConfigNeopixelCopyWithImpl<$Res>
    implements _$ConfigNeopixelCopyWith<$Res> {
  __$ConfigNeopixelCopyWithImpl(this._self, this._then);

  final _ConfigNeopixel _self;
  final $Res Function(_ConfigNeopixel) _then;

/// Create a copy of ConfigNeopixel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? pin = freezed,Object? chainCount = freezed,Object? colorOrder = null,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,Object? initialWhite = null,}) {
  return _then(_ConfigNeopixel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,pin: freezed == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String?,chainCount: freezed == chainCount ? _self.chainCount : chainCount // ignore: cast_nullable_to_non_nullable
as int?,colorOrder: null == colorOrder ? _self.colorOrder : colorOrder // ignore: cast_nullable_to_non_nullable
as String,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,initialWhite: null == initialWhite ? _self.initialWhite : initialWhite // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
