// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'temperature_fan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TemperatureFan _$TemperatureFanFromJson(Map<String, dynamic> json) =>
    _TemperatureFan(
      name: json['name'] as String,
      speed: json['speed'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['speed'] as Object),
      rpm: _$JsonConverterFromJson<Object, double>(
        json['rpm'],
        const StringDoubleConverter().fromJson,
      ),
      temperature: json['temperature'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['temperature'] as Object,
            ),
      target: json['target'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['target'] as Object),
    );

Map<String, dynamic> _$TemperatureFanToJson(_TemperatureFan instance) =>
    <String, dynamic>{
      'name': instance.name,
      'speed': const StringDoubleConverter().toJson(instance.speed),
      'rpm': _$JsonConverterToJson<Object, double>(
        instance.rpm,
        const StringDoubleConverter().toJson,
      ),
      'temperature': const StringDoubleConverter().toJson(instance.temperature),
      'target': const StringDoubleConverter().toJson(instance.target),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
