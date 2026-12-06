// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_roots.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FileRoot _$FileRootFromJson(Map<String, dynamic> json) => _FileRoot(
  name: json['name'] as String,
  path: json['path'] as String,
  permissions: json['permissions'] as String?,
);

Map<String, dynamic> _$FileRootToJson(_FileRoot instance) => <String, dynamic>{
  'name': instance.name,
  'path': instance.path,
  'permissions': instance.permissions,
};
