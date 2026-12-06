// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'addressable_led.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AddressableLed _$AddressableLedFromJson(Map<String, dynamic> json) =>
    _AddressableLed(
      name: json['name'] as String,
      kind: $enumDecode(_$ConfigFileObjectIdentifiersEnumMap, json['kind']),
      pixels:
          (json['color_data'] as List<dynamic>?)
              ?.map(const PixelConverter().fromJson)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$AddressableLedToJson(_AddressableLed instance) =>
    <String, dynamic>{
      'name': instance.name,
      'kind': _$ConfigFileObjectIdentifiersEnumMap[instance.kind]!,
      'color_data': instance.pixels.map(const PixelConverter().toJson).toList(),
    };

const _$ConfigFileObjectIdentifiersEnumMap = {
  ConfigFileObjectIdentifiers.bed_mesh: 'bed_mesh',
  ConfigFileObjectIdentifiers.bed_screws: 'bed_screws',
  ConfigFileObjectIdentifiers.configfile: 'configfile',
  ConfigFileObjectIdentifiers.controller_fan: 'controller_fan',
  ConfigFileObjectIdentifiers.display_status: 'display_status',
  ConfigFileObjectIdentifiers.dotstar: 'dotstar',
  ConfigFileObjectIdentifiers.exclude_object: 'exclude_object',
  ConfigFileObjectIdentifiers.extruder: 'extruder',
  ConfigFileObjectIdentifiers.fan: 'fan',
  ConfigFileObjectIdentifiers.fan_generic: 'fan_generic',
  ConfigFileObjectIdentifiers.force_move: 'force_move',
  ConfigFileObjectIdentifiers.filament_motion_sensor: 'filament_motion_sensor',
  ConfigFileObjectIdentifiers.filament_switch_sensor: 'filament_switch_sensor',
  ConfigFileObjectIdentifiers.firmware_retraction: 'firmware_retraction',
  ConfigFileObjectIdentifiers.gcode_macro: 'gcode_macro',
  ConfigFileObjectIdentifiers.gcode_move: 'gcode_move',
  ConfigFileObjectIdentifiers.heater_bed: 'heater_bed',
  ConfigFileObjectIdentifiers.heater_fan: 'heater_fan',
  ConfigFileObjectIdentifiers.heater_generic: 'heater_generic',
  ConfigFileObjectIdentifiers.led: 'led',
  ConfigFileObjectIdentifiers.manual_probe: 'manual_probe',
  ConfigFileObjectIdentifiers.motion_report: 'motion_report',
  ConfigFileObjectIdentifiers.neopixel: 'neopixel',
  ConfigFileObjectIdentifiers.output_pin: 'output_pin',
  ConfigFileObjectIdentifiers.pca9533: 'pca9533',
  ConfigFileObjectIdentifiers.pca9632: 'pca9632',
  ConfigFileObjectIdentifiers.print_stats: 'print_stats',
  ConfigFileObjectIdentifiers.print_task_config: 'print_task_config',
  ConfigFileObjectIdentifiers.printer: 'printer',
  ConfigFileObjectIdentifiers.pwm_tool: 'pwm_tool',
  ConfigFileObjectIdentifiers.screws_tilt_adjust: 'screws_tilt_adjust',
  ConfigFileObjectIdentifiers.stepper: 'stepper',
  ConfigFileObjectIdentifiers.temperature_fan: 'temperature_fan',
  ConfigFileObjectIdentifiers.temperature_sensor: 'temperature_sensor',
  ConfigFileObjectIdentifiers.toolhead: 'toolhead',
  ConfigFileObjectIdentifiers.virtual_sdcard: 'virtual_sdcard',
  ConfigFileObjectIdentifiers.z_thermal_adjust: 'z_thermal_adjust',
  ConfigFileObjectIdentifiers.beacon: 'beacon',
  ConfigFileObjectIdentifiers.beacon_model: 'beacon_model',
};
