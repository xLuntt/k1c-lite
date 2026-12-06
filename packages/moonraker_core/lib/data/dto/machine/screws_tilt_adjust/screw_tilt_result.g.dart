// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'screw_tilt_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ScrewTiltResult _$ScrewTiltResultFromJson(Map<String, dynamic> json) =>
    _ScrewTiltResult(
      screw: json['screw'] as String,
      z: const Double4PrecisionConverter().fromJson(
        (json['z'] as num).toDouble(),
      ),
      sign: json['sign'] as String,
      adjust: json['adjust'] as String,
      isBase: json['is_base'] as bool? ?? false,
    );

Map<String, dynamic> _$ScrewTiltResultToJson(_ScrewTiltResult instance) =>
    <String, dynamic>{
      'screw': instance.screw,
      'z': const Double4PrecisionConverter().toJson(instance.z),
      'sign': instance.sign,
      'adjust': instance.adjust,
      'is_base': instance.isBase,
    };
