// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_heater_bed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigHeaterBed _$ConfigHeaterBedFromJson(
  Map<String, dynamic> json,
) => _ConfigHeaterBed(
  heaterPin: json['heater_pin'] as String?,
  sensorType: json['sensor_type'] as String?,
  sensorPin: json['sensor_pin'] as String?,
  control: json['control'] as String?,
  minTemp: const StringDoubleConverter().fromJson(json['min_temp'] as Object),
  maxTemp: const StringDoubleConverter().fromJson(json['max_temp'] as Object),
  maxPower: json['max_power'] == null
      ? 1
      : const StringDoubleConverter().fromJson(json['max_power'] as Object),
);

Map<String, dynamic> _$ConfigHeaterBedToJson(_ConfigHeaterBed instance) =>
    <String, dynamic>{
      'heater_pin': instance.heaterPin,
      'sensor_type': instance.sensorType,
      'sensor_pin': instance.sensorPin,
      'control': instance.control,
      'min_temp': const StringDoubleConverter().toJson(instance.minTemp),
      'max_temp': const StringDoubleConverter().toJson(instance.maxTemp),
      'max_power': const StringDoubleConverter().toJson(instance.maxPower),
    };
