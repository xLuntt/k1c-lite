// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_pwm_tool.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigPwmTool {

 String get name; double get scale; bool get pwm;
/// Create a copy of ConfigPwmTool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigPwmToolCopyWith<ConfigPwmTool> get copyWith => _$ConfigPwmToolCopyWithImpl<ConfigPwmTool>(this as ConfigPwmTool, _$identity);

  /// Serializes this ConfigPwmTool to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigPwmTool&&(identical(other.name, name) || other.name == name)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.pwm, pwm) || other.pwm == pwm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,scale,pwm);

@override
String toString() {
  return 'ConfigPwmTool(name: $name, scale: $scale, pwm: $pwm)';
}


}

/// @nodoc
abstract mixin class $ConfigPwmToolCopyWith<$Res>  {
  factory $ConfigPwmToolCopyWith(ConfigPwmTool value, $Res Function(ConfigPwmTool) _then) = _$ConfigPwmToolCopyWithImpl;
@useResult
$Res call({
 String name, double scale, bool pwm
});




}
/// @nodoc
class _$ConfigPwmToolCopyWithImpl<$Res>
    implements $ConfigPwmToolCopyWith<$Res> {
  _$ConfigPwmToolCopyWithImpl(this._self, this._then);

  final ConfigPwmTool _self;
  final $Res Function(ConfigPwmTool) _then;

/// Create a copy of ConfigPwmTool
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


/// Adds pattern-matching-related methods to [ConfigPwmTool].
extension ConfigPwmToolPatterns on ConfigPwmTool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigPwmTool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigPwmTool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigPwmTool value)  $default,){
final _that = this;
switch (_that) {
case _ConfigPwmTool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigPwmTool value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigPwmTool() when $default != null:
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
case _ConfigPwmTool() when $default != null:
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
case _ConfigPwmTool():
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
case _ConfigPwmTool() when $default != null:
return $default(_that.name,_that.scale,_that.pwm);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _ConfigPwmTool extends ConfigPwmTool {
  const _ConfigPwmTool({required this.name, this.scale = 1, this.pwm = false}): super._();
  factory _ConfigPwmTool.fromJson(Map<String, dynamic> json) => _$ConfigPwmToolFromJson(json);

@override final  String name;
@override@JsonKey() final  double scale;
@override@JsonKey() final  bool pwm;

/// Create a copy of ConfigPwmTool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigPwmToolCopyWith<_ConfigPwmTool> get copyWith => __$ConfigPwmToolCopyWithImpl<_ConfigPwmTool>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigPwmToolToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigPwmTool&&(identical(other.name, name) || other.name == name)&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.pwm, pwm) || other.pwm == pwm));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,scale,pwm);

@override
String toString() {
  return 'ConfigPwmTool(name: $name, scale: $scale, pwm: $pwm)';
}


}

/// @nodoc
abstract mixin class _$ConfigPwmToolCopyWith<$Res> implements $ConfigPwmToolCopyWith<$Res> {
  factory _$ConfigPwmToolCopyWith(_ConfigPwmTool value, $Res Function(_ConfigPwmTool) _then) = __$ConfigPwmToolCopyWithImpl;
@override @useResult
$Res call({
 String name, double scale, bool pwm
});




}
/// @nodoc
class __$ConfigPwmToolCopyWithImpl<$Res>
    implements _$ConfigPwmToolCopyWith<$Res> {
  __$ConfigPwmToolCopyWithImpl(this._self, this._then);

  final _ConfigPwmTool _self;
  final $Res Function(_ConfigPwmTool) _then;

/// Create a copy of ConfigPwmTool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? scale = null,Object? pwm = null,}) {
  return _then(_ConfigPwmTool(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,pwm: null == pwm ? _self.pwm : pwm // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
