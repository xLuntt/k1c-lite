// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'z_thermal_adjust.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ZThermalAdjust _$ZThermalAdjustFromJson(Map<String, dynamic> json) =>
    _ZThermalAdjust(
      enabled: json['enabled'] as bool? ?? false,
      temperature: json['temperature'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['temperature'] as Object,
            ),
      measuredMinTemp: json['measured_min_temp'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['measured_min_temp'] as Object,
            ),
      measuredMaxTemp: json['measured_max_temp'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['measured_max_temp'] as Object,
            ),
      currentZAdjust: json['current_z_adjust'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['current_z_adjust'] as Object,
            ),
      zAdjustRefTemperature: json['z_adjust_ref_temperature'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['z_adjust_ref_temperature'] as Object,
            ),
    );

Map<String, dynamic> _$ZThermalAdjustToJson(_ZThermalAdjust instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'temperature': const StringDoubleConverter().toJson(instance.temperature),
      'measured_min_temp': const StringDoubleConverter().toJson(
        instance.measuredMinTemp,
      ),
      'measured_max_temp': const StringDoubleConverter().toJson(
        instance.measuredMaxTemp,
      ),
      'current_z_adjust': const StringDoubleConverter().toJson(
        instance.currentZAdjust,
      ),
      'z_adjust_ref_temperature': const StringDoubleConverter().toJson(
        instance.zAdjustRefTemperature,
      ),
    };
