// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'toolhead.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Toolhead _$ToolheadFromJson(Map<String, dynamic> json) => _Toolhead(
  homedAxes: json['homed_axes'] == null
      ? const <PrinterAxis>{}
      : _homedAxisFromJson(json['homed_axes'] as String),
  position:
      (json['position'] as List<dynamic>?)
          ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
          .toList() ??
      const [0.0, 0.0, 0.0, 0.0],
  activeExtruder: json['extruder'] as String? ?? 'extruder',
  printTime: _$JsonConverterFromJson<Object, double>(
    json['print_time'],
    const StringDoubleConverter().fromJson,
  ),
  estimatedPrintTime: _$JsonConverterFromJson<Object, double>(
    json['estimated_print_time'],
    const StringDoubleConverter().fromJson,
  ),
  maxVelocity: json['max_velocity'] == null
      ? 500
      : const StringDoubleConverter().fromJson(json['max_velocity'] as Object),
  maxAccel: json['max_accel'] == null
      ? 3000
      : const StringDoubleConverter().fromJson(json['max_accel'] as Object),
  maxAccelToDecel: json['max_accel_to_decel'] == null
      ? 3000
      : const StringDoubleConverter().fromJson(
          json['max_accel_to_decel'] as Object,
        ),
  squareCornerVelocity: json['square_corner_velocity'] == null
      ? 1500
      : const StringDoubleConverter().fromJson(
          json['square_corner_velocity'] as Object,
        ),
);

Map<String, dynamic> _$ToolheadToJson(_Toolhead instance) => <String, dynamic>{
  'homed_axes': _homedAxisToJson(instance.homedAxes),
  'position': instance.position
      .map(const StringDoubleConverter().toJson)
      .toList(),
  'extruder': instance.activeExtruder,
  'print_time': _$JsonConverterToJson<Object, double>(
    instance.printTime,
    const StringDoubleConverter().toJson,
  ),
  'estimated_print_time': _$JsonConverterToJson<Object, double>(
    instance.estimatedPrintTime,
    const StringDoubleConverter().toJson,
  ),
  'max_velocity': const StringDoubleConverter().toJson(instance.maxVelocity),
  'max_accel': const StringDoubleConverter().toJson(instance.maxAccel),
  'max_accel_to_decel': const StringDoubleConverter().toJson(
    instance.maxAccelToDecel,
  ),
  'square_corner_velocity': const StringDoubleConverter().toJson(
    instance.squareCornerVelocity,
  ),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
