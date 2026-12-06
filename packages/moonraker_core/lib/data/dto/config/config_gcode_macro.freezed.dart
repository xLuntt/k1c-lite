// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_gcode_macro.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigGcodeMacro {

@JsonKey(name: 'name') String get macroName; String get gcode; String? get description;@JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false) Map<String, ConfigGcodeMacroParam> get params;
/// Create a copy of ConfigGcodeMacro
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigGcodeMacroCopyWith<ConfigGcodeMacro> get copyWith => _$ConfigGcodeMacroCopyWithImpl<ConfigGcodeMacro>(this as ConfigGcodeMacro, _$identity);

  /// Serializes this ConfigGcodeMacro to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigGcodeMacro&&(identical(other.macroName, macroName) || other.macroName == macroName)&&(identical(other.gcode, gcode) || other.gcode == gcode)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.params, params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,macroName,gcode,description,const DeepCollectionEquality().hash(params));

@override
String toString() {
  return 'ConfigGcodeMacro(macroName: $macroName, gcode: $gcode, description: $description, params: $params)';
}


}

/// @nodoc
abstract mixin class $ConfigGcodeMacroCopyWith<$Res>  {
  factory $ConfigGcodeMacroCopyWith(ConfigGcodeMacro value, $Res Function(ConfigGcodeMacro) _then) = _$ConfigGcodeMacroCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'name') String macroName, String gcode, String? description,@JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false) Map<String, ConfigGcodeMacroParam> params
});




}
/// @nodoc
class _$ConfigGcodeMacroCopyWithImpl<$Res>
    implements $ConfigGcodeMacroCopyWith<$Res> {
  _$ConfigGcodeMacroCopyWithImpl(this._self, this._then);

  final ConfigGcodeMacro _self;
  final $Res Function(ConfigGcodeMacro) _then;

/// Create a copy of ConfigGcodeMacro
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? macroName = null,Object? gcode = null,Object? description = freezed,Object? params = null,}) {
  return _then(_self.copyWith(
macroName: null == macroName ? _self.macroName : macroName // ignore: cast_nullable_to_non_nullable
as String,gcode: null == gcode ? _self.gcode : gcode // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self.params : params // ignore: cast_nullable_to_non_nullable
as Map<String, ConfigGcodeMacroParam>,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigGcodeMacro].
extension ConfigGcodeMacroPatterns on ConfigGcodeMacro {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigGcodeMacro value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigGcodeMacro() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigGcodeMacro value)  $default,){
final _that = this;
switch (_that) {
case _ConfigGcodeMacro():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigGcodeMacro value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigGcodeMacro() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String macroName,  String gcode,  String? description, @JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false)  Map<String, ConfigGcodeMacroParam> params)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigGcodeMacro() when $default != null:
return $default(_that.macroName,_that.gcode,_that.description,_that.params);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'name')  String macroName,  String gcode,  String? description, @JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false)  Map<String, ConfigGcodeMacroParam> params)  $default,) {final _that = this;
switch (_that) {
case _ConfigGcodeMacro():
return $default(_that.macroName,_that.gcode,_that.description,_that.params);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'name')  String macroName,  String gcode,  String? description, @JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false)  Map<String, ConfigGcodeMacroParam> params)?  $default,) {final _that = this;
switch (_that) {
case _ConfigGcodeMacro() when $default != null:
return $default(_that.macroName,_that.gcode,_that.description,_that.params);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ConfigGcodeMacro implements ConfigGcodeMacro {
  const _ConfigGcodeMacro({@JsonKey(name: 'name') required this.macroName, required this.gcode, this.description, @JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false) final  Map<String, ConfigGcodeMacroParam> params = const {}}): _params = params;
  factory _ConfigGcodeMacro.fromJson(Map<String, dynamic> json) => _$ConfigGcodeMacroFromJson(json);

@override@JsonKey(name: 'name') final  String macroName;
@override final  String gcode;
@override final  String? description;
 final  Map<String, ConfigGcodeMacroParam> _params;
@override@JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false) Map<String, ConfigGcodeMacroParam> get params {
  if (_params is EqualUnmodifiableMapView) return _params;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_params);
}


/// Create a copy of ConfigGcodeMacro
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigGcodeMacroCopyWith<_ConfigGcodeMacro> get copyWith => __$ConfigGcodeMacroCopyWithImpl<_ConfigGcodeMacro>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigGcodeMacroToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigGcodeMacro&&(identical(other.macroName, macroName) || other.macroName == macroName)&&(identical(other.gcode, gcode) || other.gcode == gcode)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._params, _params));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,macroName,gcode,description,const DeepCollectionEquality().hash(_params));

@override
String toString() {
  return 'ConfigGcodeMacro(macroName: $macroName, gcode: $gcode, description: $description, params: $params)';
}


}

/// @nodoc
abstract mixin class _$ConfigGcodeMacroCopyWith<$Res> implements $ConfigGcodeMacroCopyWith<$Res> {
  factory _$ConfigGcodeMacroCopyWith(_ConfigGcodeMacro value, $Res Function(_ConfigGcodeMacro) _then) = __$ConfigGcodeMacroCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'name') String macroName, String gcode, String? description,@JsonKey(readValue: _readValue, fromJson: _parseParams, includeToJson: false) Map<String, ConfigGcodeMacroParam> params
});




}
/// @nodoc
class __$ConfigGcodeMacroCopyWithImpl<$Res>
    implements _$ConfigGcodeMacroCopyWith<$Res> {
  __$ConfigGcodeMacroCopyWithImpl(this._self, this._then);

  final _ConfigGcodeMacro _self;
  final $Res Function(_ConfigGcodeMacro) _then;

/// Create a copy of ConfigGcodeMacro
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? macroName = null,Object? gcode = null,Object? description = freezed,Object? params = null,}) {
  return _then(_ConfigGcodeMacro(
macroName: null == macroName ? _self.macroName : macroName // ignore: cast_nullable_to_non_nullable
as String,gcode: null == gcode ? _self.gcode : gcode // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,params: null == params ? _self._params : params // ignore: cast_nullable_to_non_nullable
as Map<String, ConfigGcodeMacroParam>,
  ));
}


}

// dart format on
