// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gcode_macro.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GcodeMacro {

 String get name;@JsonKey(readValue: readVars) Map<String, dynamic> get vars;
/// Create a copy of GcodeMacro
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GcodeMacroCopyWith<GcodeMacro> get copyWith => _$GcodeMacroCopyWithImpl<GcodeMacro>(this as GcodeMacro, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GcodeMacro&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.vars, vars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(vars));

@override
String toString() {
  return 'GcodeMacro(name: $name, vars: $vars)';
}


}

/// @nodoc
abstract mixin class $GcodeMacroCopyWith<$Res>  {
  factory $GcodeMacroCopyWith(GcodeMacro value, $Res Function(GcodeMacro) _then) = _$GcodeMacroCopyWithImpl;
@useResult
$Res call({
 String name,@JsonKey(readValue: readVars) Map<String, dynamic> vars
});




}
/// @nodoc
class _$GcodeMacroCopyWithImpl<$Res>
    implements $GcodeMacroCopyWith<$Res> {
  _$GcodeMacroCopyWithImpl(this._self, this._then);

  final GcodeMacro _self;
  final $Res Function(GcodeMacro) _then;

/// Create a copy of GcodeMacro
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? vars = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,vars: null == vars ? _self.vars : vars // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [GcodeMacro].
extension GcodeMacroPatterns on GcodeMacro {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GcodeMacro value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GcodeMacro() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GcodeMacro value)  $default,){
final _that = this;
switch (_that) {
case _GcodeMacro():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GcodeMacro value)?  $default,){
final _that = this;
switch (_that) {
case _GcodeMacro() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name, @JsonKey(readValue: readVars)  Map<String, dynamic> vars)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GcodeMacro() when $default != null:
return $default(_that.name,_that.vars);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name, @JsonKey(readValue: readVars)  Map<String, dynamic> vars)  $default,) {final _that = this;
switch (_that) {
case _GcodeMacro():
return $default(_that.name,_that.vars);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name, @JsonKey(readValue: readVars)  Map<String, dynamic> vars)?  $default,) {final _that = this;
switch (_that) {
case _GcodeMacro() when $default != null:
return $default(_that.name,_that.vars);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createToJson: false)

class _GcodeMacro extends GcodeMacro {
  const _GcodeMacro({required this.name, @JsonKey(readValue: readVars) final  Map<String, dynamic> vars = const {}}): _vars = vars,super._();
  factory _GcodeMacro.fromJson(Map<String, dynamic> json) => _$GcodeMacroFromJson(json);

@override final  String name;
 final  Map<String, dynamic> _vars;
@override@JsonKey(readValue: readVars) Map<String, dynamic> get vars {
  if (_vars is EqualUnmodifiableMapView) return _vars;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_vars);
}


/// Create a copy of GcodeMacro
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GcodeMacroCopyWith<_GcodeMacro> get copyWith => __$GcodeMacroCopyWithImpl<_GcodeMacro>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GcodeMacro&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._vars, _vars));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_vars));

@override
String toString() {
  return 'GcodeMacro(name: $name, vars: $vars)';
}


}

/// @nodoc
abstract mixin class _$GcodeMacroCopyWith<$Res> implements $GcodeMacroCopyWith<$Res> {
  factory _$GcodeMacroCopyWith(_GcodeMacro value, $Res Function(_GcodeMacro) _then) = __$GcodeMacroCopyWithImpl;
@override @useResult
$Res call({
 String name,@JsonKey(readValue: readVars) Map<String, dynamic> vars
});




}
/// @nodoc
class __$GcodeMacroCopyWithImpl<$Res>
    implements _$GcodeMacroCopyWith<$Res> {
  __$GcodeMacroCopyWithImpl(this._self, this._then);

  final _GcodeMacro _self;
  final $Res Function(_GcodeMacro) _then;

/// Create a copy of GcodeMacro
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? vars = null,}) {
  return _then(_GcodeMacro(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,vars: null == vars ? _self._vars : vars // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
