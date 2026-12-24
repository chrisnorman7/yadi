import 'dart:convert';

import 'package:path/path.dart' as path;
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

/// Using [loadFile], get a string which can be passed through [yamlToMap] to
/// make a [Map]. An `id` will be added to the JSON, before it is passed through
/// [loader].
T loadJson<T>({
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
    required this.gameMaps,
  });

  /// Create an instance from YAML files.
  factory YamiContext.fromYaml({
    required FileLoader loadFile,
    required GetFilenames getWeatherSystemFilenames,
    required GetFilenames getTerrainFilenames,
    required GetFilenames getGameMapFilenames,
  }) {
    final weatherSystemIds = getWeatherSystemFilenames();
    final weatherSystems = weatherSystemIds
        .map(
          (filename) => loadJson(
            loadFile: loadFile,
            filename: filename,
            loader: WeatherSystem.fromJson,
          ),
        )
        .toList();
    final terrains = getTerrainFilenames()
        .map(
          (filename) => loadJson(
            loadFile: loadFile,
            filename: filename,
            loader: Terrain.fromJson,
          ),
        )
        .toList();
    final gameMaps = getGameMapFilenames()
        .map(
          (filename) => loadJson(
            loadFile: loadFile,
            filename: filename,
            loader: GameMap.fromJson,
          ),
        )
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
