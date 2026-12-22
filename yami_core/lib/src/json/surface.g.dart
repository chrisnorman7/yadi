// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'surface.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Surface _$SurfaceFromJson(Map<String, dynamic> json) => Surface(
  id: json['id'] as String,
  terrainId: json['terrainId'] as String,
  label: json['label'] as String,
  maxX: (json['maxX'] as num).toInt(),
  maxY: (json['maxY'] as num).toInt(),
);

Map<String, dynamic> _$SurfaceToJson(Surface instance) => <String, dynamic>{
  'id': instance.id,
  'terrainId': instance.terrainId,
  'label': instance.label,
  'maxX': instance.maxX,
  'maxY': instance.maxY,
};
