// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_gcode_macro_param.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigGcodeMacroParam implements DiagnosticableTreeMixin {

 String? get type; String? get defaultValue;
/// Create a copy of ConfigGcodeMacroParam
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigGcodeMacroParamCopyWith<ConfigGcodeMacroParam> get copyWith => _$ConfigGcodeMacroParamCopyWithImpl<ConfigGcodeMacroParam>(this as ConfigGcodeMacroParam, _$identity);

  /// Serializes this ConfigGcodeMacroParam to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigGcodeMacroParam'))
    ..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('defaultValue', defaultValue));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigGcodeMacroParam&&(identical(other.type, type) || other.type == type)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,defaultValue);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigGcodeMacroParam(type: $type, defaultValue: $defaultValue)';
}


}

/// @nodoc
abstract mixin class $ConfigGcodeMacroParamCopyWith<$Res>  {
  factory $ConfigGcodeMacroParamCopyWith(ConfigGcodeMacroParam value, $Res Function(ConfigGcodeMacroParam) _then) = _$ConfigGcodeMacroParamCopyWithImpl;
@useResult
$Res call({
 String? type, String? defaultValue
});




}
/// @nodoc
class _$ConfigGcodeMacroParamCopyWithImpl<$Res>
    implements $ConfigGcodeMacroParamCopyWith<$Res> {
  _$ConfigGcodeMacroParamCopyWithImpl(this._self, this._then);

  final ConfigGcodeMacroParam _self;
  final $Res Function(ConfigGcodeMacroParam) _then;

/// Create a copy of ConfigGcodeMacroParam
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = freezed,Object? defaultValue = freezed,}) {
  return _then(_self.copyWith(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigGcodeMacroParam].
extension ConfigGcodeMacroParamPatterns on ConfigGcodeMacroParam {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigGcodeMacroParam value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigGcodeMacroParam value)  $default,){
final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigGcodeMacroParam value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? type,  String? defaultValue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam() when $default != null:
return $default(_that.type,_that.defaultValue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? type,  String? defaultValue)  $default,) {final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam():
return $default(_that.type,_that.defaultValue);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? type,  String? defaultValue)?  $default,) {final _that = this;
switch (_that) {
case _ConfigGcodeMacroParam() when $default != null:
return $default(_that.type,_that.defaultValue);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfigGcodeMacroParam with DiagnosticableTreeMixin implements ConfigGcodeMacroParam {
  const _ConfigGcodeMacroParam({this.type, this.defaultValue});
  factory _ConfigGcodeMacroParam.fromJson(Map<String, dynamic> json) => _$ConfigGcodeMacroParamFromJson(json);

@override final  String? type;
@override final  String? defaultValue;

/// Create a copy of ConfigGcodeMacroParam
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigGcodeMacroParamCopyWith<_ConfigGcodeMacroParam> get copyWith => __$ConfigGcodeMacroParamCopyWithImpl<_ConfigGcodeMacroParam>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigGcodeMacroParamToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ConfigGcodeMacroParam'))
    ..add(DiagnosticsProperty('type', type))..add(DiagnosticsProperty('defaultValue', defaultValue));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigGcodeMacroParam&&(identical(other.type, type) || other.type == type)&&(identical(other.defaultValue, defaultValue) || other.defaultValue == defaultValue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,defaultValue);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ConfigGcodeMacroParam(type: $type, defaultValue: $defaultValue)';
}


}

/// @nodoc
abstract mixin class _$ConfigGcodeMacroParamCopyWith<$Res> implements $ConfigGcodeMacroParamCopyWith<$Res> {
  factory _$ConfigGcodeMacroParamCopyWith(_ConfigGcodeMacroParam value, $Res Function(_ConfigGcodeMacroParam) _then) = __$ConfigGcodeMacroParamCopyWithImpl;
@override @useResult
$Res call({
 String? type, String? defaultValue
});




}
/// @nodoc
class __$ConfigGcodeMacroParamCopyWithImpl<$Res>
    implements _$ConfigGcodeMacroParamCopyWith<$Res> {
  __$ConfigGcodeMacroParamCopyWithImpl(this._self, this._then);

  final _ConfigGcodeMacroParam _self;
  final $Res Function(_ConfigGcodeMacroParam) _then;

/// Create a copy of ConfigGcodeMacroParam
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = freezed,Object? defaultValue = freezed,}) {
  return _then(_ConfigGcodeMacroParam(
type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,defaultValue: freezed == defaultValue ? _self.defaultValue : defaultValue // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
