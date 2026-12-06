// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrintStats _$PrintStatsFromJson(Map<String, dynamic> json) => _PrintStats(
  state:
      $enumDecodeNullable(_$PrintStateEnumMap, json['state']) ??
      PrintState.error,
  totalDuration: json['total_duration'] == null
      ? 0
      : const StringDoubleConverter().fromJson(
          json['total_duration'] as Object,
        ),
  printDuration: json['print_duration'] == null
      ? 0
      : const StringDoubleConverter().fromJson(
          json['print_duration'] as Object,
        ),
  filamentUsed: json['filament_used'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['filament_used'] as Object),
  message: json['message'] as String? ?? '',
  filename: json['filename'] as String? ?? '',
  layerInfo: json['info'] == null
      ? const LayerInfo()
      : LayerInfo.fromJson(json['info'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PrintStatsToJson(
  _PrintStats instance,
) => <String, dynamic>{
  'state': instance.state.toJson(),
  'total_duration': const StringDoubleConverter().toJson(
    instance.totalDuration,
  ),
  'print_duration': const StringDoubleConverter().toJson(
    instance.printDuration,
  ),
  'filament_used': const StringDoubleConverter().toJson(instance.filamentUsed),
  'message': instance.message,
  'filename': instance.filename,
  'info': instance.layerInfo.toJson(),
};

const _$PrintStateEnumMap = {
  PrintState.standby: 'standby',
  PrintState.printing: 'printing',
  PrintState.paused: 'paused',
  PrintState.complete: 'complete',
  PrintState.cancelled: 'cancelled',
  PrintState.cancelling: 'cancelling',
  PrintState.error: 'error',
};
