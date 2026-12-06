// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bed_mesh.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BedMesh _$BedMeshFromJson(Map<String, dynamic> json) => _BedMesh(
  profileName: _profileName(json, 'profile_name') as String?,
  meshMin: _readCord(json, 'mesh_min') == null
      ? (0, 0)
      : _bypass(_readCord(json, 'mesh_min')),
  meshMax: _readCord(json, 'mesh_max') == null
      ? (0, 0)
      : _bypass(_readCord(json, 'mesh_max')),
  probedMatrix:
      (json['probed_matrix'] as List<dynamic>?)
          ?.map(
            (e) => (e as List<dynamic>)
                .map((e) => const StringDoubleConverter().fromJson(e as Object))
                .toList(),
          )
          .toList() ??
      const [],
  meshMatrix:
      (json['mesh_matrix'] as List<dynamic>?)
          ?.map(
            (e) => (e as List<dynamic>)
                .map((e) => const StringDoubleConverter().fromJson(e as Object))
                .toList(),
          )
          .toList() ??
      const [],
  profiles: json['profiles'] == null
      ? const []
      : _parseProfiles(json['profiles'] as Map),
);

Map<String, dynamic> _$BedMeshToJson(_BedMesh instance) => <String, dynamic>{
  'profile_name': instance.profileName,
  'mesh_min': _writeMeshCords(instance.meshMin),
  'mesh_max': _writeMeshCords(instance.meshMax),
  'probed_matrix': instance.probedMatrix
      .map((e) => e.map(const StringDoubleConverter().toJson).toList())
      .toList(),
  'mesh_matrix': instance.meshMatrix
      .map((e) => e.map(const StringDoubleConverter().toJson).toList())
      .toList(),
  'profiles': _deparseProfiles(instance.profiles),
};
