// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_pwm_tool.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigPwmTool _$ConfigPwmToolFromJson(Map<String, dynamic> json) =>
    _ConfigPwmTool(
      name: json['name'] as String,
      scale: json['scale'] == null
          ? 1
          : const StringDoubleConverter().fromJson(json['scale'] as Object),
      pwm: json['pwm'] as bool? ?? false,
    );

Map<String, dynamic> _$ConfigPwmToolToJson(_ConfigPwmTool instance) =>
    <String, dynamic>{
      'name': instance.name,
      'scale': const StringDoubleConverter().toJson(instance.scale),
      'pwm': instance.pwm,
    };
