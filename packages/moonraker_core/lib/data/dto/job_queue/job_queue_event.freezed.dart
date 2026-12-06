// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_queue_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JobQueueEvent {

 QueueState get queueState; JobQueueAction get action; List<JobQueueEntry>? get updatedQueue;
/// Create a copy of JobQueueEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobQueueEventCopyWith<JobQueueEvent> get copyWith => _$JobQueueEventCopyWithImpl<JobQueueEvent>(this as JobQueueEvent, _$identity);

  /// Serializes this JobQueueEvent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobQueueEvent&&(identical(other.queueState, queueState) || other.queueState == queueState)&&(identical(other.action, action) || other.action == action)&&const DeepCollectionEquality().equals(other.updatedQueue, updatedQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,queueState,action,const DeepCollectionEquality().hash(updatedQueue));

@override
String toString() {
  return 'JobQueueEvent(queueState: $queueState, action: $action, updatedQueue: $updatedQueue)';
}


}

/// @nodoc
abstract mixin class $JobQueueEventCopyWith<$Res>  {
  factory $JobQueueEventCopyWith(JobQueueEvent value, $Res Function(JobQueueEvent) _then) = _$JobQueueEventCopyWithImpl;
@useResult
$Res call({
 QueueState queueState, JobQueueAction action, List<JobQueueEntry>? updatedQueue
});




}
/// @nodoc
class _$JobQueueEventCopyWithImpl<$Res>
    implements $JobQueueEventCopyWith<$Res> {
  _$JobQueueEventCopyWithImpl(this._self, this._then);

  final JobQueueEvent _self;
  final $Res Function(JobQueueEvent) _then;

/// Create a copy of JobQueueEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? queueState = null,Object? action = null,Object? updatedQueue = freezed,}) {
  return _then(_self.copyWith(
queueState: null == queueState ? _self.queueState : queueState // ignore: cast_nullable_to_non_nullable
as QueueState,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as JobQueueAction,updatedQueue: freezed == updatedQueue ? _self.updatedQueue : updatedQueue // ignore: cast_nullable_to_non_nullable
as List<JobQueueEntry>?,
  ));
}

}


/// Adds pattern-matching-related methods to [JobQueueEvent].
extension JobQueueEventPatterns on JobQueueEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobQueueEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobQueueEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobQueueEvent value)  $default,){
final _that = this;
switch (_that) {
case _JobQueueEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobQueueEvent value)?  $default,){
final _that = this;
switch (_that) {
case _JobQueueEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QueueState queueState,  JobQueueAction action,  List<JobQueueEntry>? updatedQueue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobQueueEvent() when $default != null:
return $default(_that.queueState,_that.action,_that.updatedQueue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QueueState queueState,  JobQueueAction action,  List<JobQueueEntry>? updatedQueue)  $default,) {final _that = this;
switch (_that) {
case _JobQueueEvent():
return $default(_that.queueState,_that.action,_that.updatedQueue);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QueueState queueState,  JobQueueAction action,  List<JobQueueEntry>? updatedQueue)?  $default,) {final _that = this;
switch (_that) {
case _JobQueueEvent() when $default != null:
return $default(_that.queueState,_that.action,_that.updatedQueue);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(fieldRename: FieldRename.snake)
class _JobQueueEvent implements JobQueueEvent {
   _JobQueueEvent({required this.queueState, required this.action, final  List<JobQueueEntry>? updatedQueue}): _updatedQueue = updatedQueue;
  factory _JobQueueEvent.fromJson(Map<String, dynamic> json) => _$JobQueueEventFromJson(json);

@override final  QueueState queueState;
@override final  JobQueueAction action;
 final  List<JobQueueEntry>? _updatedQueue;
@override List<JobQueueEntry>? get updatedQueue {
  final value = _updatedQueue;
  if (value == null) return null;
  if (_updatedQueue is EqualUnmodifiableListView) return _updatedQueue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of JobQueueEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobQueueEventCopyWith<_JobQueueEvent> get copyWith => __$JobQueueEventCopyWithImpl<_JobQueueEvent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobQueueEventToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobQueueEvent&&(identical(other.queueState, queueState) || other.queueState == queueState)&&(identical(other.action, action) || other.action == action)&&const DeepCollectionEquality().equals(other._updatedQueue, _updatedQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,queueState,action,const DeepCollectionEquality().hash(_updatedQueue));

@override
String toString() {
  return 'JobQueueEvent(queueState: $queueState, action: $action, updatedQueue: $updatedQueue)';
}


}

/// @nodoc
abstract mixin class _$JobQueueEventCopyWith<$Res> implements $JobQueueEventCopyWith<$Res> {
  factory _$JobQueueEventCopyWith(_JobQueueEvent value, $Res Function(_JobQueueEvent) _then) = __$JobQueueEventCopyWithImpl;
@override @useResult
$Res call({
 QueueState queueState, JobQueueAction action, List<JobQueueEntry>? updatedQueue
});




}
/// @nodoc
class __$JobQueueEventCopyWithImpl<$Res>
    implements _$JobQueueEventCopyWith<$Res> {
  __$JobQueueEventCopyWithImpl(this._self, this._then);

  final _JobQueueEvent _self;
  final $Res Function(_JobQueueEvent) _then;

/// Create a copy of JobQueueEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? queueState = null,Object? action = null,Object? updatedQueue = freezed,}) {
  return _then(_JobQueueEvent(
queueState: null == queueState ? _self.queueState : queueState // ignore: cast_nullable_to_non_nullable
as QueueState,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as JobQueueAction,updatedQueue: freezed == updatedQueue ? _self._updatedQueue : updatedQueue // ignore: cast_nullable_to_non_nullable
as List<JobQueueEntry>?,
  ));
}


}

// dart format on
