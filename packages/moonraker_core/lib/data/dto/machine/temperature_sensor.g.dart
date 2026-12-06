// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temperature_sensor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TemperatureSensor _$TemperatureSensorFromJson(Map<String, dynamic> json) =>
    _TemperatureSensor(
      name: json['name'] as String,
      temperature: json['temperature'] == null
          ? 0.0
          : const StringDoubleConverter().fromJson(
              json['temperature'] as Object,
            ),
      measuredMinTemp: json['measured_min_temp'] == null
          ? 0.0
          : const StringDoubleConverter().fromJson(
              json['measured_min_temp'] as Object,
            ),
      measuredMaxTemp: json['measured_max_temp'] == null
          ? 0.0
          : const StringDoubleConverter().fromJson(
              json['measured_max_temp'] as Object,
            ),
    );

Map<String, dynamic> _$TemperatureSensorToJson(_TemperatureSensor instance) =>
    <String, dynamic>{
      'name': instance.name,
      'temperature': const StringDoubleConverter().toJson(instance.temperature),
      'measured_min_temp': const StringDoubleConverter().toJson(
        instance.measuredMinTemp,
      ),
      'measured_max_temp': const StringDoubleConverter().toJson(
        instance.measuredMaxTemp,
      ),
    };
