// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_printer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigPrinter {

 String get kinematics;// maxVelocity/maxAccel/maxAccelToDecel are not used anywhere in MR (the UI reads the
// runtime toolhead values instead of the static config).
 double? get maxVelocity; double? get maxAccel;@JsonKey(readValue: _calculateMaxAccelToDecel) double? get maxAccelToDecel; double get squareCornerVelocity;
/// Create a copy of ConfigPrinter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigPrinterCopyWith<ConfigPrinter> get copyWith => _$ConfigPrinterCopyWithImpl<ConfigPrinter>(this as ConfigPrinter, _$identity);

  /// Serializes this ConfigPrinter to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigPrinter&&(identical(other.kinematics, kinematics) || other.kinematics == kinematics)&&(identical(other.maxVelocity, maxVelocity) || other.maxVelocity == maxVelocity)&&(identical(other.maxAccel, maxAccel) || other.maxAccel == maxAccel)&&(identical(other.maxAccelToDecel, maxAccelToDecel) || other.maxAccelToDecel == maxAccelToDecel)&&(identical(other.squareCornerVelocity, squareCornerVelocity) || other.squareCornerVelocity == squareCornerVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kinematics,maxVelocity,maxAccel,maxAccelToDecel,squareCornerVelocity);

@override
String toString() {
  return 'ConfigPrinter(kinematics: $kinematics, maxVelocity: $maxVelocity, maxAccel: $maxAccel, maxAccelToDecel: $maxAccelToDecel, squareCornerVelocity: $squareCornerVelocity)';
}


}

