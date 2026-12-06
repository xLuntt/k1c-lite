// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_output.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigOutput _$ConfigOutputFromJson(Map<String, dynamic> json) =>
    _ConfigOutput(
      name: json['name'] as String,
      scale: json['scale'] == null
          ? 1
          : const StringDoubleConverter().fromJson(json['scale'] as Object),
      pwm: json['pwm'] as bool? ?? false,
    );

Map<String, dynamic> _$ConfigOutputToJson(_ConfigOutput instance) =>
    <String, dynamic>{
      'name': instance.name,
      'scale': const StringDoubleConverter().toJson(instance.scale),
      'pwm': instance.pwm,
    };
