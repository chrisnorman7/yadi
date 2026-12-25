import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/json/duration_converters.dart';
import 'package:yami_core/src/json/sound_reference.dart';

part 'random_sound.g.dart';

/// A sound to play at a random point.
@JsonSerializable()
class RandomSound {
  /// Create an instance.
  const RandomSound({
    required this.sound,
    required this.minDuration,
    this.maxDuration = Duration.zero,
  });

  /// Create an instance from a JSON object.
  factory RandomSound.fromJson(Map<String, dynamic> json) =>
      _$RandomSoundFromJson(json);

  /// The sound to play.
  final SoundReference sound;

  /// The minimum time after which this sound will play.
  @DurationConverter()
  final Duration minDuration;

  /// The maximum duration after which this sound will play.
  ///
  /// If [maxDuration] is `null`, then the sound will play after exactly
  /// [minDuration].
  @DurationConverter()
  final Duration maxDuration;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$RandomSoundToJson(this);
}
