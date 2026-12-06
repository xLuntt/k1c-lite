// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motion_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MotionReport _$MotionReportFromJson(Map<String, dynamic> json) =>
    _MotionReport(
      livePosition:
          (json['live_position'] as List<dynamic>?)
              ?.map((e) => const StringDoubleConverter().fromJson(e as Object))
              .toList() ??
          const [0.0, 0.0, 0.0, 0.0],
      liveVelocity: json['live_velocity'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['live_velocity'] as Object,
            ),
      liveExtruderVelocity: json['live_extruder_velocity'] == null
          ? 0
          : const StringDoubleConverter().fromJson(
              json['live_extruder_velocity'] as Object,
            ),
    );

Map<String, dynamic> _$MotionReportToJson(
  _MotionReport instance,
) => <String, dynamic>{
  'live_position': instance.livePosition
      .map(const StringDoubleConverter().toJson)
      .toList(),
  'live_velocity': const StringDoubleConverter().toJson(instance.liveVelocity),
  'live_extruder_velocity': const StringDoubleConverter().toJson(
    instance.liveExtruderVelocity,
  ),
};
