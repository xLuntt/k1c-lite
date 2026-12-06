// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_controller_fan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigControllerFan _$ConfigControllerFanFromJson(
  Map<String, dynamic> json,
) => _ConfigControllerFan(
  name: json['name'] as String,
  pin: json['pin'] as String?,
  maxPower: json['max_power'] == null
      ? 1
      : const StringDoubleConverter().fromJson(json['max_power'] as Object),
  shutdownSpeed: json['shutdown_speed'] == null
      ? 0
      : const StringDoubleConverter().fromJson(
          json['shutdown_speed'] as Object,
        ),
  cycleTime: json['cycle_time'] == null
      ? 0.010
      : const StringDoubleConverter().fromJson(json['cycle_time'] as Object),
  hardwarePwm: json['hardware_pwm'] as bool? ?? false,
  kickStartTime: json['kick_start_time'] == null
      ? 0.100
      : const StringDoubleConverter().fromJson(
          json['kick_start_time'] as Object,
        ),
  offBelow: json['off_below'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['off_below'] as Object),
  tachometerPin: json['tachometer_pin'] as String?,
  tachometerPpr:
      _$JsonConverterFromJson<Object, int>(
        json['tachometer_ppr'],
        const StringIntegerConverter().fromJson,
      ) ??
      2,
  tachometerPollInterval:
      _$JsonConverterFromJson<Object, double>(
        json['tachometer_poll_interval'],
        const StringDoubleConverter().fromJson,
      ) ??
      0.0015,
  enablePin: json['enable_pin'] as String?,
  fanSpeed: json['fan_speed'] == null
      ? 1
      : const StringDoubleConverter().fromJson(json['fan_speed'] as Object),
  idleTimeout: json['idle_timeout'] == null
      ? 30
      : const StringIntegerConverter().fromJson(json['idle_timeout'] as Object),
  idleSpeed: json['idle_speed'] == null
      ? 1.0
      : const StringDoubleConverter().fromJson(json['idle_speed'] as Object),
  heater:
      (json['heater'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  stepper:
      (json['stepper'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$ConfigControllerFanToJson(
  _ConfigControllerFan instance,
) => <String, dynamic>{
  'name': instance.name,
  'pin': instance.pin,
  'max_power': const StringDoubleConverter().toJson(instance.maxPower),
  'shutdown_speed': const StringDoubleConverter().toJson(
    instance.shutdownSpeed,
  ),
  'cycle_time': const StringDoubleConverter().toJson(instance.cycleTime),
  'hardware_pwm': instance.hardwarePwm,
  'kick_start_time': const StringDoubleConverter().toJson(
    instance.kickStartTime,
  ),
  'off_below': const StringDoubleConverter().toJson(instance.offBelow),
  'tachometer_pin': instance.tachometerPin,
  'tachometer_ppr': _$JsonConverterToJson<Object, int>(
    instance.tachometerPpr,
    const StringIntegerConverter().toJson,
  ),
  'tachometer_poll_interval': _$JsonConverterToJson<Object, double>(
    instance.tachometerPollInterval,
    const StringDoubleConverter().toJson,
  ),
  'enable_pin': instance.enablePin,
  'fan_speed': const StringDoubleConverter().toJson(instance.fanSpeed),
  'idle_timeout': const StringIntegerConverter().toJson(instance.idleTimeout),
  'idle_speed': const StringDoubleConverter().toJson(instance.idleSpeed),
  'heater': instance.heater,
  'stepper': instance.stepper,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
