// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'folder.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Folder _$FolderFromJson(Map<String, dynamic> json) => _Folder(
  parentPath: json['parent_path'] as String,
  modified: const StringDoubleConverter().fromJson(json['modified'] as Object),
  name: json['dirname'] as String,
  size: const StringIntegerConverter().fromJson(json['size'] as Object),
  permissions: json['permissions'] as String? ?? '',
);

Map<String, dynamic> _$FolderToJson(_Folder instance) => <String, dynamic>{
  'parent_path': instance.parentPath,
  'modified': const StringDoubleConverter().toJson(instance.modified),
  'dirname': instance.name,
  'size': const StringIntegerConverter().toJson(instance.size),
  'permissions': instance.permissions,
};
