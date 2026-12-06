// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exclude_object.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExcludeObject _$ExcludeObjectFromJson(Map<String, dynamic> json) =>
    _ExcludeObject(
      currentObject: json['current_object'] as String?,
      excludedObjects:
          (json['excluded_objects'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      objects:
          (json['objects'] as List<dynamic>?)
              ?.map((e) => ParsedObject.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ExcludeObjectToJson(_ExcludeObject instance) =>
    <String, dynamic>{
      'current_object': instance.currentObject,
      'excluded_objects': instance.excludedObjects,
      'objects': instance.objects.map((e) => e.toJson()).toList(),
    };

_ParsedObject _$ParsedObjectFromJson(Map<String, dynamic> json) =>
    _ParsedObject(
      name: json['name'] as String,
      center: const Vector2Converter().fromJson(json['center'] as List?),
      polygons:
          (json['polygon'] as List<dynamic>?)
              ?.map((e) => const Vector2Converter().fromJson(e as List?))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ParsedObjectToJson(
  _ParsedObject instance,
) => <String, dynamic>{
  'name': instance.name,
  'center': const Vector2Converter().toJson(instance.center),
  'polygon': instance.polygons.map(const Vector2Converter().toJson).toList(),
};
