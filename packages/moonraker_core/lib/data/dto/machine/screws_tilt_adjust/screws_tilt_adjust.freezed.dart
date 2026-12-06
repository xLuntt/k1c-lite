// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'screws_tilt_adjust.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScrewsTiltAdjust {

 bool get error;@Double3PrecisionConverter() double? get maxDeviation;@JsonKey(fromJson: _parseResults, toJson: _deparseResults) List<ScrewTiltResult> get results;
/// Create a copy of ScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScrewsTiltAdjustCopyWith<ScrewsTiltAdjust> get copyWith => _$ScrewsTiltAdjustCopyWithImpl<ScrewsTiltAdjust>(this as ScrewsTiltAdjust, _$identity);

  /// Serializes this ScrewsTiltAdjust to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScrewsTiltAdjust&&(identical(other.error, error) || other.error == error)&&(identical(other.maxDeviation, maxDeviation) || other.maxDeviation == maxDeviation)&&const DeepCollectionEquality().equals(other.results, results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,maxDeviation,const DeepCollectionEquality().hash(results));

@override
String toString() {
  return 'ScrewsTiltAdjust(error: $error, maxDeviation: $maxDeviation, results: $results)';
}


}

/// @nodoc
abstract mixin class $ScrewsTiltAdjustCopyWith<$Res>  {
  factory $ScrewsTiltAdjustCopyWith(ScrewsTiltAdjust value, $Res Function(ScrewsTiltAdjust) _then) = _$ScrewsTiltAdjustCopyWithImpl;
@useResult
$Res call({
 bool error,@Double3PrecisionConverter() double? maxDeviation,@JsonKey(fromJson: _parseResults, toJson: _deparseResults) List<ScrewTiltResult> results
});




}
/// @nodoc
class _$ScrewsTiltAdjustCopyWithImpl<$Res>
    implements $ScrewsTiltAdjustCopyWith<$Res> {
  _$ScrewsTiltAdjustCopyWithImpl(this._self, this._then);

  final ScrewsTiltAdjust _self;
  final $Res Function(ScrewsTiltAdjust) _then;

/// Create a copy of ScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? error = null,Object? maxDeviation = freezed,Object? results = null,}) {
  return _then(_self.copyWith(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as bool,maxDeviation: freezed == maxDeviation ? _self.maxDeviation : maxDeviation // ignore: cast_nullable_to_non_nullable
as double?,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ScrewTiltResult>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScrewsTiltAdjust].
extension ScrewsTiltAdjustPatterns on ScrewsTiltAdjust {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScrewsTiltAdjust value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScrewsTiltAdjust() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScrewsTiltAdjust value)  $default,){
final _that = this;
switch (_that) {
case _ScrewsTiltAdjust():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScrewsTiltAdjust value)?  $default,){
final _that = this;
switch (_that) {
case _ScrewsTiltAdjust() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool error, @Double3PrecisionConverter()  double? maxDeviation, @JsonKey(fromJson: _parseResults, toJson: _deparseResults)  List<ScrewTiltResult> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScrewsTiltAdjust() when $default != null:
return $default(_that.error,_that.maxDeviation,_that.results);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool error, @Double3PrecisionConverter()  double? maxDeviation, @JsonKey(fromJson: _parseResults, toJson: _deparseResults)  List<ScrewTiltResult> results)  $default,) {final _that = this;
switch (_that) {
case _ScrewsTiltAdjust():
return $default(_that.error,_that.maxDeviation,_that.results);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool error, @Double3PrecisionConverter()  double? maxDeviation, @JsonKey(fromJson: _parseResults, toJson: _deparseResults)  List<ScrewTiltResult> results)?  $default,) {final _that = this;
switch (_that) {
case _ScrewsTiltAdjust() when $default != null:
return $default(_that.error,_that.maxDeviation,_that.results);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _ScrewsTiltAdjust implements ScrewsTiltAdjust {
  const _ScrewsTiltAdjust({this.error = false, @Double3PrecisionConverter() this.maxDeviation, @JsonKey(fromJson: _parseResults, toJson: _deparseResults) final  List<ScrewTiltResult> results = const []}): _results = results;
  factory _ScrewsTiltAdjust.fromJson(Map<String, dynamic> json) => _$ScrewsTiltAdjustFromJson(json);

@override@JsonKey() final  bool error;
@override@Double3PrecisionConverter() final  double? maxDeviation;
 final  List<ScrewTiltResult> _results;
@override@JsonKey(fromJson: _parseResults, toJson: _deparseResults) List<ScrewTiltResult> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of ScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScrewsTiltAdjustCopyWith<_ScrewsTiltAdjust> get copyWith => __$ScrewsTiltAdjustCopyWithImpl<_ScrewsTiltAdjust>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ScrewsTiltAdjustToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScrewsTiltAdjust&&(identical(other.error, error) || other.error == error)&&(identical(other.maxDeviation, maxDeviation) || other.maxDeviation == maxDeviation)&&const DeepCollectionEquality().equals(other._results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,maxDeviation,const DeepCollectionEquality().hash(_results));

@override
String toString() {
  return 'ScrewsTiltAdjust(error: $error, maxDeviation: $maxDeviation, results: $results)';
}


}

/// @nodoc
abstract mixin class _$ScrewsTiltAdjustCopyWith<$Res> implements $ScrewsTiltAdjustCopyWith<$Res> {
  factory _$ScrewsTiltAdjustCopyWith(_ScrewsTiltAdjust value, $Res Function(_ScrewsTiltAdjust) _then) = __$ScrewsTiltAdjustCopyWithImpl;
@override @useResult
$Res call({
 bool error,@Double3PrecisionConverter() double? maxDeviation,@JsonKey(fromJson: _parseResults, toJson: _deparseResults) List<ScrewTiltResult> results
});




}
/// @nodoc
class __$ScrewsTiltAdjustCopyWithImpl<$Res>
    implements _$ScrewsTiltAdjustCopyWith<$Res> {
  __$ScrewsTiltAdjustCopyWithImpl(this._self, this._then);

  final _ScrewsTiltAdjust _self;
  final $Res Function(_ScrewsTiltAdjust) _then;

/// Create a copy of ScrewsTiltAdjust
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? maxDeviation = freezed,Object? results = null,}) {
  return _then(_ScrewsTiltAdjust(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as bool,maxDeviation: freezed == maxDeviation ? _self.maxDeviation : maxDeviation // ignore: cast_nullable_to_non_nullable
as double?,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ScrewTiltResult>,
  ));
}


}

// dart format on
