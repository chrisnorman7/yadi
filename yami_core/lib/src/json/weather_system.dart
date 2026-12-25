import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/json/duration_converters.dart';
import 'package:yami_core/src/json/random_sound.dart';
import 'package:yami_core/src/json/sound_reference.dart';

part 'weather_system.g.dart';

/// A weather system in a game.
@JsonSerializable()
class WeatherSystem {
  /// Create an instance.
  const WeatherSystem({
    required this.id,
    this.minDuration = const Duration(minutes: 20),
    this.durationOffset = const Duration(minutes: 5),
    this.nextId,
    this.startSound,
    this.endSound,
    this.randomSounds = const [],
  });

  /// Create an instance from a JSON object.
  factory WeatherSystem.fromJson(Map<String, dynamic> json) =>
      _$WeatherSystemFromJson(json);

  /// The ID of this weather system.
  final String id;

  /// The minimum time this weather system will last.
  @DurationConverter()
  final Duration minDuration;

  /// The [Duration] to add to [minDuration] to get the time when this weather
  /// system will end.
  ///
  /// If [durationOffset] is `Duration.zero`, then the weather system will last
  /// exactly [minDuration].
  @DurationConverter()
  final Duration durationOffset;

  /// The ID of the weather system to occur after this one.
  ///
  /// For example, you might have "light_rain" as the precursor to `heavy_rain`,
  /// and `heavy_rain` to bring the game into `thunder`.
  ///
  /// If [nextId] == `null`, then a random weather system will be chosen.
  final String? nextId;

  /// The sound which will play when this weather system starts.
  final SoundReference? startSound;

  /// The sound which will play when this system changes.
  final SoundReference? endSound;

  /// Sounds to play at random points while this weather system is in play.
  final List<RandomSound> randomSounds;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$WeatherSystemToJson(this);
}
