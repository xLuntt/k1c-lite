// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_bed_screws.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ConfigBedScrews _$ConfigBedScrewsFromJson(
  Map<String, dynamic> json,
) => _ConfigBedScrews(
  horizontalMoveZ: json['horizontal_move_z'] == null
      ? 5
      : const StringDoubleConverter().fromJson(
          json['horizontal_move_z'] as Object,
        ),
  probeHeight: json['probe_height'] == null
      ? 0
      : const StringDoubleConverter().fromJson(json['probe_height'] as Object),
  probeSpeed: json['probe_speed'] == null
      ? 50
      : const StringDoubleConverter().fromJson(json['probe_speed'] as Object),
  speed: json['speed'] == null
      ? 5
      : const StringDoubleConverter().fromJson(json['speed'] as Object),
  screws: (readScrewList(json, 'screws') as List<dynamic>)
      .map((e) => ConfigScrew.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ConfigBedScrewsToJson(
  _ConfigBedScrews instance,
) => <String, dynamic>{
  'horizontal_move_z': const StringDoubleConverter().toJson(
    instance.horizontalMoveZ,
  ),
  'probe_height': const StringDoubleConverter().toJson(instance.probeHeight),
  'probe_speed': const StringDoubleConverter().toJson(instance.probeSpeed),
  'speed': const StringDoubleConverter().toJson(instance.speed),
  'screws': instance.screws,
};
