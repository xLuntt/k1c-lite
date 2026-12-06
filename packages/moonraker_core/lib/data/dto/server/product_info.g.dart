// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductInfo _$ProductInfoFromJson(Map<String, dynamic> json) => _ProductInfo(
  machineType: json['machine_type'] as String,
  nozzleDiameter: (json['nozzle_diameter'] as List<dynamic>)
      .map((e) => (e as num).toDouble())
      .toList(),
  serialNumber: json['serial_number'] as String,
  deviceName: json['device_name'] as String,
  firmwareVersion: json['firmware_version'] as String,
  softwareVersion: json['software_version'] as String,
);

Map<String, dynamic> _$ProductInfoToJson(_ProductInfo instance) =>
    <String, dynamic>{
      'machine_type': instance.machineType,
      'nozzle_diameter': instance.nozzleDiameter,
      'serial_number': instance.serialNumber,
      'device_name': instance.deviceName,
      'firmware_version': instance.firmwareVersion,
      'software_version': instance.softwareVersion,
    };
