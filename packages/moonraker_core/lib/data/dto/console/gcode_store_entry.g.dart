// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gcode_store_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GcodeStoreEntry _$GcodeStoreEntryFromJson(Map<String, dynamic> json) =>
    _GcodeStoreEntry(
      message: json['message'] as String,
      type: $enumDecode(
        _$ConsoleEntryTypeEnumMap,
        _readEntryType(json, 'type'),
      ),
      time: const StringDoubleConverter().fromJson(json['time'] as Object),
    );

Map<String, dynamic> _$GcodeStoreEntryToJson(_GcodeStoreEntry instance) =>
    <String, dynamic>{
      'message': instance.message,
      'type': _$ConsoleEntryTypeEnumMap[instance.type]!,
      'time': const StringDoubleConverter().toJson(instance.time),
    };

const _$ConsoleEntryTypeEnumMap = {
  ConsoleEntryType.response: 'response',
  ConsoleEntryType.temperatureResponse: 'temperatureResponse',
  ConsoleEntryType.command: 'command',
  ConsoleEntryType.batchCommand: 'batchCommand',
};
