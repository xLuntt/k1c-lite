// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_heater_generic.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigHeaterGeneric _$ConfigHeaterGenericFromJson(
  Map<String, dynamic> json,
) => _ConfigHeaterGeneric(
  name: json['name'] as String,
  control: json['control'] as String?,
  heaterPin: json['heater_pin'] as String?,
  sensorPin: json['sensor_pin'] as String?,
  sensorType: json['sensor_type'] as String?,
  maxPower: _$JsonConverterFromJson<Object, double>(
    json['max_power'],
    const StringDoubleConverter().fromJson,
  ),
  maxTemp: const StringDoubleConverter().fromJson(json['max_temp'] as Object),
  minTemp: const StringDoubleConverter().fromJson(json['min_temp'] as Object),
);

Map<String, dynamic> _$ConfigHeaterGenericToJson(
  _ConfigHeaterGeneric instance,
) => <String, dynamic>{
  'name': instance.name,
  'control': instance.control,
  'heater_pin': instance.heaterPin,
  'sensor_pin': instance.sensorPin,
  'sensor_type': instance.sensorType,
  'max_power': _$JsonConverterToJson<Object, double>(
    instance.maxPower,
    const StringDoubleConverter().toJson,
  ),
  'max_temp': const StringDoubleConverter().toJson(instance.maxTemp),
  'min_temp': const StringDoubleConverter().toJson(instance.minTemp),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
