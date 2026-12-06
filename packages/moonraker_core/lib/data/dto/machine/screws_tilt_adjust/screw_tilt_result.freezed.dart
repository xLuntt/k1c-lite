// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'screw_tilt_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScrewTiltResult implements DiagnosticableTreeMixin {

 String get screw;@Double4PrecisionConverter() double get z; String get sign;// Returns the screw adjustment in HH:MM format
 String get adjust;// Is it the screw of which the adjustments are based on
 bool get isBase;
/// Create a copy of ScrewTiltResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScrewTiltResultCopyWith<ScrewTiltResult> get copyWith => _$ScrewTiltResultCopyWithImpl<ScrewTiltResult>(this as ScrewTiltResult, _$identity);

  /// Serializes this ScrewTiltResult to a JSON map.
  Map<String, dynamic> toJson();

@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScrewTiltResult'))
    ..add(DiagnosticsProperty('screw', screw))..add(DiagnosticsProperty('z', z))..add(DiagnosticsProperty('sign', sign))..add(DiagnosticsProperty('adjust', adjust))..add(DiagnosticsProperty('isBase', isBase));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScrewTiltResult&&(identical(other.screw, screw) || other.screw == screw)&&(identical(other.z, z) || other.z == z)&&(identical(other.sign, sign) || other.sign == sign)&&(identical(other.adjust, adjust) || other.adjust == adjust)&&(identical(other.isBase, isBase) || other.isBase == isBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,screw,z,sign,adjust,isBase);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScrewTiltResult(screw: $screw, z: $z, sign: $sign, adjust: $adjust, isBase: $isBase)';
}


}

/// @nodoc
abstract mixin class $ScrewTiltResultCopyWith<$Res>  {
  factory $ScrewTiltResultCopyWith(ScrewTiltResult value, $Res Function(ScrewTiltResult) _then) = _$ScrewTiltResultCopyWithImpl;
@useResult
$Res call({
 String screw,@Double4PrecisionConverter() double z, String sign, String adjust, bool isBase
});




}
/// @nodoc
class _$ScrewTiltResultCopyWithImpl<$Res>
    implements $ScrewTiltResultCopyWith<$Res> {
  _$ScrewTiltResultCopyWithImpl(this._self, this._then);

  final ScrewTiltResult _self;
  final $Res Function(ScrewTiltResult) _then;

/// Create a copy of ScrewTiltResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? screw = null,Object? z = null,Object? sign = null,Object? adjust = null,Object? isBase = null,}) {
  return _then(_self.copyWith(
screw: null == screw ? _self.screw : screw // ignore: cast_nullable_to_non_nullable
as String,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,sign: null == sign ? _self.sign : sign // ignore: cast_nullable_to_non_nullable
as String,adjust: null == adjust ? _self.adjust : adjust // ignore: cast_nullable_to_non_nullable
as String,isBase: null == isBase ? _self.isBase : isBase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ScrewTiltResult].
extension ScrewTiltResultPatterns on ScrewTiltResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScrewTiltResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScrewTiltResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScrewTiltResult value)  $default,){
final _that = this;
switch (_that) {
case _ScrewTiltResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScrewTiltResult value)?  $default,){
final _that = this;
switch (_that) {
case _ScrewTiltResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String screw, @Double4PrecisionConverter()  double z,  String sign,  String adjust,  bool isBase)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScrewTiltResult() when $default != null:
return $default(_that.screw,_that.z,_that.sign,_that.adjust,_that.isBase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String screw, @Double4PrecisionConverter()  double z,  String sign,  String adjust,  bool isBase)  $default,) {final _that = this;
switch (_that) {
case _ScrewTiltResult():
return $default(_that.screw,_that.z,_that.sign,_that.adjust,_that.isBase);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String screw, @Double4PrecisionConverter()  double z,  String sign,  String adjust,  bool isBase)?  $default,) {final _that = this;
switch (_that) {
case _ScrewTiltResult() when $default != null:
return $default(_that.screw,_that.z,_that.sign,_that.adjust,_that.isBase);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ScrewTiltResult extends ScrewTiltResult with DiagnosticableTreeMixin {
  const _ScrewTiltResult({required this.screw, @Double4PrecisionConverter() required this.z, required this.sign, required this.adjust, this.isBase = false}): super._();
  factory _ScrewTiltResult.fromJson(Map<String, dynamic> json) => _$ScrewTiltResultFromJson(json);

@override final  String screw;
@override@Double4PrecisionConverter() final  double z;
@override final  String sign;
// Returns the screw adjustment in HH:MM format
@override final  String adjust;
// Is it the screw of which the adjustments are based on
@override@JsonKey() final  bool isBase;

/// Create a copy of ScrewTiltResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScrewTiltResultCopyWith<_ScrewTiltResult> get copyWith => __$ScrewTiltResultCopyWithImpl<_ScrewTiltResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScrewTiltResultToJson(this, );
}
@override
void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  properties
    ..add(DiagnosticsProperty('type', 'ScrewTiltResult'))
    ..add(DiagnosticsProperty('screw', screw))..add(DiagnosticsProperty('z', z))..add(DiagnosticsProperty('sign', sign))..add(DiagnosticsProperty('adjust', adjust))..add(DiagnosticsProperty('isBase', isBase));
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScrewTiltResult&&(identical(other.screw, screw) || other.screw == screw)&&(identical(other.z, z) || other.z == z)&&(identical(other.sign, sign) || other.sign == sign)&&(identical(other.adjust, adjust) || other.adjust == adjust)&&(identical(other.isBase, isBase) || other.isBase == isBase));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,screw,z,sign,adjust,isBase);

@override
String toString({ DiagnosticLevel minLevel = DiagnosticLevel.info }) {
  return 'ScrewTiltResult(screw: $screw, z: $z, sign: $sign, adjust: $adjust, isBase: $isBase)';
}


}

/// @nodoc
abstract mixin class _$ScrewTiltResultCopyWith<$Res> implements $ScrewTiltResultCopyWith<$Res> {
  factory _$ScrewTiltResultCopyWith(_ScrewTiltResult value, $Res Function(_ScrewTiltResult) _then) = __$ScrewTiltResultCopyWithImpl;
@override @useResult
$Res call({
 String screw,@Double4PrecisionConverter() double z, String sign, String adjust, bool isBase
});




}
/// @nodoc
class __$ScrewTiltResultCopyWithImpl<$Res>
    implements _$ScrewTiltResultCopyWith<$Res> {
  __$ScrewTiltResultCopyWithImpl(this._self, this._then);

  final _ScrewTiltResult _self;
  final $Res Function(_ScrewTiltResult) _then;

/// Create a copy of ScrewTiltResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? screw = null,Object? z = null,Object? sign = null,Object? adjust = null,Object? isBase = null,}) {
  return _then(_ScrewTiltResult(
screw: null == screw ? _self.screw : screw // ignore: cast_nullable_to_non_nullable
as String,z: null == z ? _self.z : z // ignore: cast_nullable_to_non_nullable
as double,sign: null == sign ? _self.sign : sign // ignore: cast_nullable_to_non_nullable
as String,adjust: null == adjust ? _self.adjust : adjust // ignore: cast_nullable_to_non_nullable
as String,isBase: null == isBase ? _self.isBase : isBase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
