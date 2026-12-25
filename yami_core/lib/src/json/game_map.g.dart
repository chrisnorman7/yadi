// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_map.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameMap _$GameMapFromJson(Map<String, dynamic> json) => GameMap(
  id: json['id'] as String,
  outerSurface: ChildSurface.fromJson(
    json['outerSurface'] as Map<String, dynamic>,
  ),
  weatherSystemIds: (json['weatherSystemIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  music: json['music'] == null
      ? null
      : SoundReference.fromJson(json['music'] as String),
  defaultFacing: (json['defaultFacing'] as num?)?.toInt() ?? 0,
  startX: (json['startX'] as num?)?.toInt() ?? 0,
  startY: (json['startY'] as num?)?.toInt() ?? 0,
  fadeIn: json['fadeIn'] == null
      ? const Duration(seconds: 3)
      : const DurationConverter().fromJson(json['fadeIn'] as String),
  fadeOut: json['fadeOut'] == null
      ? const Duration(seconds: 5)
      : const DurationConverter().fromJson(json['fadeOut'] as String),
);

Map<String, dynamic> _$GameMapToJson(GameMap instance) => <String, dynamic>{
  'id': instance.id,
  'outerSurface': instance.outerSurface,
  'weatherSystemIds': instance.weatherSystemIds,
  'music': instance.music,
  'defaultFacing': instance.defaultFacing,
  'startX': instance.startX,
  'startY': instance.startY,
  'fadeIn': const DurationConverter().toJson(instance.fadeIn),
  'fadeOut': const DurationConverter().toJson(instance.fadeOut),
};
