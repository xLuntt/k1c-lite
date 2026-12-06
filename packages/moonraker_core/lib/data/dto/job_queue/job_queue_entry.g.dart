// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_queue_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobQueueEntry _$JobQueueEntryFromJson(Map<String, dynamic> json) =>
    _JobQueueEntry(
      filename: json['filename'] as String,
      jobId: json['job_id'] as String,
      timeAdded: const UnixDateTimeConverter().fromJson(
        json['time_added'] as num,
      ),
      timeInQueue: const StringDoubleConverter().fromJson(
        json['time_in_queue'] as Object,
      ),
    );

Map<String, dynamic> _$JobQueueEntryToJson(
  _JobQueueEntry instance,
) => <String, dynamic>{
  'filename': instance.filename,
  'job_id': instance.jobId,
  'time_added': const UnixDateTimeConverter().toJson(instance.timeAdded),
  'time_in_queue': const StringDoubleConverter().toJson(instance.timeInQueue),
};
