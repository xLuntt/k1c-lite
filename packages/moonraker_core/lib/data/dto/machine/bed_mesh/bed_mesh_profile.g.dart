// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bed_mesh_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BedMeshProfile _$BedMeshProfileFromJson(Map<String, dynamic> json) =>
    _BedMeshProfile(
      name: json['name'] as String,
      points:
          (json['points'] as List<dynamic>?)
              ?.map(
                (e) => (e as List<dynamic>)
                    .map((e) => (e as num).toDouble())
                    .toList(),
              )
              .toList() ??
          const [],
      meshParams: BedMeshParams.fromJson(
        json['mesh_params'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$BedMeshProfileToJson(_BedMeshProfile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'points': instance.points,
      'mesh_params': instance.meshParams.toJson(),
    };

_BedMeshParams _$BedMeshParamsFromJson(Map<String, dynamic> json) =>
    _BedMeshParams(
      minX: const StringDoubleConverter().fromJson(json['min_x'] as Object),
      maxX: const StringDoubleConverter().fromJson(json['max_x'] as Object),
      minY: const StringDoubleConverter().fromJson(json['min_y'] as Object),
      maxY: const StringDoubleConverter().fromJson(json['max_y'] as Object),
      xCount: (json['x_count'] as num).toInt(),
      yCount: (json['y_count'] as num).toInt(),
      meshXPPS: (json['mesh_x_pps'] as num).toInt(),
      meshYPPS: (json['mesh_y_pps'] as num).toInt(),
      algo: json['algo'] as String,
      tension: const StringDoubleConverter().fromJson(
        json['tension'] as Object,
      ),
    );

Map<String, dynamic> _$BedMeshParamsToJson(_BedMeshParams instance) =>
    <String, dynamic>{
      'min_x': const StringDoubleConverter().toJson(instance.minX),
      'max_x': const StringDoubleConverter().toJson(instance.maxX),
      'min_y': const StringDoubleConverter().toJson(instance.minY),
      'max_y': const StringDoubleConverter().toJson(instance.maxY),
      'x_count': instance.xCount,
      'y_count': instance.yCount,
      'mesh_x_pps': instance.meshXPPS,
      'mesh_y_pps': instance.meshYPPS,
      'algo': instance.algo,
      'tension': const StringDoubleConverter().toJson(instance.tension),
    };
