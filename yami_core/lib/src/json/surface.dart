import 'package:json_annotation/json_annotation.dart';
import 'package:yami_core/src/json/_json.dart';

part 'surface.g.dart';

/// A surface on a map.
@JsonSerializable()
class Surface {
  /// Create an instance.
  const Surface({
    required this.id,
    required this.terrainId,
    this.label = 'Untitled surface',
    this.maxX = 100,
    this.maxY = 100,
    this.children = const [],
    this.ambiances = const {},
    this.defaultAmbiance,
  });

  /// Create an instance from a JSON object.
  factory Surface.fromJson(Map<String, dynamic> json) =>
      _$SurfaceFromJson(json);

  /// The ID of this surface.
  final String id;

  /// The ID of the terrain which makes up this surface.
  final String terrainId;

  /// The label for this surface.
  final String label;

  /// The maximum x coordinate of this surface.
  final int maxX;

  /// The maximum y coordinate of this surface.
  final int maxY;

  /// The children of this surface.
  final List<ChildSurface> children;

  /// The ambiances for this surface.
  ///
  /// The keys of [ambiances] are the ID's of [WeatherSystem]s. If the current
  /// [WeatherSystem] is not found in the [ambiances] map, then
  /// [defaultAmbiance] will be played.
  final Map<String, SoundReference> ambiances;

  /// The default ambiance.
  ///
  /// If [defaultAmbiance] is `null`, and the ID of the current [WeatherSystem]
  /// is not found in [ambiances] then this [Surface] will have no ambiance.
  final SoundReference? defaultAmbiance;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$SurfaceToJson(this);
}
