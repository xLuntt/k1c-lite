// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'power_device.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PowerDevice _$PowerDeviceFromJson(Map<String, dynamic> json) => _PowerDevice(
  name: json['device'] as String,
  status: $enumDecode(_$PowerStateEnumMap, json['status']),
  type: $enumDecode(
    _$PowerDeviceTypeEnumMap,
    json['type'],
    unknownValue: PowerDeviceType.gpio,
  ),
  lockedWhilePrinting: json['locked_while_printing'] as bool? ?? false,
);

Map<String, dynamic> _$PowerDeviceToJson(_PowerDevice instance) =>
    <String, dynamic>{
      'device': instance.name,
      'status': _$PowerStateEnumMap[instance.status]!,
      'type': _$PowerDeviceTypeEnumMap[instance.type]!,
      'locked_while_printing': instance.lockedWhilePrinting,
    };

const _$PowerStateEnumMap = {
  PowerState.on: 'on',
  PowerState.off: 'off',
  PowerState.error: 'error',
  PowerState.unknown: 'unknown',
  PowerState.unavailable: 'unavailable',
  PowerState.init: 'init',
};

const _$PowerDeviceTypeEnumMap = {
  PowerDeviceType.gpio: 'gpio',
  PowerDeviceType.klipper_device: 'klipper_device',
  PowerDeviceType.rf: 'rf',
  PowerDeviceType.tplink_smartplug: 'tplink_smartplug',
  PowerDeviceType.tasmota: 'tasmota',
  PowerDeviceType.shelly: 'shelly',
  PowerDeviceType.homeseer: 'homeseer',
  PowerDeviceType.homeassistant: 'homeassistant',
  PowerDeviceType.loxonev1: 'loxonev1',
  PowerDeviceType.smartthings: 'smartthings',
  PowerDeviceType.mqtt: 'mqtt',
  PowerDeviceType.hue: 'hue',
  PowerDeviceType.http: 'http',
};
