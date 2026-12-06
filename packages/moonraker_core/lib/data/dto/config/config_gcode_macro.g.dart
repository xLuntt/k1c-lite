// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_gcode_macro.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigGcodeMacro _$ConfigGcodeMacroFromJson(Map<String, dynamic> json) =>
    _ConfigGcodeMacro(
      macroName: json['name'] as String,
      gcode: json['gcode'] as String,
      description: json['description'] as String?,
      params: _readValue(json, 'params') == null
          ? const {}
          : _parseParams(_readValue(json, 'params') as String),
    );

Map<String, dynamic> _$ConfigGcodeMacroToJson(_ConfigGcodeMacro instance) =>
    <String, dynamic>{
      'name': instance.macroName,
      'gcode': instance.gcode,
      'description': instance.description,
    };
