// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'display_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisplayStatus _$DisplayStatusFromJson(Map<String, dynamic> json) =>
    _DisplayStatus(
      progress: json['progress'] == null
          ? 0
          : const StringDoubleConverter().fromJson(json['progress'] as Object),
      message: json['message'] as String?,
    );

Map<String, dynamic> _$DisplayStatusToJson(_DisplayStatus instance) =>
    <String, dynamic>{
      'progress': const StringDoubleConverter().toJson(instance.progress),
      'message': instance.message,
    };
