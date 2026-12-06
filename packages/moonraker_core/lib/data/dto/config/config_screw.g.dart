// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_screw.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigScrew _$ConfigScrewFromJson(Map<String, dynamic> json) => _ConfigScrew(
  index: const StringIntegerConverter().fromJson(json['index'] as Object),
  name: json['name'] as String,
  position: (json['position'] as List<dynamic>)
      .map((e) => const StringDoubleConverter().fromJson(e as Object))
      .toList(),
  finePosition: (json['fine_adjust'] as List<dynamic>?)
      ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
      .toList(),
);

Map<String, dynamic> _$ConfigScrewToJson(_ConfigScrew instance) =>
    <String, dynamic>{
      'index': const StringIntegerConverter().toJson(instance.index),
      'name': instance.name,
      'position': instance.position
          .map(const StringDoubleConverter().toJson)
          .toList(),
      'fine_adjust': instance.finePosition
          ?.map(const StringDoubleConverter().toJson)
          .toList(),
    };
