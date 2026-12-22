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
          : Duration(microseconds: (json['minDuration'] as num).toInt()),
      durationOffset: json['durationOffset'] == null
          ? Duration.zero
          : Duration(microseconds: (json['durationOffset'] as num).toInt()),
      nextId: json['nextId'] as String?,
      startSound: json['startSound'] == null
          ? null
          : SoundReference.fromJson(json['startSound'] as Map<String, dynamic>),
      endSound: json['endSound'] == null
          ? null
          : SoundReference.fromJson(json['endSound'] as Map<String, dynamic>),
      randomSounds:
          (json['randomSounds'] as List<dynamic>?)
              ?.map((e) => RandomSound.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$WeatherSystemToJson(WeatherSystem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'minDuration': instance.minDuration.inMicroseconds,
      'durationOffset': instance.durationOffset.inMicroseconds,
      'nextId': instance.nextId,
      'startSound': instance.startSound,
      'endSound': instance.endSound,
      'randomSounds': instance.randomSounds,
    };
