import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/json/_json.dart';

part 'game_map.g.dart';

/// A game map.
///
/// [GameMap]s control which [WeatherSystem]s will be used, and which top-level
/// [Surface] will be used.
@JsonSerializable()
class GameMap {
  /// Create an instance.
  const GameMap({
    required this.surfaceId,
    required this.id,
    required this.weatherSystemIds,
    this.music,
    this.offsetX = 0,
    this.offsetY = 0,
    this.defaultFacing = 0,
    this.startX = 0,
    this.startY = 0,
  });

  /// Create an instance from a JSON object.
  factory GameMap.fromJson(Map<String, dynamic> json) =>
      _$GameMapFromJson(json);

  /// The ID of this map.
  final String id;

  /// The ID of the top-level [Surface] which makes up this map.
  final String surfaceId;

  /// The ID's of the possible [WeatherSystem]s which will be used on this map.
  final List<String> weatherSystemIds;

  /// The music for this map.
  ///
  /// If [music] is `null`, then no music will be played.
  final SoundReference? music;

  /// The offset for the X coordinate of this map.
  final int offsetX;

  /// The offset for the Y coordinate of this map.
  final int offsetY;

  /// The default direction for the player to face.
  final int defaultFacing;

  /// The starting x coordinate for players.
  final int startX;

  /// The starting y coordinate for players.
  final int startY;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$GameMapToJson(this);
}
