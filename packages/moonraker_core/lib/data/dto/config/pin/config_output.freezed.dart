// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_output.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigOutput {

 String get name; double get scale; bool get pwm;
/// Create a copy of ConfigOutput
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigOutputCopyWith<ConfigOutput> get copyWith => _$ConfigOutputCopyWithImpl<ConfigOutput>(this as ConfigOutput, _$identity);

  /// Serializes this ConfigOutput to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigOutput&&(identical(other.name, name) || other.name == name)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.pwm, pwm) || other.pwm == pwm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,scale,pwm);

@override
String toString() {
  return 'ConfigOutput(name: $name, scale: $scale, pwm: $pwm)';
}


}

/// @nodoc
abstract mixin class $ConfigOutputCopyWith<$Res>  {
  factory $ConfigOutputCopyWith(ConfigOutput value, $Res Function(ConfigOutput) _then) = _$ConfigOutputCopyWithImpl;
@useResult
$Res call({
 String name, double scale, bool pwm
});




}
/// @nodoc
class _$ConfigOutputCopyWithImpl<$Res>
    implements $ConfigOutputCopyWith<$Res> {
  _$ConfigOutputCopyWithImpl(this._self, this._then);

  final ConfigOutput _self;
  final $Res Function(ConfigOutput) _then;

/// Create a copy of ConfigOutput
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? scale = null,Object? pwm = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,pwm: null == pwm ? _self.pwm : pwm // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigOutput].
extension ConfigOutputPatterns on ConfigOutput {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigOutput value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigOutput() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigOutput value)  $default,){
final _that = this;
switch (_that) {
case _ConfigOutput():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigOutput value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigOutput() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double scale,  bool pwm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigOutput() when $default != null:
return $default(_that.name,_that.scale,_that.pwm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double scale,  bool pwm)  $default,) {final _that = this;
switch (_that) {
case _ConfigOutput():
return $default(_that.name,_that.scale,_that.pwm);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double scale,  bool pwm)?  $default,) {final _that = this;
switch (_that) {
case _ConfigOutput() when $default != null:
return $default(_that.name,_that.scale,_that.pwm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _ConfigOutput extends ConfigOutput {
  const _ConfigOutput({required this.name, this.scale = 1, this.pwm = false}): super._();
  factory _ConfigOutput.fromJson(Map<String, dynamic> json) => _$ConfigOutputFromJson(json);

@override final  String name;
@override@JsonKey() final  double scale;
@override@JsonKey() final  bool pwm;

/// Create a copy of ConfigOutput
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigOutputCopyWith<_ConfigOutput> get copyWith => __$ConfigOutputCopyWithImpl<_ConfigOutput>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigOutputToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigOutput&&(identical(other.name, name) || other.name == name)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.pwm, pwm) || other.pwm == pwm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,scale,pwm);

@override
String toString() {
  return 'ConfigOutput(name: $name, scale: $scale, pwm: $pwm)';
}


}

/// @nodoc
abstract mixin class _$ConfigOutputCopyWith<$Res> implements $ConfigOutputCopyWith<$Res> {
  factory _$ConfigOutputCopyWith(_ConfigOutput value, $Res Function(_ConfigOutput) _then) = __$ConfigOutputCopyWithImpl;
@override @useResult
$Res call({
 String name, double scale, bool pwm
});




}
/// @nodoc
class __$ConfigOutputCopyWithImpl<$Res>
    implements _$ConfigOutputCopyWith<$Res> {
  __$ConfigOutputCopyWithImpl(this._self, this._then);

  final _ConfigOutput _self;
  final $Res Function(_ConfigOutput) _then;

/// Create a copy of ConfigOutput
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? scale = null,Object? pwm = null,}) {
  return _then(_ConfigOutput(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,pwm: null == pwm ? _self.pwm : pwm // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
