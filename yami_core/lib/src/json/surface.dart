import 'package:json_annotation/json_annotation.dart';

part 'surface.g.dart';

/// A surface on a map.
@JsonSerializable()
class Surface {
  /// Create an instance.
  const Surface({
    required this.id,
    required this.terrainId,
    required this.label,
    required this.maxX,
    required this.maxY,
  });

  /// Create an instance from a JSON object.
  factory Surface.fromJson(Map<String, dynamic> json) =>
      _$SurfaceFromJson(json);

  /// The ID of this surface.
  final String id;

  /// The ID of the terrain which makes up this surface.
  final String terrainId;

  /// The label for this surface.
  ///
  /// The [label] will be spoken when the player enters this surface.
  final String label;

  /// The maximum x coordinate of this surface.
  final int maxX;

  /// The maximum y coordinate of this surface.
  final int maxY;

  /// Convert an instance to JSON.
  Map<String, dynamic> toJson() => _$SurfaceToJson(this);
}
