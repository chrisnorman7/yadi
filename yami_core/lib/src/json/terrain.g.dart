// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'terrain.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Terrain _$TerrainFromJson(Map<String, dynamic> json) => Terrain(
  id: json['id'] as String,
  stepLengths:
      (json['stepLengths'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ) ??
      const {},
  defaultStepLength: (json['defaultStepLength'] as num?)?.toDouble() ?? 1.0,
  stepIntervals: json['stepIntervals'] == null
      ? const {}
      : const DurationMapConverter().fromJson(
          json['stepIntervals'] as Map<String, dynamic>,
        ),
  defaultStepInterval: json['defaultStepInterval'] == null
      ? const Duration(milliseconds: 500)
      : const DurationConverter().fromJson(
          json['defaultStepInterval'] as String,
        ),
  canWalk: json['canWalk'] as bool? ?? true,
  canShoot: json['canShoot'] as bool? ?? true,
  footstepSounds:
      (json['footstepSounds'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, SoundReference.fromJson(e as String)),
      ) ??
      const {},
  defaultFootstepSound: json['defaultFootstepSound'] == null
      ? null
      : SoundReference.fromJson(json['defaultFootstepSound'] as String),
);

Map<String, dynamic> _$TerrainToJson(Terrain instance) => <String, dynamic>{
  'id': instance.id,
  'canWalk': instance.canWalk,
  'canShoot': instance.canShoot,
  'stepLengths': instance.stepLengths,
  'defaultStepLength': instance.defaultStepLength,
  'footstepSounds': instance.footstepSounds,
  'defaultFootstepSound': instance.defaultFootstepSound,
  'stepIntervals': const DurationMapConverter().toJson(instance.stepIntervals),
  'defaultStepInterval': const DurationConverter().toJson(
    instance.defaultStepInterval,
  ),
};
