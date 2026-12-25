import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/yami_core.dart';

part 'terrain.g.dart';

/// A piece of terrain.
@JsonSerializable()
class Terrain {
  /// Create an instance.
  const Terrain({
    required this.id,
    this.stepLengths = const {},
    this.defaultStepLength = 1.0,
    this.stepIntervals = const {},
    this.defaultStepInterval = const Duration(milliseconds: 500),
    this.canWalk = true,
    this.canShoot = true,
    this.footstepSounds = const {},
    this.defaultFootstepSound,
  });

  /// Create an instance from a JSON object.
  factory Terrain.fromJson(Map<String, dynamic> json) =>
      _$TerrainFromJson(json);

  /// The ID of the terrain.
  final String id;

  /// Whether players can walk on tiles of this type.
  ///
  /// If [canWalk] is `false`, the player will hear the footstep sound as they
  /// try and enter the tile.
  final bool canWalk;

  /// Whether weapons fire can pass through this terrain.
  ///
  /// If [canShoot] is `false`, weapons fire will stop when hitting tiles of
  /// this type, even if [canWalk] is `true`.
  final bool canShoot;

  /// How far the player will travel in a step when they traverse tiles made
  /// from this terrain.
  ///
  /// The step length will depend on which weather system is being used.
  ///
  /// The keys for the [stepLengths] map are ID's of [WeatherSystem]s.
  ///
  /// If the ID of the current [WeatherSystem ] cannot be found in
  /// [stepLengths], then [defaultStepLength] will be used.
  final Map<String, double> stepLengths;

  /// The default step length to use.
  final double defaultStepLength;

  /// The footsteps for tiles of this terrain type, depending on the current
  /// [WeatherSystem].
  ///
  /// The keys of the [footstepSounds] map are the ID's of [WeatherSystem]s.
  ///
  /// If the ID of the current [WeatherSystem] cannot be found in
  /// [footstepSounds], then [defaultFootstepSound] will be used.
  final Map<String, SoundReference> footstepSounds;

  /// The default footstep sound.
  ///
  /// If [defaultFootstepSound] is `null`, and the ID of the current
  /// [WeatherSystem] cannot be found in [footstepSounds], then this terrain
  /// will be silent.
  final SoundReference? defaultFootstepSound;

  /// How often the player can move, depending on [WeatherSystem].
  ///
  /// The keys of [stepIntervals] are the ID of [WeatherSystem]s.
  ///
  /// If the ID of the current [WeatherSystem ] cannot be found in
  /// [stepIntervals], then [defaultStepInterval] will be used.
  @DurationMapConverter()
  final Map<String, Duration> stepIntervals;

  /// The default step interval.
  @DurationConverter()
  final Duration defaultStepInterval;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$TerrainToJson(this);

  /// Get the footstep length for the given [weatherSystem].
  ///
  /// If [weatherSystem] is not found in [stepLengths], then [defaultStepLength]
  /// will be returned.
  double getStepLength(WeatherSystem weatherSystem) =>
      stepLengths[weatherSystem.id] ?? defaultStepLength;

  /// Get the step interval for the given [weatherSystem].
  ///
  /// If [weatherSystem] is not found in [stepIntervals], then
  /// [defaultStepInterval] will be returned.
  Duration getStepInterval(WeatherSystem weatherSystem) =>
      stepIntervals[weatherSystem.id] ?? defaultStepInterval;

  /// Get the correct footstep sound for the given [weatherSystem].
  ///
  /// If [weatherSystem] is not found in [footstepSounds], then
  /// [defaultFootstepSound] will be returned.
  SoundReference? getFootstepSound(WeatherSystem weatherSystem) =>
      footstepSounds[weatherSystem.id] ?? defaultFootstepSound;
}
