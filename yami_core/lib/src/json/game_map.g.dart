// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_map.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameMap _$GameMapFromJson(Map<String, dynamic> json) => GameMap(
  surfaceId: json['surfaceId'] as String,
  id: json['id'] as String,
  weatherSystemIds: (json['weatherSystemIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  offsetX: (json['offsetX'] as num?)?.toInt() ?? 0,
  offsetY: (json['offsetY'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$GameMapToJson(GameMap instance) => <String, dynamic>{
  'id': instance.id,
  'surfaceId': instance.surfaceId,
  'weatherSystemIds': instance.weatherSystemIds,
  'offsetX': instance.offsetX,
  'offsetY': instance.offsetY,
};
