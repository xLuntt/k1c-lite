// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'historical_print_job.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrintJob _$PrintJobFromJson(Map<String, dynamic> json) => _PrintJob(
  jobId: json['job_id'] as String,
  user: json['user'] as String,
  filename: json['filename'] as String,
  status: json['status'] as String,
  startTime: const UnixDateTimeConverter().fromJson(json['start_time'] as num),
  endTime: const UnixDateTimeConverter().fromJson(json['end_time'] as num),
  printDuration: const StringDoubleConverter().fromJson(
    json['print_duration'] as Object,
  ),
  totalDuration: const StringDoubleConverter().fromJson(
    json['total_duration'] as Object,
  ),
  filamentUsed: const StringDoubleConverter().fromJson(
    json['filament_used'] as Object,
  ),
  metadata: _parseGCodeFileMetadata(
    _readMetaData(json, 'metadata') as Map<String, dynamic>,
  ),
  auxiliaryData: (json['auxiliary_data'] as List<dynamic>)
      .map((e) => AuxiliaryData.fromJson(e as Map<String, dynamic>))
      .toList(),
  exists: json['exists'] as bool,
);

Map<String, dynamic> _$PrintJobToJson(_PrintJob instance) => <String, dynamic>{
  'job_id': instance.jobId,
  'user': instance.user,
  'filename': instance.filename,
  'status': instance.status,
  'start_time': const UnixDateTimeConverter().toJson(instance.startTime),
  'end_time': const UnixDateTimeConverter().toJson(instance.endTime),
  'print_duration': const StringDoubleConverter().toJson(
    instance.printDuration,
  ),
  'total_duration': const StringDoubleConverter().toJson(
    instance.totalDuration,
  ),
  'filament_used': const StringDoubleConverter().toJson(instance.filamentUsed),
  'metadata': instance.metadata,
  'auxiliary_data': instance.auxiliaryData,
  'exists': instance.exists,
};
