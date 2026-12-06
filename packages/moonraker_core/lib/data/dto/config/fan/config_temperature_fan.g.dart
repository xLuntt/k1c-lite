// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_temperature_fan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigTemperatureFan _$ConfigTemperatureFanFromJson(
  Map<String, dynamic> json,
) => _ConfigTemperatureFan(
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
  minTemp: json['min_temp'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['min_temp'] as Object),
  maxTemp: json['max_temp'] == null
      ? 50
      : const StringDoubleConverter().fromJson(json['max_temp'] as Object),
  targetTemp: json['target_temp'] == null
      ? 40
      : const StringDoubleConverter().fromJson(json['target_temp'] as Object),
  maxSpeed: json['max_speed'] == null
      ? 1
      : const StringDoubleConverter().fromJson(json['max_speed'] as Object),
  minSpeed: json['min_speed'] == null
      ? 0.3
      : const StringDoubleConverter().fromJson(json['min_speed'] as Object),
);

Map<String, dynamic> _$ConfigTemperatureFanToJson(
  _ConfigTemperatureFan instance,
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
  'min_temp': const StringDoubleConverter().toJson(instance.minTemp),
  'max_temp': const StringDoubleConverter().toJson(instance.maxTemp),
  'target_temp': const StringDoubleConverter().toJson(instance.targetTemp),
  'max_speed': const StringDoubleConverter().toJson(instance.maxSpeed),
  'min_speed': const StringDoubleConverter().toJson(instance.minSpeed),
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
