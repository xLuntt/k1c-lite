// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HistoryParams {

 int get start;// Record number to start from (i.e. 10 would start at the 10th print)
 int get limit;// Maximum Number of prints to return (default: 50)
@UnixDateTimeConverter() DateTime? get since;// All jobs after this UNIX timestamp
@UnixDateTimeConverter() DateTime? get before;// All jobs before this UNIX timestamp
 SortKind get order;
/// Create a copy of HistoryParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryParamsCopyWith<HistoryParams> get copyWith => _$HistoryParamsCopyWithImpl<HistoryParams>(this as HistoryParams, _$identity);

  /// Serializes this HistoryParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryParams&&(identical(other.start, start) || other.start == start)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.since, since) || other.since == since)&&(identical(other.before, before) || other.before == before)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,limit,since,before,order);

@override
String toString() {
  return 'HistoryParams(start: $start, limit: $limit, since: $since, before: $before, order: $order)';
}


}

/// @nodoc
abstract mixin class $HistoryParamsCopyWith<$Res>  {
  factory $HistoryParamsCopyWith(HistoryParams value, $Res Function(HistoryParams) _then) = _$HistoryParamsCopyWithImpl;
@useResult
$Res call({
 int start, int limit,@UnixDateTimeConverter() DateTime? since,@UnixDateTimeConverter() DateTime? before, SortKind order
});




}
/// @nodoc
class _$HistoryParamsCopyWithImpl<$Res>
    implements $HistoryParamsCopyWith<$Res> {
  _$HistoryParamsCopyWithImpl(this._self, this._then);

  final HistoryParams _self;
  final $Res Function(HistoryParams) _then;

/// Create a copy of HistoryParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? limit = null,Object? since = freezed,Object? before = freezed,Object? order = null,}) {
  return _then(_self.copyWith(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as DateTime?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as SortKind,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryParams].
extension HistoryParamsPatterns on HistoryParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryParams value)  $default,){
final _that = this;
switch (_that) {
case _HistoryParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryParams value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int start,  int limit, @UnixDateTimeConverter()  DateTime? since, @UnixDateTimeConverter()  DateTime? before,  SortKind order)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryParams() when $default != null:
return $default(_that.start,_that.limit,_that.since,_that.before,_that.order);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int start,  int limit, @UnixDateTimeConverter()  DateTime? since, @UnixDateTimeConverter()  DateTime? before,  SortKind order)  $default,) {final _that = this;
switch (_that) {
case _HistoryParams():
return $default(_that.start,_that.limit,_that.since,_that.before,_that.order);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int start,  int limit, @UnixDateTimeConverter()  DateTime? since, @UnixDateTimeConverter()  DateTime? before,  SortKind order)?  $default,) {final _that = this;
switch (_that) {
case _HistoryParams() when $default != null:
return $default(_that.start,_that.limit,_that.since,_that.before,_that.order);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()
@StringIntegerConverter()
class _HistoryParams implements HistoryParams {
  const _HistoryParams({required this.start, required this.limit, @UnixDateTimeConverter() required this.since, @UnixDateTimeConverter() required this.before, required this.order});
  factory _HistoryParams.fromJson(Map<String, dynamic> json) => _$HistoryParamsFromJson(json);

@override final  int start;
// Record number to start from (i.e. 10 would start at the 10th print)
@override final  int limit;
// Maximum Number of prints to return (default: 50)
@override@UnixDateTimeConverter() final  DateTime? since;
// All jobs after this UNIX timestamp
@override@UnixDateTimeConverter() final  DateTime? before;
// All jobs before this UNIX timestamp
@override final  SortKind order;

/// Create a copy of HistoryParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryParamsCopyWith<_HistoryParams> get copyWith => __$HistoryParamsCopyWithImpl<_HistoryParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HistoryParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryParams&&(identical(other.start, start) || other.start == start)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.since, since) || other.since == since)&&(identical(other.before, before) || other.before == before)&&(identical(other.order, order) || other.order == order));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,start,limit,since,before,order);

@override
String toString() {
  return 'HistoryParams(start: $start, limit: $limit, since: $since, before: $before, order: $order)';
}


}

/// @nodoc
abstract mixin class _$HistoryParamsCopyWith<$Res> implements $HistoryParamsCopyWith<$Res> {
  factory _$HistoryParamsCopyWith(_HistoryParams value, $Res Function(_HistoryParams) _then) = __$HistoryParamsCopyWithImpl;
@override @useResult
$Res call({
 int start, int limit,@UnixDateTimeConverter() DateTime? since,@UnixDateTimeConverter() DateTime? before, SortKind order
});




}
/// @nodoc
class __$HistoryParamsCopyWithImpl<$Res>
    implements _$HistoryParamsCopyWith<$Res> {
  __$HistoryParamsCopyWithImpl(this._self, this._then);

  final _HistoryParams _self;
  final $Res Function(_HistoryParams) _then;

/// Create a copy of HistoryParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? limit = null,Object? since = freezed,Object? before = freezed,Object? order = null,}) {
  return _then(_HistoryParams(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,since: freezed == since ? _self.since : since // ignore: cast_nullable_to_non_nullable
as DateTime?,before: freezed == before ? _self.before : before // ignore: cast_nullable_to_non_nullable
as DateTime?,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as SortKind,
  ));
}


}

// dart format on
