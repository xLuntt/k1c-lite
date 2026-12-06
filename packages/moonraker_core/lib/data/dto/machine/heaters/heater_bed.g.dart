// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'heater_bed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HeaterBed _$HeaterBedFromJson(Map<String, dynamic> json) => _HeaterBed(
  temperature: json['temperature'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['temperature'] as Object),
  target: json['target'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['target'] as Object),
  power: json['power'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['power'] as Object),
);

Map<String, dynamic> _$HeaterBedToJson(_HeaterBed instance) =>
    <String, dynamic>{
      'temperature': const StringDoubleConverter().toJson(instance.temperature),
      'target': const StringDoubleConverter().toJson(instance.target),
      'power': const StringDoubleConverter().toJson(instance.power),
    };
