// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'extruder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Extruder _$ExtruderFromJson(Map<String, dynamic> json) => _Extruder(
  num: const StringIntegerConverter().fromJson(json['num'] as Object),
  temperature: json['temperature'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['temperature'] as Object),
  target: json['target'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['target'] as Object),
  pressureAdvance: json['pressure_advance'] == null
      ? 0
      : const StringDoubleConverter().fromJson(
          json['pressure_advance'] as Object,
        ),
  smoothTime: json['smooth_time'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['smooth_time'] as Object),
  power: json['power'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['power'] as Object),
  state: $enumDecodeNullable(_$U1ExtruderStateEnumMap, json['state']),
);

Map<String, dynamic> _$ExtruderToJson(_Extruder instance) => <String, dynamic>{
  'num': const StringIntegerConverter().toJson(instance.num),
  'temperature': const StringDoubleConverter().toJson(instance.temperature),
  'target': const StringDoubleConverter().toJson(instance.target),
  'pressure_advance': const StringDoubleConverter().toJson(
    instance.pressureAdvance,
  ),
  'smooth_time': const StringDoubleConverter().toJson(instance.smoothTime),
  'power': const StringDoubleConverter().toJson(instance.power),
  'state': _$U1ExtruderStateEnumMap[instance.state],
};

const _$U1ExtruderStateEnumMap = {
  U1ExtruderState.activate: 'ACTIVATE',
  U1ExtruderState.parked: 'PARKED',
  U1ExtruderState.unknown: 'UNKNOWN',
};
