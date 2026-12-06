// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'virtual_sd_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VirtualSdCard _$VirtualSdCardFromJson(Map<String, dynamic> json) =>
    _VirtualSdCard(
      progress: json['progress'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['progress'] as Object),
      isActive: json['is_active'] as bool? ?? false,
      filePosition: json['file_position'] == null
          ? 0
          : const StringIntegerConverter().fromJson(
              json['file_position'] as Object,
            ),
      layer: json['layer'] == null
          ? -1
          : const StringIntegerConverter().fromJson(json['layer'] as Object),
    );

Map<String, dynamic> _$VirtualSdCardToJson(
  _VirtualSdCard instance,
) => <String, dynamic>{
  'progress': const StringDoubleConverter().toJson(instance.progress),
  'is_active': instance.isActive,
  'file_position': const StringIntegerConverter().toJson(instance.filePosition),
  'layer': const StringIntegerConverter().toJson(instance.layer),
};
