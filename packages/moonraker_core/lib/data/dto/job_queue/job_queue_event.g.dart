// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'job_queue_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JobQueueEvent _$JobQueueEventFromJson(Map<String, dynamic> json) =>
    _JobQueueEvent(
      queueState: $enumDecode(_$QueueStateEnumMap, json['queue_state']),
      action: $enumDecode(_$JobQueueActionEnumMap, json['action']),
      updatedQueue: (json['updated_queue'] as List<dynamic>?)
          ?.map((e) => JobQueueEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$JobQueueEventToJson(_JobQueueEvent instance) =>
    <String, dynamic>{
      'queue_state': _$QueueStateEnumMap[instance.queueState]!,
      'action': _$JobQueueActionEnumMap[instance.action]!,
      'updated_queue': instance.updatedQueue,
    };

const _$QueueStateEnumMap = {
  QueueState.ready: 'ready',
  QueueState.loading: 'loading',
  QueueState.starting: 'starting',
  QueueState.paused: 'paused',
};

const _$JobQueueActionEnumMap = {
  JobQueueAction.jobs_removed: 'jobs_removed',
  JobQueueAction.jobs_added: 'jobs_added',
  JobQueueAction.job_loaded: 'job_loaded',
  JobQueueAction.state_changed: 'state_changed',
};
