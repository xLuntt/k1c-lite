// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_queue_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JobQueueStatus {

 List<JobQueueEntry> get queuedJobs; QueueState get queueState;
/// Create a copy of JobQueueStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobQueueStatusCopyWith<JobQueueStatus> get copyWith => _$JobQueueStatusCopyWithImpl<JobQueueStatus>(this as JobQueueStatus, _$identity);

  /// Serializes this JobQueueStatus to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobQueueStatus&&const DeepCollectionEquality().equals(other.queuedJobs, queuedJobs)&&(identical(other.queueState, queueState) || other.queueState == queueState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(queuedJobs),queueState);

@override
String toString() {
  return 'JobQueueStatus(queuedJobs: $queuedJobs, queueState: $queueState)';
}


}

/// @nodoc
abstract mixin class $JobQueueStatusCopyWith<$Res>  {
  factory $JobQueueStatusCopyWith(JobQueueStatus value, $Res Function(JobQueueStatus) _then) = _$JobQueueStatusCopyWithImpl;
@useResult
$Res call({
 List<JobQueueEntry> queuedJobs, QueueState queueState
});




}
/// @nodoc
class _$JobQueueStatusCopyWithImpl<$Res>
    implements $JobQueueStatusCopyWith<$Res> {
  _$JobQueueStatusCopyWithImpl(this._self, this._then);

  final JobQueueStatus _self;
  final $Res Function(JobQueueStatus) _then;

/// Create a copy of JobQueueStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? queuedJobs = null,Object? queueState = null,}) {
  return _then(_self.copyWith(
queuedJobs: null == queuedJobs ? _self.queuedJobs : queuedJobs // ignore: cast_nullable_to_non_nullable
as List<JobQueueEntry>,queueState: null == queueState ? _self.queueState : queueState // ignore: cast_nullable_to_non_nullable
as QueueState,
  ));
}

}


/// Adds pattern-matching-related methods to [JobQueueStatus].
extension JobQueueStatusPatterns on JobQueueStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobQueueStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobQueueStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobQueueStatus value)  $default,){
final _that = this;
switch (_that) {
case _JobQueueStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobQueueStatus value)?  $default,){
final _that = this;
switch (_that) {
case _JobQueueStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<JobQueueEntry> queuedJobs,  QueueState queueState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobQueueStatus() when $default != null:
return $default(_that.queuedJobs,_that.queueState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<JobQueueEntry> queuedJobs,  QueueState queueState)  $default,) {final _that = this;
switch (_that) {
case _JobQueueStatus():
return $default(_that.queuedJobs,_that.queueState);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<JobQueueEntry> queuedJobs,  QueueState queueState)?  $default,) {final _that = this;
switch (_that) {
case _JobQueueStatus() when $default != null:
return $default(_that.queuedJobs,_that.queueState);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _JobQueueStatus implements JobQueueStatus {
   _JobQueueStatus({final  List<JobQueueEntry> queuedJobs = const [], required this.queueState}): _queuedJobs = queuedJobs;
  factory _JobQueueStatus.fromJson(Map<String, dynamic> json) => _$JobQueueStatusFromJson(json);

 final  List<JobQueueEntry> _queuedJobs;
@override@JsonKey() List<JobQueueEntry> get queuedJobs {
  if (_queuedJobs is EqualUnmodifiableListView) return _queuedJobs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queuedJobs);
}

@override final  QueueState queueState;

/// Create a copy of JobQueueStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobQueueStatusCopyWith<_JobQueueStatus> get copyWith => __$JobQueueStatusCopyWithImpl<_JobQueueStatus>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobQueueStatusToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobQueueStatus&&const DeepCollectionEquality().equals(other._queuedJobs, _queuedJobs)&&(identical(other.queueState, queueState) || other.queueState == queueState));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_queuedJobs),queueState);

@override
String toString() {
  return 'JobQueueStatus(queuedJobs: $queuedJobs, queueState: $queueState)';
}


}

/// @nodoc
abstract mixin class _$JobQueueStatusCopyWith<$Res> implements $JobQueueStatusCopyWith<$Res> {
  factory _$JobQueueStatusCopyWith(_JobQueueStatus value, $Res Function(_JobQueueStatus) _then) = __$JobQueueStatusCopyWithImpl;
@override @useResult
$Res call({
 List<JobQueueEntry> queuedJobs, QueueState queueState
});




}
/// @nodoc
class __$JobQueueStatusCopyWithImpl<$Res>
    implements _$JobQueueStatusCopyWith<$Res> {
  __$JobQueueStatusCopyWithImpl(this._self, this._then);

  final _JobQueueStatus _self;
  final $Res Function(_JobQueueStatus) _then;

/// Create a copy of JobQueueStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? queuedJobs = null,Object? queueState = null,}) {
  return _then(_JobQueueStatus(
queuedJobs: null == queuedJobs ? _self._queuedJobs : queuedJobs // ignore: cast_nullable_to_non_nullable
as List<JobQueueEntry>,queueState: null == queueState ? _self.queueState : queueState // ignore: cast_nullable_to_non_nullable
as QueueState,
  ));
}


}

// dart format on
