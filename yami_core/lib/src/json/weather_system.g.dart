// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_system.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherSystem _$WeatherSystemFromJson(Map<String, dynamic> json) =>
    WeatherSystem(
      id: json['id'] as String,
      minDuration: json['minDuration'] == null
          ? const Duration(minutes: 20)
          : const DurationConverter().fromJson(json['minDuration'] as String),
      durationOffset: json['durationOffset'] == null
          ? const Duration(minutes: 5)
          : const DurationConverter().fromJson(
              json['durationOffset'] as String,
            ),
      nextId: json['nextId'] as String?,
      startSound: json['startSound'] == null
          ? null
          : SoundReference.fromJson(json['startSound'] as String),
      endSound: json['endSound'] == null
          ? null
          : SoundReference.fromJson(json['endSound'] as String),
      randomSounds:
          (json['randomSounds'] as List<dynamic>?)
              ?.map((e) => RandomSound.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$WeatherSystemToJson(
  WeatherSystem instance,
) => <String, dynamic>{
  'id': instance.id,
  'minDuration': const DurationConverter().toJson(instance.minDuration),
  'durationOffset': const DurationConverter().toJson(instance.durationOffset),
  'nextId': instance.nextId,
  'startSound': instance.startSound,
  'endSound': instance.endSound,
  'randomSounds': instance.randomSounds,
};
