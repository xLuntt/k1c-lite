// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'klipper.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KlipperInstance _$KlipperInstanceFromJson(Map<String, dynamic> json) =>
    _KlipperInstance(
      klippyConnected: json['klippy_connected'] as bool? ?? false,
      klippyState:
          $enumDecodeNullable(_$KlipperStateEnumMap, json['klippy_state']) ??
          KlipperState.disconnected,
      components:
          (json['components'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      registeredDirectories:
          (json['registered_directories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      warnings:
          (json['warnings'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      moonrakerVersion: _moonrakerFromVersion(json['moonraker_version']),
      klippyStateMessage: json['state_message'] as String?,
    );

Map<String, dynamic> _$KlipperInstanceToJson(_KlipperInstance instance) =>
    <String, dynamic>{
      'klippy_connected': instance.klippyConnected,
      'klippy_state': _$KlipperStateEnumMap[instance.klippyState]!,
      'components': instance.components,
      'registered_directories': instance.registeredDirectories,
      'warnings': instance.warnings,
      'moonraker_version': _moonrakerToVersion(instance.moonrakerVersion),
      'state_message': instance.klippyStateMessage,
    };

const _$KlipperStateEnumMap = {
  KlipperState.ready: 'ready',
  KlipperState.error: 'error',
  KlipperState.shutdown: 'shutdown',
  KlipperState.startup: 'startup',
  KlipperState.disconnected: 'disconnected',
  KlipperState.unauthorized: 'unauthorized',
  KlipperState.initializing: 'initializing',
};
