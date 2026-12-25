import 'package:yami_core/yami_core.dart';

/// A tile on a [GameMap].
class GameMapTile {
  /// Create an instance.
  const GameMapTile({required this.surfaces, required this.terrains});

  /// The list of surface spans which cover the coordinates of this tile.
  final List<SurfaceSpan> surfaces;

  /// The terrain types used by [surfaces].
  final Set<Terrain> terrains;

  /// Get a unique ID for this tile.
  String get id => surfaces.map((span) => span.surface.id).join('/');

  /// Get the ambiances for the given [weatherSystem].
  List<SoundReference> getAmbiances(WeatherSystem weatherSystem) => surfaces
      .map(
        (span) =>
            span.surface.ambiances[weatherSystem.id] ??
            span.surface.defaultAmbiance,
      )
      .whereType<SoundReference>()
      .toList();

  /// Get the terrain from the last entry in [surfaces] from the [terrains]
  /// list.
  Terrain get terrain =>
      terrains.firstWhere((t) => t.id == surfaces.last.surface.terrainId);
}
