// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'print_task_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PrintTaskConfig _$PrintTaskConfigFromJson(Map<String, dynamic> json) =>
    _PrintTaskConfig(
      filamentVendor:
          (json['filament_vendor'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      filamentType:
          (json['filament_type'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      filamentSubType:
          (json['filament_sub_type'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      filamentColor:
          (json['filament_color'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
    );

Map<String, dynamic> _$PrintTaskConfigToJson(_PrintTaskConfig instance) =>
    <String, dynamic>{
      'filament_vendor': instance.filamentVendor,
      'filament_type': instance.filamentType,
      'filament_sub_type': instance.filamentSubType,
      'filament_color': instance.filamentColor,
    };
