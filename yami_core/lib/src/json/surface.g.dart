// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surface.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Surface _$SurfaceFromJson(Map<String, dynamic> json) => Surface(
  id: json['id'] as String,
  terrainId: json['terrainId'] as String,
  label: json['label'] as String? ?? 'Untitled surface',
  maxX: (json['maxX'] as num?)?.toInt() ?? 100,
  maxY: (json['maxY'] as num?)?.toInt() ?? 100,
  children:
      (json['children'] as List<dynamic>?)
          ?.map((e) => ChildSurface.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  ambiances:
      (json['ambiances'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, SoundReference.fromJson(e as String)),
      ) ??
      const {},
  defaultAmbiance: json['defaultAmbiance'] == null
      ? null
      : SoundReference.fromJson(json['defaultAmbiance'] as String),
);

Map<String, dynamic> _$SurfaceToJson(Surface instance) => <String, dynamic>{
  'id': instance.id,
  'terrainId': instance.terrainId,
  'label': instance.label,
  'maxX': instance.maxX,
  'maxY': instance.maxY,
  'children': instance.children,
  'ambiances': instance.ambiances,
  'defaultAmbiance': instance.defaultAmbiance,
};
