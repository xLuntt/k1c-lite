// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'manual_probe.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ManualProbe _$ManualProbeFromJson(Map<String, dynamic> json) => _ManualProbe(
  isActive: json['is_active'] as bool? ?? false,
  zPosition: _$JsonConverterFromJson<double, double>(
    (json['z_position'] as num?)?.toDouble(),
    const Double3PrecisionConverter().fromJson,
  ),
  zPositionUpper: _$JsonConverterFromJson<double, double>(
    (json['z_position_upper'] as num?)?.toDouble(),
    const Double3PrecisionConverter().fromJson,
  ),
  zPositionLower: _$JsonConverterFromJson<double, double>(
    (json['z_position_lower'] as num?)?.toDouble(),
    const Double3PrecisionConverter().fromJson,
  ),
);

Map<String, dynamic> _$ManualProbeToJson(_ManualProbe instance) =>
    <String, dynamic>{
      'is_active': instance.isActive,
      'z_position': _$JsonConverterToJson<double, double>(
        instance.zPosition,
        const Double3PrecisionConverter().toJson,
      ),
      'z_position_upper': _$JsonConverterToJson<double, double>(
        instance.zPositionUpper,
        const Double3PrecisionConverter().toJson,
      ),
      'z_position_lower': _$JsonConverterToJson<double, double>(
        instance.zPositionLower,
        const Double3PrecisionConverter().toJson,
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
