// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_queue_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobQueueStatus _$JobQueueStatusFromJson(Map<String, dynamic> json) =>
    _JobQueueStatus(
      queuedJobs:
          (json['queued_jobs'] as List<dynamic>?)
              ?.map((e) => JobQueueEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      queueState: $enumDecode(_$QueueStateEnumMap, json['queue_state']),
    );

Map<String, dynamic> _$JobQueueStatusToJson(_JobQueueStatus instance) =>
    <String, dynamic>{
      'queued_jobs': instance.queuedJobs,
      'queue_state': _$QueueStateEnumMap[instance.queueState]!,
    };

const _$QueueStateEnumMap = {
  QueueState.ready: 'ready',
  QueueState.loading: 'loading',
  QueueState.starting: 'starting',
  QueueState.paused: 'paused',
};