/// @nodoc
abstract mixin class $ConfigPrinterCopyWith<$Res>  {
  factory $ConfigPrinterCopyWith(ConfigPrinter value, $Res Function(ConfigPrinter) _then) = _$ConfigPrinterCopyWithImpl;
@useResult
$Res call({
 String kinematics, double? maxVelocity, double? maxAccel,@JsonKey(readValue: _calculateMaxAccelToDecel) double? maxAccelToDecel, double squareCornerVelocity
});




}
/// @nodoc
class _$ConfigPrinterCopyWithImpl<$Res>
    implements $ConfigPrinterCopyWith<$Res> {
  _$ConfigPrinterCopyWithImpl(this._self, this._then);

  final ConfigPrinter _self;
  final $Res Function(ConfigPrinter) _then;

/// Create a copy of ConfigPrinter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kinematics = null,Object? maxVelocity = freezed,Object? maxAccel = freezed,Object? maxAccelToDecel = freezed,Object? squareCornerVelocity = null,}) {
  return _then(_self.copyWith(
kinematics: null == kinematics ? _self.kinematics : kinematics // ignore: cast_nullable_to_non_nullable
as String,maxVelocity: freezed == maxVelocity ? _self.maxVelocity : maxVelocity // ignore: cast_nullable_to_non_nullable
as double?,maxAccel: freezed == maxAccel ? _self.maxAccel : maxAccel // ignore: cast_nullable_to_non_nullable
as double?,maxAccelToDecel: freezed == maxAccelToDecel ? _self.maxAccelToDecel : maxAccelToDecel // ignore: cast_nullable_to_non_nullable
as double?,squareCornerVelocity: null == squareCornerVelocity ? _self.squareCornerVelocity : squareCornerVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ConfigPrinter].
extension ConfigPrinterPatterns on ConfigPrinter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigPrinter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigPrinter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigPrinter value)  $default,){
final _that = this;
switch (_that) {
case _ConfigPrinter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigPrinter value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigPrinter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kinematics,  double? maxVelocity,  double? maxAccel, @JsonKey(readValue: _calculateMaxAccelToDecel)  double? maxAccelToDecel,  double squareCornerVelocity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigPrinter() when $default != null:
return $default(_that.kinematics,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kinematics,  double? maxVelocity,  double? maxAccel, @JsonKey(readValue: _calculateMaxAccelToDecel)  double? maxAccelToDecel,  double squareCornerVelocity)  $default,) {final _that = this;
switch (_that) {
case _ConfigPrinter():
return $default(_that.kinematics,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kinematics,  double? maxVelocity,  double? maxAccel, @JsonKey(readValue: _calculateMaxAccelToDecel)  double? maxAccelToDecel,  double squareCornerVelocity)?  $default,) {final _that = this;
switch (_that) {
case _ConfigPrinter() when $default != null:
return $default(_that.kinematics,_that.maxVelocity,_that.maxAccel,_that.maxAccelToDecel,_that.squareCornerVelocity);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _ConfigPrinter implements ConfigPrinter {
  const _ConfigPrinter({required this.kinematics, this.maxVelocity, this.maxAccel, @JsonKey(readValue: _calculateMaxAccelToDecel) this.maxAccelToDecel, this.squareCornerVelocity = 5});
  factory _ConfigPrinter.fromJson(Map<String, dynamic> json) => _$ConfigPrinterFromJson(json);

@override final  String kinematics;
// maxVelocity/maxAccel/maxAccelToDecel are not used anywhere in MR (the UI reads the
// runtime toolhead values instead of the static config).
@override final  double? maxVelocity;
@override final  double? maxAccel;
@override@JsonKey(readValue: _calculateMaxAccelToDecel) final  double? maxAccelToDecel;
@override@JsonKey() final  double squareCornerVelocity;

/// Create a copy of ConfigPrinter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigPrinterCopyWith<_ConfigPrinter> get copyWith => __$ConfigPrinterCopyWithImpl<_ConfigPrinter>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConfigPrinterToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigPrinter&&(identical(other.kinematics, kinematics) || other.kinematics == kinematics)&&(identical(other.maxVelocity, maxVelocity) || other.maxVelocity == maxVelocity)&&(identical(other.maxAccel, maxAccel) || other.maxAccel == maxAccel)&&(identical(other.maxAccelToDecel, maxAccelToDecel) || other.maxAccelToDecel == maxAccelToDecel)&&(identical(other.squareCornerVelocity, squareCornerVelocity) || other.squareCornerVelocity == squareCornerVelocity));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,kinematics,maxVelocity,maxAccel,maxAccelToDecel,squareCornerVelocity);

@override
String toString() {
  return 'ConfigPrinter(kinematics: $kinematics, maxVelocity: $maxVelocity, maxAccel: $maxAccel, maxAccelToDecel: $maxAccelToDecel, squareCornerVelocity: $squareCornerVelocity)';
}


}

/// @nodoc
abstract mixin class _$ConfigPrinterCopyWith<$Res> implements $ConfigPrinterCopyWith<$Res> {
  factory _$ConfigPrinterCopyWith(_ConfigPrinter value, $Res Function(_ConfigPrinter) _then) = __$ConfigPrinterCopyWithImpl;
@override @useResult
$Res call({
 String kinematics, double? maxVelocity, double? maxAccel,@JsonKey(readValue: _calculateMaxAccelToDecel) double? maxAccelToDecel, double squareCornerVelocity
});




}
/// @nodoc
class __$ConfigPrinterCopyWithImpl<$Res>
    implements _$ConfigPrinterCopyWith<$Res> {
  __$ConfigPrinterCopyWithImpl(this._self, this._then);

  final _ConfigPrinter _self;
  final $Res Function(_ConfigPrinter) _then;

/// Create a copy of ConfigPrinter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kinematics = null,Object? maxVelocity = freezed,Object? maxAccel = freezed,Object? maxAccelToDecel = freezed,Object? squareCornerVelocity = null,}) {
  return _then(_ConfigPrinter(
kinematics: null == kinematics ? _self.kinematics : kinematics // ignore: cast_nullable_to_non_nullable
as String,maxVelocity: freezed == maxVelocity ? _self.maxVelocity : maxVelocity // ignore: cast_nullable_to_non_nullable
as double?,maxAccel: freezed == maxAccel ? _self.maxAccel : maxAccel // ignore: cast_nullable_to_non_nullable
as double?,maxAccelToDecel: freezed == maxAccelToDecel ? _self.maxAccelToDecel : maxAccelToDecel // ignore: cast_nullable_to_non_nullable
as double?,squareCornerVelocity: null == squareCornerVelocity ? _self.squareCornerVelocity : squareCornerVelocity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
