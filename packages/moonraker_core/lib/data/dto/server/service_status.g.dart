// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_status.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceStatus _$ServiceStatusFromJson(Map<String, dynamic> json) =>
    _ServiceStatus(
      name: json['name'] as String,
      activeState: $enumDecode(
        _$ServiceStateEnumMap,
        json['active_state'],
        unknownValue: ServiceState.unknown,
      ),
      subState: json['sub_state'] as String,
    );

Map<String, dynamic> _$ServiceStatusToJson(_ServiceStatus instance) =>
    <String, dynamic>{
      'active_state': _$ServiceStateEnumMap[instance.activeState]!,
      'sub_state': instance.subState,
    };

const _$ServiceStateEnumMap = {
  ServiceState.active: 'active',
  ServiceState.deactivating: 'deactivating',
  ServiceState.inactive: 'inactive',
  ServiceState.unknown: 'unknown',
};
