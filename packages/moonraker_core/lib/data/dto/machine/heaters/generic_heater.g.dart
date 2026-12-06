// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_heater.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GenericHeater _$GenericHeaterFromJson(Map<String, dynamic> json) =>
    _GenericHeater(
      name: json['name'] as String,
      temperature: json['temperature'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['temperature'] as Object,
            ),
      target: json['target'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['target'] as Object),
      power: json['power'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['power'] as Object),
    );

Map<String, dynamic> _$GenericHeaterToJson(_GenericHeater instance) =>
    <String, dynamic>{
      'name': instance.name,
      'temperature': const StringDoubleConverter().toJson(instance.temperature),
      'target': const StringDoubleConverter().toJson(instance.target),
      'power': const StringDoubleConverter().toJson(instance.power),
    };
