// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_screw.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigScrew {

// NOTE THE INDEX is 1-based (1, 2, 3, ...)
 int get index; String get name; List<double> get position;@JsonKey(name: 'fine_adjust') List<double>? get finePosition;
/// Create a copy of ConfigScrew
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigScrewCopyWith<ConfigScrew> get copyWith => _$ConfigScrewCopyWithImpl<ConfigScrew>(this as ConfigScrew, _$identity);

  /// Serializes this ConfigScrew to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigScrew&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.position, position)&&const DeepCollectionEquality().equals(other.finePosition, finePosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,name,const DeepCollectionEquality().hash(position),const DeepCollectionEquality().hash(finePosition));

@override
String toString() {
  return 'ConfigScrew(index: $index, name: $name, position: $position, finePosition: $finePosition)';
}


}

/// @nodoc
abstract mixin class $ConfigScrewCopyWith<$Res>  {
  factory $ConfigScrewCopyWith(ConfigScrew value, $Res Function(ConfigScrew) _then) = _$ConfigScrewCopyWithImpl;
@useResult
$Res call({
 int index, String name, List<double> position,@JsonKey(name: 'fine_adjust') List<double>? finePosition
});




}
/// @nodoc
class _$ConfigScrewCopyWithImpl<$Res>
    implements $ConfigScrewCopyWith<$Res> {
  _$ConfigScrewCopyWithImpl(this._self, this._then);

  final ConfigScrew _self;
  final $Res Function(ConfigScrew) _then;

/// Create a copy of ConfigScrew
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? name = null,Object? position = null,Object? finePosition = freezed,}) {
  return _then(_self.copyWith(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as List<double>,finePosition: freezed == finePosition ? _self.finePosition : finePosition // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigScrew].
extension ConfigScrewPatterns on ConfigScrew {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigScrew value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigScrew() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigScrew value)  $default,){
final _that = this;
switch (_that) {
case _ConfigScrew():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigScrew value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigScrew() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  String name,  List<double> position, @JsonKey(name: 'fine_adjust')  List<double>? finePosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigScrew() when $default != null:
return $default(_that.index,_that.name,_that.position,_that.finePosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  String name,  List<double> position, @JsonKey(name: 'fine_adjust')  List<double>? finePosition)  $default,) {final _that = this;
switch (_that) {
case _ConfigScrew():
return $default(_that.index,_that.name,_that.position,_that.finePosition);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  String name,  List<double> position, @JsonKey(name: 'fine_adjust')  List<double>? finePosition)?  $default,) {final _that = this;
switch (_that) {
case _ConfigScrew() when $default != null:
return $default(_that.index,_that.name,_that.position,_that.finePosition);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
@StringDoubleConverter()
class _ConfigScrew extends ConfigScrew {
  const _ConfigScrew({required this.index, required this.name, required final  List<double> position, @JsonKey(name: 'fine_adjust') final  List<double>? finePosition}): _position = position,_finePosition = finePosition,super._();
  factory _ConfigScrew.fromJson(Map<String, dynamic> json) => _$ConfigScrewFromJson(json);

// NOTE THE INDEX is 1-based (1, 2, 3, ...)
@override final  int index;
@override final  String name;
 final  List<double> _position;
@override List<double> get position {
  if (_position is EqualUnmodifiableListView) return _position;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_position);
}

 final  List<double>? _finePosition;
@override@JsonKey(name: 'fine_adjust') List<double>? get finePosition {
  final value = _finePosition;
  if (value == null) return null;
  if (_finePosition is EqualUnmodifiableListView) return _finePosition;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ConfigScrew
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigScrewCopyWith<_ConfigScrew> get copyWith => __$ConfigScrewCopyWithImpl<_ConfigScrew>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigScrewToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigScrew&&(identical(other.index, index) || other.index == index)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other._position, _position)&&const DeepCollectionEquality().equals(other._finePosition, _finePosition));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,index,name,const DeepCollectionEquality().hash(_position),const DeepCollectionEquality().hash(_finePosition));

@override
String toString() {
  return 'ConfigScrew(index: $index, name: $name, position: $position, finePosition: $finePosition)';
}


}

/// @nodoc
abstract mixin class _$ConfigScrewCopyWith<$Res> implements $ConfigScrewCopyWith<$Res> {
  factory _$ConfigScrewCopyWith(_ConfigScrew value, $Res Function(_ConfigScrew) _then) = __$ConfigScrewCopyWithImpl;
@override @useResult
$Res call({
 int index, String name, List<double> position,@JsonKey(name: 'fine_adjust') List<double>? finePosition
});




}
/// @nodoc
class __$ConfigScrewCopyWithImpl<$Res>
    implements _$ConfigScrewCopyWith<$Res> {
  __$ConfigScrewCopyWithImpl(this._self, this._then);

  final _ConfigScrew _self;
  final $Res Function(_ConfigScrew) _then;

/// Create a copy of ConfigScrew
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? name = null,Object? position = null,Object? finePosition = freezed,}) {
  return _then(_ConfigScrew(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,position: null == position ? _self._position : position // ignore: cast_nullable_to_non_nullable
as List<double>,finePosition: freezed == finePosition ? _self._finePosition : finePosition // ignore: cast_nullable_to_non_nullable
as List<double>?,
  ));
}


}

// dart format on
