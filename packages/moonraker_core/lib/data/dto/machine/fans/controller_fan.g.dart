// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'controller_fan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ControllerFan _$ControllerFanFromJson(Map<String, dynamic> json) =>
    _ControllerFan(
      name: json['name'] as String,
      speed: json['speed'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['speed'] as Object),
      rpm: _$JsonConverterFromJson<Object, double>(
        json['rpm'],
        const StringDoubleConverter().fromJson,
      ),
    );

Map<String, dynamic> _$ControllerFanToJson(_ControllerFan instance) =>
    <String, dynamic>{
      'name': instance.name,
      'speed': const StringDoubleConverter().toJson(instance.speed),
      'rpm': _$JsonConverterToJson<Object, double>(
        instance.rpm,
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
