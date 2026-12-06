// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_neopixel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigNeopixel _$ConfigNeopixelFromJson(
  Map<String, dynamic> json,
) => _ConfigNeopixel(
  name: json['name'] as String,
  pin: json['pin'] as String?,
  chainCount: _$JsonConverterFromJson<Object, int>(
    json['chain_count'],
    const StringIntegerConverter().fromJson,
  ),
  colorOrder: json['color_order'] == null
      ? 'RGB'
      : versionedColorOrder(json['color_order']),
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

Map<String, dynamic> _$ConfigNeopixelToJson(
  _ConfigNeopixel instance,
) => <String, dynamic>{
  'name': instance.name,
  'pin': instance.pin,
  'chain_count': _$JsonConverterToJson<Object, int>(
    instance.chainCount,
    const StringIntegerConverter().toJson,
  ),
  'color_order': instance.colorOrder,
  'initial_red': const StringDoubleConverter().toJson(instance.initialRed),
  'initial_green': const StringDoubleConverter().toJson(instance.initialGreen),
  'initial_blue': const StringDoubleConverter().toJson(instance.initialBlue),
  'initial_white': const StringDoubleConverter().toJson(instance.initialWhite),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
