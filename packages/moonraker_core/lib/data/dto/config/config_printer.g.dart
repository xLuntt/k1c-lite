// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_printer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigPrinter _$ConfigPrinterFromJson(Map<String, dynamic> json) =>
    _ConfigPrinter(
      kinematics: json['kinematics'] as String,
      maxVelocity: _$JsonConverterFromJson<Object, double>(
        json['max_velocity'],
        const StringDoubleConverter().fromJson,
      ),
      maxAccel: _$JsonConverterFromJson<Object, double>(
        json['max_accel'],
        const StringDoubleConverter().fromJson,
      ),
      maxAccelToDecel: _$JsonConverterFromJson<Object, double>(
        _calculateMaxAccelToDecel(json, 'max_accel_to_decel'),
        const StringDoubleConverter().fromJson,
      ),
      squareCornerVelocity: json['square_corner_velocity'] == null
          ? 5
          : const StringDoubleConverter().fromJson(
              json['square_corner_velocity'] as Object,
            ),
    );

Map<String, dynamic> _$ConfigPrinterToJson(_ConfigPrinter instance) =>
    <String, dynamic>{
      'kinematics': instance.kinematics,
      'max_velocity': _$JsonConverterToJson<Object, double>(
        instance.maxVelocity,
        const StringDoubleConverter().toJson,
      ),
      'max_accel': _$JsonConverterToJson<Object, double>(
        instance.maxAccel,
        const StringDoubleConverter().toJson,
      ),
      'max_accel_to_decel': _$JsonConverterToJson<Object, double>(
        instance.maxAccelToDecel,
        const StringDoubleConverter().toJson,
      ),
      'square_corner_velocity': const StringDoubleConverter().toJson(
        instance.squareCornerVelocity,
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
