// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'output_pin.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OutputPin _$OutputPinFromJson(Map<String, dynamic> json) => _OutputPin(
  name: json['name'] as String,
  value: json['value'] == null
      ? 0.0
      : const StringDoubleConverter().fromJson(json['value'] as Object),
);

Map<String, dynamic> _$OutputPinToJson(_OutputPin instance) =>
    <String, dynamic>{
      'name': instance.name,
      'value': const StringDoubleConverter().toJson(instance.value),
    };
