// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generic_file.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GenericFile _$GenericFileFromJson(Map<String, dynamic> json) => _GenericFile(
  name: json['filename'] as String,
  parentPath: json['parentPath'] as String,
  modified: const StringDoubleConverter().fromJson(json['modified'] as Object),
  size: const StringIntegerConverter().fromJson(json['size'] as Object),
  permissions: json['permissions'] as String? ?? '',
);

Map<String, dynamic> _$GenericFileToJson(_GenericFile instance) =>
    <String, dynamic>{
      'filename': instance.name,
      'parentPath': instance.parentPath,
      'modified': const StringDoubleConverter().toJson(instance.modified),
      'size': const StringIntegerConverter().toJson(instance.size),
      'permissions': instance.permissions,
    };
