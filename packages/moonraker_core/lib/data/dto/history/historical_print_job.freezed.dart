// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'historical_print_job.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
HistoricalPrintJob _$HistoricalPrintJobFromJson(
  Map<String, dynamic> json
) {
    return _PrintJob.fromJson(
      json
    );
}

/// @nodoc
mixin _$HistoricalPrintJob {

 String get jobId; String get user; String get filename; String get status;@UnixDateTimeConverter() DateTime get startTime;@UnixDateTimeConverter() DateTime get endTime; double get printDuration; double get totalDuration; double get filamentUsed;@JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData) GCodeFile get metadata; List<AuxiliaryData> get auxiliaryData; bool get exists;
/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoricalPrintJobCopyWith<HistoricalPrintJob> get copyWith => _$HistoricalPrintJobCopyWithImpl<HistoricalPrintJob>(this as HistoricalPrintJob, _$identity);

  /// Serializes this HistoricalPrintJob to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoricalPrintJob&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.user, user) || other.user == user)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.status, status) || other.status == status)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.printDuration, printDuration) || other.printDuration == printDuration)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.filamentUsed, filamentUsed) || other.filamentUsed == filamentUsed)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&const DeepCollectionEquality().equals(other.auxiliaryData, auxiliaryData)&&(identical(other.exists, exists) || other.exists == exists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobId,user,filename,status,startTime,endTime,printDuration,totalDuration,filamentUsed,metadata,const DeepCollectionEquality().hash(auxiliaryData),exists);

@override
String toString() {
  return 'HistoricalPrintJob(jobId: $jobId, user: $user, filename: $filename, status: $status, startTime: $startTime, endTime: $endTime, printDuration: $printDuration, totalDuration: $totalDuration, filamentUsed: $filamentUsed, metadata: $metadata, auxiliaryData: $auxiliaryData, exists: $exists)';
}


}

/// @nodoc
abstract mixin class $HistoricalPrintJobCopyWith<$Res>  {
  factory $HistoricalPrintJobCopyWith(HistoricalPrintJob value, $Res Function(HistoricalPrintJob) _then) = _$HistoricalPrintJobCopyWithImpl;
@useResult
$Res call({
 String jobId, String user, String filename, String status,@UnixDateTimeConverter() DateTime startTime,@UnixDateTimeConverter() DateTime endTime, double printDuration, double totalDuration, double filamentUsed,@JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData) GCodeFile metadata, List<AuxiliaryData> auxiliaryData, bool exists
});


$GCodeFileCopyWith<$Res> get metadata;

}
/// @nodoc
class _$HistoricalPrintJobCopyWithImpl<$Res>
    implements $HistoricalPrintJobCopyWith<$Res> {
  _$HistoricalPrintJobCopyWithImpl(this._self, this._then);

  final HistoricalPrintJob _self;
  final $Res Function(HistoricalPrintJob) _then;

/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? jobId = null,Object? user = null,Object? filename = null,Object? status = null,Object? startTime = null,Object? endTime = null,Object? printDuration = null,Object? totalDuration = null,Object? filamentUsed = null,Object? metadata = null,Object? auxiliaryData = null,Object? exists = null,}) {
  return _then(_self.copyWith(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,printDuration: null == printDuration ? _self.printDuration : printDuration // ignore: cast_nullable_to_non_nullable
as double,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double,filamentUsed: null == filamentUsed ? _self.filamentUsed : filamentUsed // ignore: cast_nullable_to_non_nullable
as double,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as GCodeFile,auxiliaryData: null == auxiliaryData ? _self.auxiliaryData : auxiliaryData // ignore: cast_nullable_to_non_nullable
as List<AuxiliaryData>,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeFileCopyWith<$Res> get metadata {
  
  return $GCodeFileCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}


/// Adds pattern-matching-related methods to [HistoricalPrintJob].
extension HistoricalPrintJobPatterns on HistoricalPrintJob {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrintJob value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrintJob() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrintJob value)  $default,){
final _that = this;
switch (_that) {
case _PrintJob():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrintJob value)?  $default,){
final _that = this;
switch (_that) {
case _PrintJob() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String jobId,  String user,  String filename,  String status, @UnixDateTimeConverter()  DateTime startTime, @UnixDateTimeConverter()  DateTime endTime,  double printDuration,  double totalDuration,  double filamentUsed, @JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData)  GCodeFile metadata,  List<AuxiliaryData> auxiliaryData,  bool exists)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrintJob() when $default != null:
return $default(_that.jobId,_that.user,_that.filename,_that.status,_that.startTime,_that.endTime,_that.printDuration,_that.totalDuration,_that.filamentUsed,_that.metadata,_that.auxiliaryData,_that.exists);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String jobId,  String user,  String filename,  String status, @UnixDateTimeConverter()  DateTime startTime, @UnixDateTimeConverter()  DateTime endTime,  double printDuration,  double totalDuration,  double filamentUsed, @JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData)  GCodeFile metadata,  List<AuxiliaryData> auxiliaryData,  bool exists)  $default,) {final _that = this;
switch (_that) {
case _PrintJob():
return $default(_that.jobId,_that.user,_that.filename,_that.status,_that.startTime,_that.endTime,_that.printDuration,_that.totalDuration,_that.filamentUsed,_that.metadata,_that.auxiliaryData,_that.exists);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String jobId,  String user,  String filename,  String status, @UnixDateTimeConverter()  DateTime startTime, @UnixDateTimeConverter()  DateTime endTime,  double printDuration,  double totalDuration,  double filamentUsed, @JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData)  GCodeFile metadata,  List<AuxiliaryData> auxiliaryData,  bool exists)?  $default,) {final _that = this;
switch (_that) {
case _PrintJob() when $default != null:
return $default(_that.jobId,_that.user,_that.filename,_that.status,_that.startTime,_that.endTime,_that.printDuration,_that.totalDuration,_that.filamentUsed,_that.metadata,_that.auxiliaryData,_that.exists);case _:
  return null;

}
}

}

