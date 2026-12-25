// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random_sound.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RandomSound _$RandomSoundFromJson(Map<String, dynamic> json) => RandomSound(
  sound: SoundReference.fromJson(json['sound'] as String),
  minDuration: const DurationConverter().fromJson(
    json['minDuration'] as String,
  ),
  maxDuration: json['maxDuration'] == null
      ? Duration.zero
      : const DurationConverter().fromJson(json['maxDuration'] as String),
);

Map<String, dynamic> _$RandomSoundToJson(RandomSound instance) =>
    <String, dynamic>{
      'sound': instance.sound,
      'minDuration': const DurationConverter().toJson(instance.minDuration),
      'maxDuration': const DurationConverter().toJson(instance.maxDuration),
    };
