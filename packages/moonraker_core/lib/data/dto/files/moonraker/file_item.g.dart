// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FileItem _$FileItemFromJson(Map<String, dynamic> json) => _FileItem(
  path: json['path'] as String,
  root: json['root'] as String,
  size: _$JsonConverterFromJson<Object, int>(
    json['size'],
    const StringIntegerConverter().fromJson,
  ),
  modified: _$JsonConverterFromJson<Object, double>(
    json['modified'],
    const StringDoubleConverter().fromJson,
  ),
  permissions: json['permissions'] as String?,
);

Map<String, dynamic> _$FileItemToJson(_FileItem instance) => <String, dynamic>{
  'path': instance.path,
  'root': instance.root,
  'size': _$JsonConverterToJson<Object, int>(
    instance.size,
    const StringIntegerConverter().toJson,
  ),
  'modified': _$JsonConverterToJson<Object, double>(
    instance.modified,
    const StringDoubleConverter().toJson,
  ),
  'permissions': instance.permissions,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
