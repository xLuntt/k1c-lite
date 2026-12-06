// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_pca_led.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigPcaLed _$ConfigPcaLedFromJson(
  Map<String, dynamic> json,
) => _ConfigPcaLed(
  name: json['name'] as String,
  initialRed: json['initial_red'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_red'] as Object),
  initialGreen: json['initial_green'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_green'] as Object),
  initialBlue: json['initial_blue'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_blue'] as Object),
  initialWhite: json['initial_white'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_white'] as Object),
);

Map<String, dynamic> _$ConfigPcaLedToJson(
  _ConfigPcaLed instance,
) => <String, dynamic>{
  'name': instance.name,
  'initial_red': const StringDoubleConverter().toJson(instance.initialRed),
  'initial_green': const StringDoubleConverter().toJson(instance.initialGreen),
  'initial_blue': const StringDoubleConverter().toJson(instance.initialBlue),
  'initial_white': const StringDoubleConverter().toJson(instance.initialWhite),
};
