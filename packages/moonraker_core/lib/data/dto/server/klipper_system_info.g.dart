// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'klipper_system_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KlipperSystemInfo _$KlipperSystemInfoFromJson(Map<String, dynamic> json) =>
    _KlipperSystemInfo(
      availableServices:
          (json['available_services'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      serviceState: json['service_state'] == null
          ? const <String, ServiceStatus>{}
          : _parseServiceStatus(json['service_state']),
      productInfo: json['product_info'] == null
          ? null
          : ProductInfo.fromJson(json['product_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$KlipperSystemInfoToJson(_KlipperSystemInfo instance) =>
    <String, dynamic>{
      'available_services': instance.availableServices,
      'service_state': _serializeServiceStatus(instance.serviceState),
      'product_info': instance.productInfo,
    };
