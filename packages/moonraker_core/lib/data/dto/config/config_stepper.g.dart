// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_stepper.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigStepper _$ConfigStepperFromJson(
  Map<String, dynamic> json,
) => _ConfigStepper(
  name: json['name'] as String,
  stepPin: json['step_pin'] as String?,
  dirPin: json['dir_pin'] as String?,
  enablePin: json['enable_pin'] as String?,
  rotationDistance: _$JsonConverterFromJson<Object, int>(
    json['rotation_distance'],
    const StringIntegerConverter().fromJson,
  ),
  microsteps: _$JsonConverterFromJson<Object, int>(
    json['microsteps'],
    const StringIntegerConverter().fromJson,
  ),
  fullStepsPerRotation: json['full_steps_per_rotation'] == null
      ? 200
      : const StringIntegerConverter().fromJson(
          json['full_steps_per_rotation'] as Object,
        ),
  gearRatio: json['gear_ratio'] == null
      ? const []
      : _unpackGearRatio(json['gear_ratio'] as List),
  endstopPin: json['endstop_pin'] as String?,
  positionMin: json['position_min'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['position_min'] as Object),
  positionEndstop: _$JsonConverterFromJson<Object, double>(
    json['position_endstop'],
    const StringDoubleConverter().fromJson,
  ),
  positionMax: _$JsonConverterFromJson<Object, double>(
    json['position_max'],
    const StringDoubleConverter().fromJson,
  ),
  homingSpeed: json['homing_speed'] == null
      ? 5
      : const StringDoubleConverter().fromJson(json['homing_speed'] as Object),
  homingRetractDist: json['homing_retract_dist'] == null
      ? 5
      : const StringDoubleConverter().fromJson(
          json['homing_retract_dist'] as Object,
        ),
  homingRetractSpeed: _$JsonConverterFromJson<Object, double>(
    json['homing_retract_speed'],
    const StringDoubleConverter().fromJson,
  ),
  secondHomingSpeed:
      _$JsonConverterFromJson<Object, double>(
        json['second_homing_speed'],
        const StringDoubleConverter().fromJson,
      ) ??
      2.5,
  homingPositiveDir: json['homing_positive_dir'] as bool? ?? false,
);

Map<String, dynamic> _$ConfigStepperToJson(
  _ConfigStepper instance,
) => <String, dynamic>{
  'name': instance.name,
  'step_pin': instance.stepPin,
  'dir_pin': instance.dirPin,
  'enable_pin': instance.enablePin,
  'rotation_distance': _$JsonConverterToJson<Object, int>(
    instance.rotationDistance,
    const StringIntegerConverter().toJson,
  ),
  'microsteps': _$JsonConverterToJson<Object, int>(
    instance.microsteps,
    const StringIntegerConverter().toJson,
  ),
  'full_steps_per_rotation': const StringIntegerConverter().toJson(
    instance.fullStepsPerRotation,
  ),
  'gear_ratio': instance.gearRatio
      .map(const StringIntegerConverter().toJson)
      .toList(),
  'endstop_pin': instance.endstopPin,
  'position_min': const StringDoubleConverter().toJson(instance.positionMin),
  'position_endstop': _$JsonConverterToJson<Object, double>(
    instance.positionEndstop,
    const StringDoubleConverter().toJson,
  ),
  'position_max': _$JsonConverterToJson<Object, double>(
    instance.positionMax,
    const StringDoubleConverter().toJson,
  ),
  'homing_speed': const StringDoubleConverter().toJson(instance.homingSpeed),
  'homing_retract_dist': const StringDoubleConverter().toJson(
    instance.homingRetractDist,
  ),
  'homing_retract_speed': _$JsonConverterToJson<Object, double>(
    instance.homingRetractSpeed,
    const StringDoubleConverter().toJson,
  ),
  'second_homing_speed': _$JsonConverterToJson<Object, double>(
    instance.secondHomingSpeed,
    const StringDoubleConverter().toJson,
  ),
  'homing_positive_dir': instance.homingPositiveDir,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