/// @nodoc

@StringDoubleConverter()
@JsonSerializable(fieldRename: FieldRename.snake)
class _PrintJob implements HistoricalPrintJob {
  const _PrintJob({required this.jobId, required this.user, required this.filename, required this.status, @UnixDateTimeConverter() required this.startTime, @UnixDateTimeConverter() required this.endTime, required this.printDuration, required this.totalDuration, required this.filamentUsed, @JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData) required this.metadata, required final  List<AuxiliaryData> auxiliaryData, required this.exists}): _auxiliaryData = auxiliaryData;
  factory _PrintJob.fromJson(Map<String, dynamic> json) => _$PrintJobFromJson(json);

@override final  String jobId;
@override final  String user;
@override final  String filename;
@override final  String status;
@override@UnixDateTimeConverter() final  DateTime startTime;
@override@UnixDateTimeConverter() final  DateTime endTime;
@override final  double printDuration;
@override final  double totalDuration;
@override final  double filamentUsed;
@override@JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData) final  GCodeFile metadata;
 final  List<AuxiliaryData> _auxiliaryData;
@override List<AuxiliaryData> get auxiliaryData {
  if (_auxiliaryData is EqualUnmodifiableListView) return _auxiliaryData;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_auxiliaryData);
}

@override final  bool exists;

/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrintJobCopyWith<_PrintJob> get copyWith => __$PrintJobCopyWithImpl<_PrintJob>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PrintJobToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrintJob&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.user, user) || other.user == user)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.status, status) || other.status == status)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.endTime, endTime) || other.endTime == endTime)&&(identical(other.printDuration, printDuration) || other.printDuration == printDuration)&&(identical(other.totalDuration, totalDuration) || other.totalDuration == totalDuration)&&(identical(other.filamentUsed, filamentUsed) || other.filamentUsed == filamentUsed)&&(identical(other.metadata, metadata) || other.metadata == metadata)&&const DeepCollectionEquality().equals(other._auxiliaryData, _auxiliaryData)&&(identical(other.exists, exists) || other.exists == exists));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,jobId,user,filename,status,startTime,endTime,printDuration,totalDuration,filamentUsed,metadata,const DeepCollectionEquality().hash(_auxiliaryData),exists);

@override
String toString() {
  return 'HistoricalPrintJob(jobId: $jobId, user: $user, filename: $filename, status: $status, startTime: $startTime, endTime: $endTime, printDuration: $printDuration, totalDuration: $totalDuration, filamentUsed: $filamentUsed, metadata: $metadata, auxiliaryData: $auxiliaryData, exists: $exists)';
}


}

/// @nodoc
abstract mixin class _$PrintJobCopyWith<$Res> implements $HistoricalPrintJobCopyWith<$Res> {
  factory _$PrintJobCopyWith(_PrintJob value, $Res Function(_PrintJob) _then) = __$PrintJobCopyWithImpl;
@override @useResult
$Res call({
 String jobId, String user, String filename, String status,@UnixDateTimeConverter() DateTime startTime,@UnixDateTimeConverter() DateTime endTime, double printDuration, double totalDuration, double filamentUsed,@JsonKey(fromJson: _parseGCodeFileMetadata, readValue: _readMetaData) GCodeFile metadata, List<AuxiliaryData> auxiliaryData, bool exists
});


@override $GCodeFileCopyWith<$Res> get metadata;

}
/// @nodoc
class __$PrintJobCopyWithImpl<$Res>
    implements _$PrintJobCopyWith<$Res> {
  __$PrintJobCopyWithImpl(this._self, this._then);

  final _PrintJob _self;
  final $Res Function(_PrintJob) _then;

/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? jobId = null,Object? user = null,Object? filename = null,Object? status = null,Object? startTime = null,Object? endTime = null,Object? printDuration = null,Object? totalDuration = null,Object? filamentUsed = null,Object? metadata = null,Object? auxiliaryData = null,Object? exists = null,}) {
  return _then(_PrintJob(
jobId: null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as DateTime,endTime: null == endTime ? _self.endTime : endTime // ignore: cast_nullable_to_non_nullable
as DateTime,printDuration: null == printDuration ? _self.printDuration : printDuration // ignore: cast_nullable_to_non_nullable
as double,totalDuration: null == totalDuration ? _self.totalDuration : totalDuration // ignore: cast_nullable_to_non_nullable
as double,filamentUsed: null == filamentUsed ? _self.filamentUsed : filamentUsed // ignore: cast_nullable_to_non_nullable
as double,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as GCodeFile,auxiliaryData: null == auxiliaryData ? _self._auxiliaryData : auxiliaryData // ignore: cast_nullable_to_non_nullable
as List<AuxiliaryData>,exists: null == exists ? _self.exists : exists // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of HistoricalPrintJob
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GCodeFileCopyWith<$Res> get metadata {
  
  return $GCodeFileCopyWith<$Res>(_self.metadata, (value) {
    return _then(_self.copyWith(metadata: value));
  });
}
}

// dart format on
