// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pwm_tool.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PwmTool {

 String get name; double get value;
/// Create a copy of PwmTool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PwmToolCopyWith<PwmTool> get copyWith => _$PwmToolCopyWithImpl<PwmTool>(this as PwmTool, _$identity);

  /// Serializes this PwmTool to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PwmTool&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,value);

@override
String toString() {
  return 'PwmTool(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class $PwmToolCopyWith<$Res>  {
  factory $PwmToolCopyWith(PwmTool value, $Res Function(PwmTool) _then) = _$PwmToolCopyWithImpl;
@useResult
$Res call({
 String name, double value
});




}
/// @nodoc
class _$PwmToolCopyWithImpl<$Res>
    implements $PwmToolCopyWith<$Res> {
  _$PwmToolCopyWithImpl(this._self, this._then);

  final PwmTool _self;
  final $Res Function(PwmTool) _then;

/// Create a copy of PwmTool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? value = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [PwmTool].
extension PwmToolPatterns on PwmTool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PwmTool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PwmTool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PwmTool value)  $default,){
final _that = this;
switch (_that) {
case _PwmTool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PwmTool value)?  $default,){
final _that = this;
switch (_that) {
case _PwmTool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  double value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PwmTool() when $default != null:
return $default(_that.name,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  double value)  $default,) {final _that = this;
switch (_that) {
case _PwmTool():
return $default(_that.name,_that.value);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  double value)?  $default,) {final _that = this;
switch (_that) {
case _PwmTool() when $default != null:
return $default(_that.name,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _PwmTool extends PwmTool {
  const _PwmTool({required this.name, this.value = 0.0}): super._();
  factory _PwmTool.fromJson(Map<String, dynamic> json) => _$PwmToolFromJson(json);

@override final  String name;
@override@JsonKey() final  double value;

/// Create a copy of PwmTool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PwmToolCopyWith<_PwmTool> get copyWith => __$PwmToolCopyWithImpl<_PwmTool>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PwmToolToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PwmTool&&(identical(other.name, name) || other.name == name)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,value);

@override
String toString() {
  return 'PwmTool(name: $name, value: $value)';
}


}

/// @nodoc
abstract mixin class _$PwmToolCopyWith<$Res> implements $PwmToolCopyWith<$Res> {
  factory _$PwmToolCopyWith(_PwmTool value, $Res Function(_PwmTool) _then) = __$PwmToolCopyWithImpl;
@override @useResult
$Res call({
 String name, double value
});




}
/// @nodoc
class __$PwmToolCopyWithImpl<$Res>
    implements _$PwmToolCopyWith<$Res> {
  __$PwmToolCopyWithImpl(this._self, this._then);

  final _PwmTool _self;
  final $Res Function(_PwmTool) _then;

/// Create a copy of PwmTool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? value = null,}) {
  return _then(_PwmTool(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
