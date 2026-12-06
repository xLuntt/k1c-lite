// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gcode_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GCodeFile _$GCodeFileFromJson(Map<String, dynamic> json) => _GCodeFile(
  name: json['filename'] as String,
  parentPath: json['parent_path'] as String,
  modified: const StringDoubleConverter().fromJson(json['modified'] as Object),
  size: const StringIntegerConverter().fromJson(json['size'] as Object),
  printStartTime: _$JsonConverterFromJson<Object, double>(
    json['print_start_time'],
    const StringDoubleConverter().fromJson,
  ),
  jobId: json['job_id'] as String?,
  slicer: json['slicer'] as String?,
  slicerVersion: json['slicer_version'] as String?,
  gcodeStartByte: _$JsonConverterFromJson<Object, int>(
    json['gcode_start_byte'],
    const StringIntegerConverter().fromJson,
  ),
  gcodeEndByte: _$JsonConverterFromJson<Object, int>(
    json['gcode_end_byte'],
    const StringIntegerConverter().fromJson,
  ),
  layerCount: _$JsonConverterFromJson<Object, int>(
    json['layer_count'],
    const StringIntegerConverter().fromJson,
  ),
  objectHeight: _$JsonConverterFromJson<Object, double>(
    json['object_height'],
    const StringDoubleConverter().fromJson,
  ),
  estimatedTime: _$JsonConverterFromJson<Object, double>(
    json['estimated_time'],
    const StringDoubleConverter().fromJson,
  ),
  nozzleDiameter: json['nozzle_diameter'] == null
      ? const []
      : const DoubleListConverter().fromJson(json['nozzle_diameter']),
  layerHeight: _$JsonConverterFromJson<Object, double>(
    json['layer_height'],
    const StringDoubleConverter().fromJson,
  ),
  firstLayerHeight: _$JsonConverterFromJson<Object, double>(
    json['first_layer_height'],
    const StringDoubleConverter().fromJson,
  ),
  firstLayerTempBed: _$JsonConverterFromJson<Object, double>(
    json['first_layer_bed_temp'],
    const StringDoubleConverter().fromJson,
  ),
  firstLayerTempExtruder: _$JsonConverterFromJson<Object, double>(
    json['first_layer_extr_temp'],
    const StringDoubleConverter().fromJson,
  ),
  chamberTemp: _$JsonConverterFromJson<Object, double>(
    json['chamber_temp'],
    const StringDoubleConverter().fromJson,
  ),
  filamentName: json['filament_name'] as String?,
  filamentColors: (json['filament_colors'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  extruderColors: (json['extruder_colors'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  filamentTemps: (json['filament_temps'] as List<dynamic>?)
      ?.map((e) => const StringIntegerConverter().fromJson(e as Object))
      .toList(),
  filamentType: json['filament_type'] as String?,
  filamentTotal: _$JsonConverterFromJson<Object, double>(
    json['filament_total'],
    const StringDoubleConverter().fromJson,
  ),
  filamentChangeCount: _$JsonConverterFromJson<Object, int>(
    json['filament_change_count'],
    const StringIntegerConverter().fromJson,
  ),
  filamentWeightTotal: _$JsonConverterFromJson<Object, double>(
    json['filament_weight_total'],
    const StringDoubleConverter().fromJson,
  ),
  filamentWeights: (json['filament_weights'] as List<dynamic>?)
      ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
      .toList(),
  mmuPrint: _$JsonConverterFromJson<Object, int>(
    json['mmu_print'],
    const StringIntegerConverter().fromJson,
  ),
  referencedTools: (json['referenced_tools'] as List<dynamic>?)
      ?.map((e) => const StringIntegerConverter().fromJson(e as Object))
      .toList(),
  thumbnails: json['thumbnails'] == null
      ? const []
      : _sortedThumbnails(json['thumbnails'] as List),
);

Map<String, dynamic> _$GCodeFileToJson(_GCodeFile instance) =>
    <String, dynamic>{
      'filename': instance.name,
      'parent_path': instance.parentPath,
      'modified': const StringDoubleConverter().toJson(instance.modified),
      'size': const StringIntegerConverter().toJson(instance.size),
      'print_start_time': _$JsonConverterToJson<Object, double>(
        instance.printStartTime,
        const StringDoubleConverter().toJson,
      ),
      'job_id': instance.jobId,
      'slicer': instance.slicer,
      'slicer_version': instance.slicerVersion,
      'gcode_start_byte': _$JsonConverterToJson<Object, int>(
        instance.gcodeStartByte,
        const StringIntegerConverter().toJson,
      ),
      'gcode_end_byte': _$JsonConverterToJson<Object, int>(
        instance.gcodeEndByte,
        const StringIntegerConverter().toJson,
      ),
      'layer_count': _$JsonConverterToJson<Object, int>(
        instance.layerCount,
        const StringIntegerConverter().toJson,
      ),
      'object_height': _$JsonConverterToJson<Object, double>(
        instance.objectHeight,
        const StringDoubleConverter().toJson,
      ),
      'estimated_time': _$JsonConverterToJson<Object, double>(
        instance.estimatedTime,
        const StringDoubleConverter().toJson,
      ),
      'nozzle_diameter': const DoubleListConverter().toJson(
        instance.nozzleDiameter,
      ),
      'layer_height': _$JsonConverterToJson<Object, double>(
        instance.layerHeight,
        const StringDoubleConverter().toJson,
      ),
      'first_layer_height': _$JsonConverterToJson<Object, double>(
        instance.firstLayerHeight,
        const StringDoubleConverter().toJson,
      ),
      'first_layer_bed_temp': _$JsonConverterToJson<Object, double>(
        instance.firstLayerTempBed,
        const StringDoubleConverter().toJson,
      ),
      'first_layer_extr_temp': _$JsonConverterToJson<Object, double>(
        instance.firstLayerTempExtruder,
        const StringDoubleConverter().toJson,
      ),
      'chamber_temp': _$JsonConverterToJson<Object, double>(
        instance.chamberTemp,
        const StringDoubleConverter().toJson,
      ),
      'filament_name': instance.filamentName,
      'filament_colors': instance.filamentColors,
      'extruder_colors': instance.extruderColors,
      'filament_temps': instance.filamentTemps
          ?.map(const StringIntegerConverter().toJson)
          .toList(),
      'filament_type': instance.filamentType,
      'filament_total': _$JsonConverterToJson<Object, double>(
        instance.filamentTotal,
        const StringDoubleConverter().toJson,
      ),
      'filament_change_count': _$JsonConverterToJson<Object, int>(
        instance.filamentChangeCount,
        const StringIntegerConverter().toJson,
      ),
      'filament_weight_total': _$JsonConverterToJson<Object, double>(
        instance.filamentWeightTotal,
        const StringDoubleConverter().toJson,
      ),
      'filament_weights': instance.filamentWeights
          ?.map(const StringDoubleConverter().toJson)
          .toList(),
      'mmu_print': _$JsonConverterToJson<Object, int>(
        instance.mmuPrint,
        const StringIntegerConverter().toJson,
      ),
      'referenced_tools': instance.referencedTools
          ?.map(const StringIntegerConverter().toJson)
          .toList(),
      'thumbnails': instance.thumbnails,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
