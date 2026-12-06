// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_action_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FileActionResponse _$FileActionResponseFromJson(Map<String, dynamic> json) =>
    _FileActionResponse(
      action: $enumDecode(_$FileActionEnumMap, json['action']),
      item: FileItem.fromJson(json['item'] as Map<String, dynamic>),
      sourceItem: json['source_item'] == null
          ? null
          : FileItem.fromJson(json['source_item'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FileActionResponseToJson(_FileActionResponse instance) =>
    <String, dynamic>{
      'action': _$FileActionEnumMap[instance.action]!,
      'item': instance.item,
      'source_item': instance.sourceItem,
    };

const _$FileActionEnumMap = {
  FileAction.create_file: 'create_file',
  FileAction.create_dir: 'create_dir',
  FileAction.delete_file: 'delete_file',
  FileAction.delete_dir: 'delete_dir',
  FileAction.move_file: 'move_file',
  FileAction.move_dir: 'move_dir',
  FileAction.modify_file: 'modify_file',
  FileAction.root_update: 'root_update',
  FileAction.zip_files: 'zip_files',
};
