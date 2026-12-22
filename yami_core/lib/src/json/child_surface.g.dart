// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_surface.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChildSurface _$ChildSurfaceFromJson(Map<String, dynamic> json) => ChildSurface(
  id: json['id'] as String,
  x: (json['x'] as num?)?.toInt() ?? 0,
  y: (json['y'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ChildSurfaceToJson(ChildSurface instance) =>
    <String, dynamic>{'id': instance.id, 'x': instance.x, 'y': instance.y};
