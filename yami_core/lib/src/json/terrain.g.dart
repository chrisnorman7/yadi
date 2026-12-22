// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terrain.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Terrain _$TerrainFromJson(Map<String, dynamic> json) => Terrain(
  id: json['id'] as String,
  stepLengths: Map<String, int>.from(json['stepLengths'] as Map),
  footstepIntervals: (json['footstepIntervals'] as Map<String, dynamic>).map(
    (k, e) => MapEntry(k, Duration(microseconds: (e as num).toInt())),
  ),
  canWalk: json['canWalk'] as bool? ?? true,
  canShoot: json['canShoot'] as bool? ?? true,
  footstepSounds:
      (json['footstepSounds'] as Map<String, dynamic>?)?.map(
        (k, e) =>
            MapEntry(k, SoundReference.fromJson(e as Map<String, dynamic>)),
      ) ??
      const {},
);

Map<String, dynamic> _$TerrainToJson(Terrain instance) => <String, dynamic>{
  'id': instance.id,
  'canWalk': instance.canWalk,
  'canShoot': instance.canShoot,
  'stepLengths': instance.stepLengths,
  'footstepSounds': instance.footstepSounds,
  'footstepIntervals': instance.footstepIntervals.map(
    (k, e) => MapEntry(k, e.inMicroseconds),
  ),
};
