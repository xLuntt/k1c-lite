// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_dotstar.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigDotstar _$ConfigDotstarFromJson(
  Map<String, dynamic> json,
) => _ConfigDotstar(
  name: json['name'] as String,
  dataPin: json['data_pin'] as String?,
  clockPin: json['clock_pin'] as String?,
  chainCount: _$JsonConverterFromJson<Object, int>(
    json['chain_count'],
    const StringIntegerConverter().fromJson,
  ),
  initialRed: json['initial_red'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_red'] as Object),
  initialGreen: json['initial_green'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_green'] as Object),
  initialBlue: json['initial_blue'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['initial_blue'] as Object),
);

Map<String, dynamic> _$ConfigDotstarToJson(
  _ConfigDotstar instance,
) => <String, dynamic>{
  'name': instance.name,
  'data_pin': instance.dataPin,
  'clock_pin': instance.clockPin,
  'chain_count': _$JsonConverterToJson<Object, int>(
    instance.chainCount,
    const StringIntegerConverter().toJson,
  ),
  'initial_red': const StringDoubleConverter().toJson(instance.initialRed),
  'initial_green': const StringDoubleConverter().toJson(instance.initialGreen),
  'initial_blue': const StringDoubleConverter().toJson(instance.initialBlue),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
