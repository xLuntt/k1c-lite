// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_queue_entry.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JobQueueEntry {

 String get filename; String get jobId;@UnixDateTimeConverter() DateTime get timeAdded;// The time (in Unix Time) the job was added to the queue
 double get timeInQueue;
/// Create a copy of JobQueueEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobQueueEntryCopyWith<JobQueueEntry> get copyWith => _$JobQueueEntryCopyWithImpl<JobQueueEntry>(this as JobQueueEntry, _$identity);

  /// Serializes this JobQueueEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobQueueEntry&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.timeAdded, timeAdded) || other.timeAdded == timeAdded)&&(identical(other.timeInQueue, timeInQueue) || other.timeInQueue == timeInQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,jobId,timeAdded,timeInQueue);

@override
String toString() {
  return 'JobQueueEntry(filename: $filename, jobId: $jobId, timeAdded: $timeAdded, timeInQueue: $timeInQueue)';
}


}

/// @nodoc
abstract mixin class $JobQueueEntryCopyWith<$Res>  {
  factory $JobQueueEntryCopyWith(JobQueueEntry value, $Res Function(JobQueueEntry) _then) = _$JobQueueEntryCopyWithImpl;
@useResult
$Res call({
 String filename, String jobId,@UnixDateTimeConverter() DateTime timeAdded, double timeInQueue
});




}
/// @nodoc
class _$JobQueueEntryCopyWithImpl<$Res>
    implements $JobQueueEntryCopyWith<$Res> {
  _$JobQueueEntryCopyWithImpl(this._self, this._then);

  final JobQueueEntry _self;
  final $Res Function(JobQueueEntry) _then;

/// Create a copy of JobQueueEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filename = null,Object? jobId = null,Object? timeAdded = null,Object? timeInQueue = null,}) {
  return _then(_self.copyWith(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,timeAdded: null == timeAdded ? _self.timeAdded : timeAdded // ignore: cast_nullable_to_non_nullable
as DateTime,timeInQueue: null == timeInQueue ? _self.timeInQueue : timeInQueue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [JobQueueEntry].
extension JobQueueEntryPatterns on JobQueueEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobQueueEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobQueueEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobQueueEntry value)  $default,){
final _that = this;
switch (_that) {
case _JobQueueEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobQueueEntry value)?  $default,){
final _that = this;
switch (_that) {
case _JobQueueEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String filename,  String jobId, @UnixDateTimeConverter()  DateTime timeAdded,  double timeInQueue)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobQueueEntry() when $default != null:
return $default(_that.filename,_that.jobId,_that.timeAdded,_that.timeInQueue);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String filename,  String jobId, @UnixDateTimeConverter()  DateTime timeAdded,  double timeInQueue)  $default,) {final _that = this;
switch (_that) {
case _JobQueueEntry():
return $default(_that.filename,_that.jobId,_that.timeAdded,_that.timeInQueue);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String filename,  String jobId, @UnixDateTimeConverter()  DateTime timeAdded,  double timeInQueue)?  $default,) {final _that = this;
switch (_that) {
case _JobQueueEntry() when $default != null:
return $default(_that.filename,_that.jobId,_that.timeAdded,_that.timeInQueue);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _JobQueueEntry implements JobQueueEntry {
   _JobQueueEntry({required this.filename, required this.jobId, @UnixDateTimeConverter() required this.timeAdded, required this.timeInQueue});
  factory _JobQueueEntry.fromJson(Map<String, dynamic> json) => _$JobQueueEntryFromJson(json);

@override final  String filename;
@override final  String jobId;
@override@UnixDateTimeConverter() final  DateTime timeAdded;
// The time (in Unix Time) the job was added to the queue
@override final  double timeInQueue;

/// Create a copy of JobQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobQueueEntryCopyWith<_JobQueueEntry> get copyWith => __$JobQueueEntryCopyWithImpl<_JobQueueEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JobQueueEntryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobQueueEntry&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.timeAdded, timeAdded) || other.timeAdded == timeAdded)&&(identical(other.timeInQueue, timeInQueue) || other.timeInQueue == timeInQueue));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,filename,jobId,timeAdded,timeInQueue);

@override
String toString() {
  return 'JobQueueEntry(filename: $filename, jobId: $jobId, timeAdded: $timeAdded, timeInQueue: $timeInQueue)';
}


}

/// @nodoc
abstract mixin class _$JobQueueEntryCopyWith<$Res> implements $JobQueueEntryCopyWith<$Res> {
  factory _$JobQueueEntryCopyWith(_JobQueueEntry value, $Res Function(_JobQueueEntry) _then) = __$JobQueueEntryCopyWithImpl;
@override @useResult
$Res call({
 String filename, String jobId,@UnixDateTimeConverter() DateTime timeAdded, double timeInQueue
});




}
/// @nodoc
class __$JobQueueEntryCopyWithImpl<$Res>
    implements _$JobQueueEntryCopyWith<$Res> {
  __$JobQueueEntryCopyWithImpl(this._self, this._then);

  final _JobQueueEntry _self;
  final $Res Function(_JobQueueEntry) _then;

/// Create a copy of JobQueueEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filename = null,Object? jobId = null,Object? timeAdded = null,Object? timeInQueue = null,}) {
  return _then(_JobQueueEntry(
filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,timeAdded: null == timeAdded ? _self.timeAdded : timeAdded // ignore: cast_nullable_to_non_nullable
as DateTime,timeInQueue: null == timeInQueue ? _self.timeInQueue : timeInQueue // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
