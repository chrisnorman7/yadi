import 'dart:convert';

import 'package:yami_core/yami_core.dart';
import 'package:yaml/yaml.dart';

/// The type of a function which provides a list of filenames.
typedef GetFilenames = List<String> Function();

/// The type of a function which returns the contents of a single file.
typedef FileLoader = String Function(String id);

/// Convert [yaml] to a [Map].
Map<String, dynamic> yamlToMap(String yaml) {
  final document = loadYaml(yaml);
  final json = jsonEncode(document);
  final map = jsonDecode(json);
  return map as Map<String, dynamic>;
}

/// Holds data for a YAMI game.
class YamiContext {
  /// Create an instance.
  const YamiContext({
    required this.weatherSystems,
    required this.terrains,
    required this.gameMaps,
  });

  /// Create an instance from YAML files.
  factory YamiContext.fromYaml({
    required FileLoader loadFile,
    required GetFilenames getWeatherSystemFilenames,
    required GetFilenames getTerrainFilenames,
    required GetFilenames getGameMapFilenames,
  }) {
    T load<T>(String filename, T Function(Map<String, dynamic> json) loader) {
      final yaml = loadFile(filename);
      final json = yamlToMap(yaml);
      return loader(json);
    }

    final weatherSystemIds = getWeatherSystemFilenames();
    final weatherSystems = weatherSystemIds
        .map((filename) => load(filename, WeatherSystem.fromJson))
        .toList();
    final terrains = getTerrainFilenames()
        .map((filename) => load(filename, Terrain.fromJson))
        .toList();
    final gameMaps = getGameMapFilenames()
        .map((filename) => load(filename, GameMap.fromJson))
        .toList();
    return YamiContext(
      weatherSystems: weatherSystems,
      terrains: terrains,
      gameMaps: gameMaps,
    );
  }

  /// The weather systems which this game knows about.
  final List<WeatherSystem> weatherSystems;

  /// The terrain types which this context knows about.
  final List<Terrain> terrains;

  /// The game maps which this game knows about.
  final List<GameMap> gameMaps;
}
