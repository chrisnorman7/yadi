import 'dart:math';

import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/yami_core.dart';

part 'game_map.g.dart';

/// A game map.
///
/// [GameMap]s control which [WeatherSystem]s will be used, and which top-level
/// [Surface] will be used.
@JsonSerializable()
class GameMap {
  /// Create an instance.
  const GameMap({
    required this.id,
    required this.outerSurface,
    required this.weatherSystemIds,
    this.music,
    this.defaultFacing = 0,
    this.startX = 0,
    this.startY = 0,
    this.fadeIn = const Duration(seconds: 3),
    this.fadeOut = const Duration(seconds: 5),
  });

  /// Create an instance from a JSON object.
  factory GameMap.fromJson(Map<String, dynamic> json) =>
      _$GameMapFromJson(json);

  /// The ID of this map.
  final String id;

  /// The outer most [Surface] which makes up this map.
  final ChildSurface outerSurface;

  /// The minimum coordinates on this map.
  @JsonKey(includeFromJson: false, includeToJson: false)
  Point<int> get startCoordinates => Point(outerSurface.x, outerSurface.y);

  /// The ID's of the possible [WeatherSystem]s which will be used on this map.
  final List<String> weatherSystemIds;

  /// The music for this map.
  ///
  /// If [music] is `null`, then no music will be played.
  final SoundReference? music;

  /// The default direction for the player to face.
  final int defaultFacing;

  /// The starting x coordinate for players.
  final int startX;

  /// The starting y coordinate for players.
  final int startY;

  /// How quickly music and other sounds should fade in.
  @DurationConverter()
  final Duration fadeIn;

  /// How quickly music and other sounds should fade out.
  @DurationConverter()
  final Duration fadeOut;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$GameMapToJson(this);
}
