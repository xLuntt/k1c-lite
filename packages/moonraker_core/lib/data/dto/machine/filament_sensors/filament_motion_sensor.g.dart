// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filament_motion_sensor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FilamentMotionSensor _$FilamentMotionSensorFromJson(
  Map<String, dynamic> json,
) => _FilamentMotionSensor(
  name: json['name'] as String,
  filamentDetected: json['filament_detected'] as bool? ?? true,
  enabled: json['enabled'] as bool? ?? false,
);

Map<String, dynamic> _$FilamentMotionSensorToJson(
  _FilamentMotionSensor instance,
) => <String, dynamic>{
  'name': instance.name,
  'filament_detected': instance.filamentDetected,
  'enabled': instance.enabled,
};
