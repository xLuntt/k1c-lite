// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gcode_move.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GCodeMove _$GCodeMoveFromJson(Map<String, dynamic> json) => _GCodeMove(
  speedFactor: json['speed_factor'] == null
      ? 0
      : const Double2PrecisionConverter().fromJson(
          (json['speed_factor'] as num).toDouble(),
        ),
  speed: json['speed'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['speed'] as Object),
  extrudeFactor: json['extrude_factor'] == null
      ? 0
      : const Double2PrecisionConverter().fromJson(
          (json['extrude_factor'] as num).toDouble(),
        ),
  absoluteCoordinates: json['absolute_coordinates'] as bool? ?? false,
  absoluteExtrude: json['absolute_extrude'] as bool? ?? false,
  homingOrigin:
      (json['homing_origin'] as List<dynamic>?)
          ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
          .toList() ??
      const [0.0, 0.0, 0.0, 0.0],
  position:
      (json['position'] as List<dynamic>?)
          ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
          .toList() ??
      const [0.0, 0.0, 0.0, 0.0],
  gcodePosition:
      (json['gcode_position'] as List<dynamic>?)
          ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
          .toList() ??
      const [0.0, 0.0, 0.0, 0.0],
);

Map<String, dynamic> _$GCodeMoveToJson(_GCodeMove instance) =>
    <String, dynamic>{
      'speed_factor': const Double2PrecisionConverter().toJson(
        instance.speedFactor,
      ),
      'speed': const StringDoubleConverter().toJson(instance.speed),
      'extrude_factor': const Double2PrecisionConverter().toJson(
        instance.extrudeFactor,
      ),
      'absolute_coordinates': instance.absoluteCoordinates,
      'absolute_extrude': instance.absoluteExtrude,
      'homing_origin': instance.homingOrigin
          .map(const StringDoubleConverter().toJson)
          .toList(),
      'position': instance.position
          .map(const StringDoubleConverter().toJson)
          .toList(),
      'gcode_position': instance.gcodePosition
          .map(const StringDoubleConverter().toJson)
          .toList(),
    };
