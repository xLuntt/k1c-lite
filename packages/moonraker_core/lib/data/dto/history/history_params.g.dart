// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HistoryParams _$HistoryParamsFromJson(Map<String, dynamic> json) =>
    _HistoryParams(
      start: const StringIntegerConverter().fromJson(json['start'] as Object),
      limit: const StringIntegerConverter().fromJson(json['limit'] as Object),
      since: _$JsonConverterFromJson<num, DateTime>(
        json['since'],
        const UnixDateTimeConverter().fromJson,
      ),
      before: _$JsonConverterFromJson<num, DateTime>(
        json['before'],
        const UnixDateTimeConverter().fromJson,
      ),
      order: $enumDecode(_$SortKindEnumMap, json['order']),
    );

Map<String, dynamic> _$HistoryParamsToJson(_HistoryParams instance) =>
    <String, dynamic>{
      'start': const StringIntegerConverter().toJson(instance.start),
      'limit': const StringIntegerConverter().toJson(instance.limit),
      'since': _$JsonConverterToJson<num, DateTime>(
        instance.since,
        const UnixDateTimeConverter().toJson,
      ),
      'before': _$JsonConverterToJson<num, DateTime>(
        instance.before,
        const UnixDateTimeConverter().toJson,
      ),
      'order': _$SortKindEnumMap[instance.order]!,
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

const _$SortKindEnumMap = {
  SortKind.ascending: 'asc',
  SortKind.descending: 'desc',
};

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
