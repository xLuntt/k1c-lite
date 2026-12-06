// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_extruder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigExtruder _$ConfigExtruderFromJson(
  Map<String, dynamic> json,
) => _ConfigExtruder(
  name: json['name'] as String,
  nozzleDiameter: const StringDoubleConverter().fromJson(
    json['nozzle_diameter'] as Object,
  ),
  maxExtrudeOnlyDistance: const StringDoubleConverter().fromJson(
    json['max_extrude_only_distance'] as Object,
  ),
  minTemp: const StringDoubleConverter().fromJson(json['min_temp'] as Object),
  minExtrudeTemp: const StringDoubleConverter().fromJson(
    json['min_extrude_temp'] as Object,
  ),
  maxTemp: const StringDoubleConverter().fromJson(json['max_temp'] as Object),
  maxPower: _$JsonConverterFromJson<Object, double>(
    json['max_power'],
    const StringDoubleConverter().fromJson,
  ),
  filamentDiameter: const StringDoubleConverter().fromJson(
    json['filament_diameter'] as Object,
  ),
  maxExtrudeOnlyVelocity: _$JsonConverterFromJson<Object, double>(
    json['max_extrude_only_velocity'],
    const StringDoubleConverter().fromJson,
  ),
  maxExtrudeOnlyAccel: _$JsonConverterFromJson<Object, double>(
    json['max_extrude_only_accel'],
    const StringDoubleConverter().fromJson,
  ),
);

Map<String, dynamic> _$ConfigExtruderToJson(_ConfigExtruder instance) =>
    <String, dynamic>{
      'name': instance.name,
      'nozzle_diameter': const StringDoubleConverter().toJson(
        instance.nozzleDiameter,
      ),
      'max_extrude_only_distance': const StringDoubleConverter().toJson(
        instance.maxExtrudeOnlyDistance,
      ),
      'min_temp': const StringDoubleConverter().toJson(instance.minTemp),
      'min_extrude_temp': const StringDoubleConverter().toJson(
        instance.minExtrudeTemp,
      ),
      'max_temp': const StringDoubleConverter().toJson(instance.maxTemp),
      'max_power': _$JsonConverterToJson<Object, double>(
        instance.maxPower,
        const StringDoubleConverter().toJson,
      ),
      'filament_diameter': const StringDoubleConverter().toJson(
        instance.filamentDiameter,
      ),
      'max_extrude_only_velocity': _$JsonConverterToJson<Object, double>(
        instance.maxExtrudeOnlyVelocity,
        const StringDoubleConverter().toJson,
      ),
      'max_extrude_only_accel': _$JsonConverterToJson<Object, double>(
        instance.maxExtrudeOnlyAccel,
        const StringDoubleConverter().toJson,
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
