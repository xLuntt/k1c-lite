// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_dotstar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigDotstar {

 String get name;// dataPin/clockPin/chainCount are not used anywhere in MR.
 String? get dataPin; String? get clockPin; int? get chainCount; double get initialRed; double get initialGreen; double get initialBlue;
/// Create a copy of ConfigDotstar
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigDotstarCopyWith<ConfigDotstar> get copyWith => _$ConfigDotstarCopyWithImpl<ConfigDotstar>(this as ConfigDotstar, _$identity);

  /// Serializes this ConfigDotstar to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigDotstar&&(identical(other.name, name) || other.name == name)&&(identical(other.dataPin, dataPin) || other.dataPin == dataPin)&&(identical(other.clockPin, clockPin) || other.clockPin == clockPin)&&(identical(other.chainCount, chainCount) || other.chainCount == chainCount)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,dataPin,clockPin,chainCount,initialRed,initialGreen,initialBlue);

@override
String toString() {
  return 'ConfigDotstar(name: $name, dataPin: $dataPin, clockPin: $clockPin, chainCount: $chainCount, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue)';
}


}

/// @nodoc
abstract mixin class $ConfigDotstarCopyWith<$Res>  {
  factory $ConfigDotstarCopyWith(ConfigDotstar value, $Res Function(ConfigDotstar) _then) = _$ConfigDotstarCopyWithImpl;
@useResult
$Res call({
 String name, String? dataPin, String? clockPin, int? chainCount, double initialRed, double initialGreen, double initialBlue
});




}
/// @nodoc
class _$ConfigDotstarCopyWithImpl<$Res>
    implements $ConfigDotstarCopyWith<$Res> {
  _$ConfigDotstarCopyWithImpl(this._self, this._then);

  final ConfigDotstar _self;
  final $Res Function(ConfigDotstar) _then;

/// Create a copy of ConfigDotstar
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? dataPin = freezed,Object? clockPin = freezed,Object? chainCount = freezed,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dataPin: freezed == dataPin ? _self.dataPin : dataPin // ignore: cast_nullable_to_non_nullable
as String?,clockPin: freezed == clockPin ? _self.clockPin : clockPin // ignore: cast_nullable_to_non_nullable
as String?,chainCount: freezed == chainCount ? _self.chainCount : chainCount // ignore: cast_nullable_to_non_nullable
as int?,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigDotstar].
extension ConfigDotstarPatterns on ConfigDotstar {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigDotstar value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigDotstar() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigDotstar value)  $default,){
final _that = this;
switch (_that) {
case _ConfigDotstar():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigDotstar value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigDotstar() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String? dataPin,  String? clockPin,  int? chainCount,  double initialRed,  double initialGreen,  double initialBlue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigDotstar() when $default != null:
return $default(_that.name,_that.dataPin,_that.clockPin,_that.chainCount,_that.initialRed,_that.initialGreen,_that.initialBlue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String? dataPin,  String? clockPin,  int? chainCount,  double initialRed,  double initialGreen,  double initialBlue)  $default,) {final _that = this;
switch (_that) {
case _ConfigDotstar():
return $default(_that.name,_that.dataPin,_that.clockPin,_that.chainCount,_that.initialRed,_that.initialGreen,_that.initialBlue);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String? dataPin,  String? clockPin,  int? chainCount,  double initialRed,  double initialGreen,  double initialBlue)?  $default,) {final _that = this;
switch (_that) {
case _ConfigDotstar() when $default != null:
return $default(_that.name,_that.dataPin,_that.clockPin,_that.chainCount,_that.initialRed,_that.initialGreen,_that.initialBlue);case _:
  return null;

}
}

}

/// @nodoc

@StringIntegerConverter()
@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigDotstar extends ConfigDotstar {
  const _ConfigDotstar({required this.name, this.dataPin, this.clockPin, this.chainCount, this.initialRed = 0, this.initialGreen = 0, this.initialBlue = 0}): super._();
  factory _ConfigDotstar.fromJson(Map<String, dynamic> json) => _$ConfigDotstarFromJson(json);

@override final  String name;
// dataPin/clockPin/chainCount are not used anywhere in MR.
@override final  String? dataPin;
@override final  String? clockPin;
@override final  int? chainCount;
@override@JsonKey() final  double initialRed;
@override@JsonKey() final  double initialGreen;
@override@JsonKey() final  double initialBlue;

/// Create a copy of ConfigDotstar
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigDotstarCopyWith<_ConfigDotstar> get copyWith => __$ConfigDotstarCopyWithImpl<_ConfigDotstar>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigDotstarToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigDotstar&&(identical(other.name, name) || other.name == name)&&(identical(other.dataPin, dataPin) || other.dataPin == dataPin)&&(identical(other.clockPin, clockPin) || other.clockPin == clockPin)&&(identical(other.chainCount, chainCount) || other.chainCount == chainCount)&&(identical(other.initialRed, initialRed) || other.initialRed == initialRed)&&(identical(other.initialGreen, initialGreen) || other.initialGreen == initialGreen)&&(identical(other.initialBlue, initialBlue) || other.initialBlue == initialBlue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,dataPin,clockPin,chainCount,initialRed,initialGreen,initialBlue);

@override
String toString() {
  return 'ConfigDotstar(name: $name, dataPin: $dataPin, clockPin: $clockPin, chainCount: $chainCount, initialRed: $initialRed, initialGreen: $initialGreen, initialBlue: $initialBlue)';
}


}

/// @nodoc
abstract mixin class _$ConfigDotstarCopyWith<$Res> implements $ConfigDotstarCopyWith<$Res> {
  factory _$ConfigDotstarCopyWith(_ConfigDotstar value, $Res Function(_ConfigDotstar) _then) = __$ConfigDotstarCopyWithImpl;
@override @useResult
$Res call({
 String name, String? dataPin, String? clockPin, int? chainCount, double initialRed, double initialGreen, double initialBlue
});




}
/// @nodoc
class __$ConfigDotstarCopyWithImpl<$Res>
    implements _$ConfigDotstarCopyWith<$Res> {
  __$ConfigDotstarCopyWithImpl(this._self, this._then);

  final _ConfigDotstar _self;
  final $Res Function(_ConfigDotstar) _then;

/// Create a copy of ConfigDotstar
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? dataPin = freezed,Object? clockPin = freezed,Object? chainCount = freezed,Object? initialRed = null,Object? initialGreen = null,Object? initialBlue = null,}) {
  return _then(_ConfigDotstar(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,dataPin: freezed == dataPin ? _self.dataPin : dataPin // ignore: cast_nullable_to_non_nullable
as String?,clockPin: freezed == clockPin ? _self.clockPin : clockPin // ignore: cast_nullable_to_non_nullable
as String?,chainCount: freezed == chainCount ? _self.chainCount : chainCount // ignore: cast_nullable_to_non_nullable
as int?,initialRed: null == initialRed ? _self.initialRed : initialRed // ignore: cast_nullable_to_non_nullable
as double,initialGreen: null == initialGreen ? _self.initialGreen : initialGreen // ignore: cast_nullable_to_non_nullable
as double,initialBlue: null == initialBlue ? _self.initialBlue : initialBlue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
