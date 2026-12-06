// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filament_switch_sensor.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FilamentSwitchSensor _$FilamentSwitchSensorFromJson(
  Map<String, dynamic> json,
) => _FilamentSwitchSensor(
  name: json['name'] as String,
  filamentDetected: json['filament_detected'] as bool? ?? true,
  enabled: json['enabled'] as bool? ?? false,
);

Map<String, dynamic> _$FilamentSwitchSensorToJson(
  _FilamentSwitchSensor instance,
) => <String, dynamic>{
  'name': instance.name,
  'filament_detected': instance.filamentDetected,
  'enabled': instance.enabled,
};
