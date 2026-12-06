// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'firmware_retraction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FirmwareRetraction {

 double get retractLength; double get retractSpeed; double get unretractExtraLength; double get unretractSpeed;
/// Create a copy of FirmwareRetraction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FirmwareRetractionCopyWith<FirmwareRetraction> get copyWith => _$FirmwareRetractionCopyWithImpl<FirmwareRetraction>(this as FirmwareRetraction, _$identity);

  /// Serializes this FirmwareRetraction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FirmwareRetraction&&(identical(other.retractLength, retractLength) || other.retractLength == retractLength)&&(identical(other.retractSpeed, retractSpeed) || other.retractSpeed == retractSpeed)&&(identical(other.unretractExtraLength, unretractExtraLength) || other.unretractExtraLength == unretractExtraLength)&&(identical(other.unretractSpeed, unretractSpeed) || other.unretractSpeed == unretractSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,retractLength,retractSpeed,unretractExtraLength,unretractSpeed);

@override
String toString() {
  return 'FirmwareRetraction(retractLength: $retractLength, retractSpeed: $retractSpeed, unretractExtraLength: $unretractExtraLength, unretractSpeed: $unretractSpeed)';
}


}

/// @nodoc
abstract mixin class $FirmwareRetractionCopyWith<$Res>  {
  factory $FirmwareRetractionCopyWith(FirmwareRetraction value, $Res Function(FirmwareRetraction) _then) = _$FirmwareRetractionCopyWithImpl;
@useResult
$Res call({
 double retractLength, double retractSpeed, double unretractExtraLength, double unretractSpeed
});




}
/// @nodoc
class _$FirmwareRetractionCopyWithImpl<$Res>
    implements $FirmwareRetractionCopyWith<$Res> {
  _$FirmwareRetractionCopyWithImpl(this._self, this._then);

  final FirmwareRetraction _self;
  final $Res Function(FirmwareRetraction) _then;

/// Create a copy of FirmwareRetraction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? retractLength = null,Object? retractSpeed = null,Object? unretractExtraLength = null,Object? unretractSpeed = null,}) {
  return _then(_self.copyWith(
retractLength: null == retractLength ? _self.retractLength : retractLength // ignore: cast_nullable_to_non_nullable
as double,retractSpeed: null == retractSpeed ? _self.retractSpeed : retractSpeed // ignore: cast_nullable_to_non_nullable
as double,unretractExtraLength: null == unretractExtraLength ? _self.unretractExtraLength : unretractExtraLength // ignore: cast_nullable_to_non_nullable
as double,unretractSpeed: null == unretractSpeed ? _self.unretractSpeed : unretractSpeed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FirmwareRetraction].
extension FirmwareRetractionPatterns on FirmwareRetraction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FirmwareRetraction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FirmwareRetraction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FirmwareRetraction value)  $default,){
final _that = this;
switch (_that) {
case _FirmwareRetraction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FirmwareRetraction value)?  $default,){
final _that = this;
switch (_that) {
case _FirmwareRetraction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double retractLength,  double retractSpeed,  double unretractExtraLength,  double unretractSpeed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FirmwareRetraction() when $default != null:
return $default(_that.retractLength,_that.retractSpeed,_that.unretractExtraLength,_that.unretractSpeed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double retractLength,  double retractSpeed,  double unretractExtraLength,  double unretractSpeed)  $default,) {final _that = this;
switch (_that) {
case _FirmwareRetraction():
return $default(_that.retractLength,_that.retractSpeed,_that.unretractExtraLength,_that.unretractSpeed);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double retractLength,  double retractSpeed,  double unretractExtraLength,  double unretractSpeed)?  $default,) {final _that = this;
switch (_that) {
case _FirmwareRetraction() when $default != null:
return $default(_that.retractLength,_that.retractSpeed,_that.unretractExtraLength,_that.unretractSpeed);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _FirmwareRetraction implements FirmwareRetraction {
  const _FirmwareRetraction({required this.retractLength, required this.retractSpeed, required this.unretractExtraLength, required this.unretractSpeed});
  factory _FirmwareRetraction.fromJson(Map<String, dynamic> json) => _$FirmwareRetractionFromJson(json);

@override final  double retractLength;
@override final  double retractSpeed;
@override final  double unretractExtraLength;
@override final  double unretractSpeed;

/// Create a copy of FirmwareRetraction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FirmwareRetractionCopyWith<_FirmwareRetraction> get copyWith => __$FirmwareRetractionCopyWithImpl<_FirmwareRetraction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FirmwareRetractionToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FirmwareRetraction&&(identical(other.retractLength, retractLength) || other.retractLength == retractLength)&&(identical(other.retractSpeed, retractSpeed) || other.retractSpeed == retractSpeed)&&(identical(other.unretractExtraLength, unretractExtraLength) || other.unretractExtraLength == unretractExtraLength)&&(identical(other.unretractSpeed, unretractSpeed) || other.unretractSpeed == unretractSpeed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,retractLength,retractSpeed,unretractExtraLength,unretractSpeed);

@override
String toString() {
  return 'FirmwareRetraction(retractLength: $retractLength, retractSpeed: $retractSpeed, unretractExtraLength: $unretractExtraLength, unretractSpeed: $unretractSpeed)';
}


}

/// @nodoc
abstract mixin class _$FirmwareRetractionCopyWith<$Res> implements $FirmwareRetractionCopyWith<$Res> {
  factory _$FirmwareRetractionCopyWith(_FirmwareRetraction value, $Res Function(_FirmwareRetraction) _then) = __$FirmwareRetractionCopyWithImpl;
@override @useResult
$Res call({
 double retractLength, double retractSpeed, double unretractExtraLength, double unretractSpeed
});




}
/// @nodoc
class __$FirmwareRetractionCopyWithImpl<$Res>
    implements _$FirmwareRetractionCopyWith<$Res> {
  __$FirmwareRetractionCopyWithImpl(this._self, this._then);

  final _FirmwareRetraction _self;
  final $Res Function(_FirmwareRetraction) _then;

/// Create a copy of FirmwareRetraction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? retractLength = null,Object? retractSpeed = null,Object? unretractExtraLength = null,Object? unretractSpeed = null,}) {
  return _then(_FirmwareRetraction(
retractLength: null == retractLength ? _self.retractLength : retractLength // ignore: cast_nullable_to_non_nullable
as double,retractSpeed: null == retractSpeed ? _self.retractSpeed : retractSpeed // ignore: cast_nullable_to_non_nullable
as double,unretractExtraLength: null == unretractExtraLength ? _self.unretractExtraLength : unretractExtraLength // ignore: cast_nullable_to_non_nullable
as double,unretractSpeed: null == unretractSpeed ? _self.unretractSpeed : unretractSpeed // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
