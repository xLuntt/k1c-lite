// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_screws_tilt_adjust.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigScrewsTiltAdjust _$ConfigScrewsTiltAdjustFromJson(
  Map<String, dynamic> json,
) => _ConfigScrewsTiltAdjust(
  screwThread: json['screw_thread'] as String? ?? 'CW-M3',
  horizontalMoveZ: json['horizontal_move_z'] == null
      ? 5
      : const StringDoubleConverter().fromJson(
          json['horizontal_move_z'] as Object,
        ),
  speed: json['speed'] == null
      ? 50
      : const StringDoubleConverter().fromJson(json['speed'] as Object),
  screws: (readScrewList(json, 'screws') as List<dynamic>)
      .map((e) => ConfigScrew.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ConfigScrewsTiltAdjustToJson(
  _ConfigScrewsTiltAdjust instance,
) => <String, dynamic>{
  'screw_thread': instance.screwThread,
  'horizontal_move_z': const StringDoubleConverter().toJson(
    instance.horizontalMoveZ,
  ),
  'speed': const StringDoubleConverter().toJson(instance.speed),
  'screws': instance.screws,
};
