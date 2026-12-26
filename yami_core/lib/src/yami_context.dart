import 'dart:convert';
import 'dart:math';

import 'package:path/path.dart' as path;
import 'package:yami_core/yami_core.dart';
import 'package:yaml/yaml.dart';

/// The type of a function which provides a list of ID's.
///
/// In a real app, the ID's will be either a filename (like
/// `maps/station/terrains/sand.yaml`), or an asset key in a Flutter app.
typedef GetIds = List<String> Function();

/// The type of a function which returns the contents of a single file.
typedef FileLoader = String Function(String id);

/// Convert [yaml] to a [Map].
Map<String, dynamic> yamlToMap(String yaml) {
  final document = loadYaml(yaml);
  final json = jsonEncode(document);
  final map = jsonDecode(json);
  return map as Map<String, dynamic>;
}

/// Using [loadFile], get a string which can be passed through [yamlToMap] to
/// make a [Map]. An `id` will be added to the JSON, before it is passed through
/// [loader].
T loadYamlObject<T>({
  required FileLoader loadFile,
  required String filename,
  required T Function(Map<String, dynamic> json) loader,
}) {
  final yaml = loadFile(filename);
  final json = yamlToMap(yaml);
  json['id'] = path.basenameWithoutExtension(filename);
  return loader(json);
}

/// Holds data for a YAMI game.
class YamiContext {
  /// Create an instance.
  const YamiContext({
    required this.weatherSystems,
    required this.terrains,
    required this.surfaces,
    required this.gameMaps,
    this.equipmentPositions = const [],
  });

  /// Create an instance from YAML files.
  ///
  /// If [equipmentPositionsFilename] is given, it is loaded through [loadFile]
  /// and parsed with [equipmentPositionsFromJson].
  factory YamiContext.fromYaml({
    required FileLoader loadFile,
    required GetIds getWeatherSystemFilenames,
    required GetIds getTerrainFilenames,
    required GetIds getSurfaceFilenames,
    required GetIds getGameMapFilenames,
    String? equipmentPositionsFilename,
  }) {
    final weatherSystemIds = getWeatherSystemFilenames();
    final weatherSystems = weatherSystemIds
        .map(
          (filename) => loadYamlObject(
            loadFile: loadFile,
            filename: filename,
            loader: WeatherSystem.fromJson,
          ),
        )
        .toList();
    final terrains = getTerrainFilenames()
        .map(
          (filename) => loadYamlObject(
            loadFile: loadFile,
            filename: filename,
            loader: Terrain.fromJson,
          ),
        )
        .toList();
    final surfaces = getSurfaceFilenames()
        .map(
          (filename) => loadYamlObject(
            loadFile: loadFile,
            filename: filename,
            loader: Surface.fromJson,
          ),
        )
        .toList();
    final gameMaps = getGameMapFilenames()
        .map(
          (filename) => loadYamlObject(
            loadFile: loadFile,
            filename: filename,
            loader: GameMap.fromJson,
          ),
        )
        .toList();
    final equipmentPositions = equipmentPositionsFilename == null
        ? const <EquipmentPosition>[]
        : equipmentPositionsFromJson(
            yamlToMap(loadFile(equipmentPositionsFilename)),
          );
    return YamiContext(
      weatherSystems: weatherSystems,
      terrains: terrains,
      surfaces: surfaces,
      gameMaps: gameMaps,
      equipmentPositions: equipmentPositions,
    );
  }

  /// The weather systems which this context knows about.
  final List<WeatherSystem> weatherSystems;

  /// The terrain types which this context knows about.
  final List<Terrain> terrains;

  /// The surfaces which this context knows about.
  final List<Surface> surfaces;

  /// The game maps which this context knows about.
  final List<GameMap> gameMaps;

  /// The equipment positions which this context knows about.
  final List<EquipmentPosition> equipmentPositions;

  /// Get a weather system by its [id].
  WeatherSystem getWeatherSystem(String id) =>
      weatherSystems.firstWhere((w) => w.id == id);

  /// Get the terrain by its [id].
  Terrain getTerrain(String id) => terrains.firstWhere((t) => t.id == id);

  /// Get a surface by its [id].
  Surface getSurface(String id) => surfaces.firstWhere((s) => s.id == id);

  /// Get a game map by its [id].
  GameMap getGameMap(String id) => gameMaps.firstWhere((g) => g.id == id);

  /// Get an equipment position by its [id].
  EquipmentPosition getEquipmentPosition(String id) =>
      equipmentPositions.firstWhere((p) => p.id == id);

  /// Get a [GameMapTile] for the given [gameMap] at the given [coordinates].
  GameMapTile getTileAt({
    required GameMap gameMap,
    required Point<int> coordinates,
  }) {
    final outerSurface = SurfaceSpan(
      surface: getSurface(gameMap.outerSurface.id),
      start: gameMap.startCoordinates,
    );
    if (!outerSurface.spansCoordinates(coordinates)) {
      throw StateError('Invalid coordinates for ${gameMap.id}: $coordinates.');
    }
    final terrain = getTerrain(outerSurface.surface.terrainId);
    return _getTileAt(
      coordinates: coordinates,
      surfaces: [outerSurface],
      terrains: {terrain},
    );
  }

  /// Recursively descend through child surfaces, starting at [surfaces].
  GameMapTile _getTileAt({
    required Point<int> coordinates,
    required List<SurfaceSpan> surfaces,
    required Set<Terrain> terrains,
  }) {
    final currentSurface = surfaces.last;
    for (final child in currentSurface.surface.children) {
      final span = currentSurface.getChildSpan(getSurface(child.id));
      if (span.spansCoordinates(coordinates)) {
        final terrain = getTerrain(span.surface.terrainId);
        return _getTileAt(
          coordinates: coordinates,
          surfaces: [...surfaces, span],
          terrains: {...terrains, terrain},
        );
      }
    }
    return GameMapTile(surfaces: surfaces, terrains: terrains);
  }
}
