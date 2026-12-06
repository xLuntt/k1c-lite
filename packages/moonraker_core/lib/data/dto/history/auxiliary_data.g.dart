// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auxiliary_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuxiliaryData _$AuxiliaryDataFromJson(Map<String, dynamic> json) =>
    _AuxiliaryData(
      provider: json['provider'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      value: json['value'],
      units: json['units'] as String?,
    );

Map<String, dynamic> _$AuxiliaryDataToJson(_AuxiliaryData instance) =>
    <String, dynamic>{
      'provider': instance.provider,
      'name': instance.name,
      'description': instance.description,
      'value': instance.value,
      'units': instance.units,
    };
