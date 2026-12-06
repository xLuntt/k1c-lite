// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screws_tilt_adjust.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScrewsTiltAdjust _$ScrewsTiltAdjustFromJson(Map<String, dynamic> json) =>
    _ScrewsTiltAdjust(
      error: json['error'] as bool? ?? false,
      maxDeviation: _$JsonConverterFromJson<double, double>(
        (json['max_deviation'] as num?)?.toDouble(),
        const Double3PrecisionConverter().fromJson,
      ),
      results: json['results'] == null
          ? const []
          : _parseResults(json['results']),
    );

Map<String, dynamic> _$ScrewsTiltAdjustToJson(_ScrewsTiltAdjust instance) =>
    <String, dynamic>{
      'error': instance.error,
      'max_deviation': _$JsonConverterToJson<double, double>(
        instance.maxDeviation,
        const Double3PrecisionConverter().toJson,
      ),
      'results': _deparseResults(instance.results),
    };

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
