// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firmware_retraction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FirmwareRetraction _$FirmwareRetractionFromJson(Map<String, dynamic> json) =>
    _FirmwareRetraction(
      retractLength: const StringDoubleConverter().fromJson(
        json['retract_length'] as Object,
      ),
      retractSpeed: const StringDoubleConverter().fromJson(
        json['retract_speed'] as Object,
      ),
      unretractExtraLength: const StringDoubleConverter().fromJson(
        json['unretract_extra_length'] as Object,
      ),
      unretractSpeed: const StringDoubleConverter().fromJson(
        json['unretract_speed'] as Object,
      ),
    );

Map<String, dynamic> _$FirmwareRetractionToJson(
  _FirmwareRetraction instance,
) => <String, dynamic>{
  'retract_length': const StringDoubleConverter().toJson(
    instance.retractLength,
  ),
  'retract_speed': const StringDoubleConverter().toJson(instance.retractSpeed),
  'unretract_extra_length': const StringDoubleConverter().toJson(
    instance.unretractExtraLength,
  ),
  'unretract_speed': const StringDoubleConverter().toJson(
    instance.unretractSpeed,
  ),
};
