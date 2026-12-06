// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'layer_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LayerInfo _$LayerInfoFromJson(Map<String, dynamic> json) => _LayerInfo(
  currentLayer: _$JsonConverterFromJson<Object, int>(
    json['current_layer'],
    const StringIntegerConverter().fromJson,
  ),
  totalLayer: _$JsonConverterFromJson<Object, int>(
    json['total_layer'],
    const StringIntegerConverter().fromJson,
  ),
);

Map<String, dynamic> _$LayerInfoToJson(_LayerInfo instance) =>
    <String, dynamic>{
      'current_layer': _$JsonConverterToJson<Object, int>(
        instance.currentLayer,
        const StringIntegerConverter().toJson,
      ),
      'total_layer': _$JsonConverterToJson<Object, int>(
        instance.totalLayer,
        const StringIntegerConverter().toJson,
      ),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
