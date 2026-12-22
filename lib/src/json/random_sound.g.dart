// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'random_sound.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RandomSound _$RandomSoundFromJson(Map<String, dynamic> json) => RandomSound(
  sound: SoundReference.fromJson(json['sound'] as Map<String, dynamic>),
  minDuration: Duration(microseconds: (json['minDuration'] as num).toInt()),
  maxDuration: json['maxDuration'] == null
      ? Duration.zero
      : Duration(microseconds: (json['maxDuration'] as num).toInt()),
);

Map<String, dynamic> _$RandomSoundToJson(RandomSound instance) =>
    <String, dynamic>{
      'sound': instance.sound,
      'minDuration': instance.minDuration.inMicroseconds,
      'maxDuration': instance.maxDuration.inMicroseconds,
    };
