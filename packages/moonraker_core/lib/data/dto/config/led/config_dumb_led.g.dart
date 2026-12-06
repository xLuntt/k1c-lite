// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_dumb_led.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigDumbLed _$ConfigDumbLedFromJson(
  Map<String, dynamic> json,
) => _ConfigDumbLed(
  name: json['name'] as String,
  redPin: json['red_pin'] as String?,
  greenPin: json['green_pin'] as String?,
  bluePin: json['blue_pin'] as String?,
  whitePin: json['white_pin'] as String?,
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

Map<String, dynamic> _$ConfigDumbLedToJson(
  _ConfigDumbLed instance,
) => <String, dynamic>{
  'name': instance.name,
  'red_pin': instance.redPin,
  'green_pin': instance.greenPin,
  'blue_pin': instance.bluePin,
  'white_pin': instance.whitePin,
  'initial_red': const StringDoubleConverter().toJson(instance.initialRed),
  'initial_green': const StringDoubleConverter().toJson(instance.initialGreen),
  'initial_blue': const StringDoubleConverter().toJson(instance.initialBlue),
  'initial_white': const StringDoubleConverter().toJson(instance.initialWhite),
};
