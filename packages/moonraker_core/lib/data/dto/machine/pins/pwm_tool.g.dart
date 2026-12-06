// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pwm_tool.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PwmTool _$PwmToolFromJson(Map<String, dynamic> json) => _PwmTool(
  name: json['name'] as String,
  value: json['value'] == null
      ? 0.0
      : const StringDoubleConverter().fromJson(json['value'] as Object),
);

Map<String, dynamic> _$PwmToolToJson(_PwmTool instance) => <String, dynamic>{
  'name': instance.name,
  'value': const StringDoubleConverter().toJson(instance.value),
};
