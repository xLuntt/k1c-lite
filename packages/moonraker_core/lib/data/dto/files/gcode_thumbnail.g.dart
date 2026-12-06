// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gcode_thumbnail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GCodeThumbnail _$GCodeThumbnailFromJson(Map<String, dynamic> json) =>
    _GCodeThumbnail(
      width: const StringIntegerConverter().fromJson(
        _potentiallyStringifiedIntegerToJson(json, 'width') as Object,
      ),
      height: const StringIntegerConverter().fromJson(
        _potentiallyStringifiedIntegerToJson(json, 'height') as Object,
      ),
      size: const StringIntegerConverter().fromJson(json['size'] as Object),
      relativePath: json['relative_path'] as String,
    );

Map<String, dynamic> _$GCodeThumbnailToJson(_GCodeThumbnail instance) =>
    <String, dynamic>{
      'width': const StringIntegerConverter().toJson(instance.width),
      'height': const StringIntegerConverter().toJson(instance.height),
      'size': const StringIntegerConverter().toJson(instance.size),
      'relative_path': instance.relativePath,
    };
