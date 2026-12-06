// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bed_screw.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BedScrew _$BedScrewFromJson(Map<String, dynamic> json) => _BedScrew(
  isActive: json['is_active'] as bool? ?? false,
  state: $enumDecodeNullable(_$BedScrewModeEnumMap, json['state']),
  acceptedScrews: json['accepted_screws'] == null
      ? 0
      : const StringIntegerConverter().fromJson(
          json['accepted_screws'] as Object,
        ),
  currentScrew: json['current_screw'] == null
      ? 0
      : const StringIntegerConverter().fromJson(
          json['current_screw'] as Object,
        ),
);

Map<String, dynamic> _$BedScrewToJson(_BedScrew instance) => <String, dynamic>{
  'is_active': instance.isActive,
  'state': _$BedScrewModeEnumMap[instance.state],
  'accepted_screws': const StringIntegerConverter().toJson(
    instance.acceptedScrews,
  ),
  'current_screw': const StringIntegerConverter().toJson(instance.currentScrew),
};

const _$BedScrewModeEnumMap = {
  BedScrewMode.adjust: 'adjust',
  BedScrewMode.fine: 'fine',
};
