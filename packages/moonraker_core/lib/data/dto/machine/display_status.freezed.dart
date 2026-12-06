// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisplayStatus {

 double get progress; String? get message;
/// Create a copy of DisplayStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayStatusCopyWith<DisplayStatus> get copyWith => _$DisplayStatusCopyWithImpl<DisplayStatus>(this as DisplayStatus, _$identity);

  /// Serializes this DisplayStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayStatus&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,progress,message);

@override
String toString() {
  return 'DisplayStatus(progress: $progress, message: $message)';
}


}

/// @nodoc
abstract mixin class $DisplayStatusCopyWith<$Res>  {
  factory $DisplayStatusCopyWith(DisplayStatus value, $Res Function(DisplayStatus) _then) = _$DisplayStatusCopyWithImpl;
@useResult
$Res call({
 double progress, String? message
});




}
/// @nodoc
class _$DisplayStatusCopyWithImpl<$Res>
    implements $DisplayStatusCopyWith<$Res> {
  _$DisplayStatusCopyWithImpl(this._self, this._then);

  final DisplayStatus _self;
  final $Res Function(DisplayStatus) _then;

/// Create a copy of DisplayStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progress = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplayStatus].
extension DisplayStatusPatterns on DisplayStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplayStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplayStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplayStatus value)  $default,){
final _that = this;
switch (_that) {
case _DisplayStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplayStatus value)?  $default,){
final _that = this;
switch (_that) {
case _DisplayStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double progress,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplayStatus() when $default != null:
return $default(_that.progress,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double progress,  String? message)  $default,) {final _that = this;
switch (_that) {
case _DisplayStatus():
return $default(_that.progress,_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double progress,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _DisplayStatus() when $default != null:
return $default(_that.progress,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringDoubleConverter()
class _DisplayStatus implements DisplayStatus {
  const _DisplayStatus({this.progress = 0, this.message});
  factory _DisplayStatus.fromJson(Map<String, dynamic> json) => _$DisplayStatusFromJson(json);

@override@JsonKey() final  double progress;
@override final  String? message;

/// Create a copy of DisplayStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayStatusCopyWith<_DisplayStatus> get copyWith => __$DisplayStatusCopyWithImpl<_DisplayStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisplayStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayStatus&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,progress,message);

@override
String toString() {
  return 'DisplayStatus(progress: $progress, message: $message)';
}


}

/// @nodoc
abstract mixin class _$DisplayStatusCopyWith<$Res> implements $DisplayStatusCopyWith<$Res> {
  factory _$DisplayStatusCopyWith(_DisplayStatus value, $Res Function(_DisplayStatus) _then) = __$DisplayStatusCopyWithImpl;
@override @useResult
$Res call({
 double progress, String? message
});




}
/// @nodoc
class __$DisplayStatusCopyWithImpl<$Res>
    implements _$DisplayStatusCopyWith<$Res> {
  __$DisplayStatusCopyWithImpl(this._self, this._then);

  final _DisplayStatus _self;
  final $Res Function(_DisplayStatus) _then;

/// Create a copy of DisplayStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progress = null,Object? message = freezed,}) {
  return _then(_DisplayStatus(
progress: null == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as double,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
