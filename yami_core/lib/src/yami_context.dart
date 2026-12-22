import 'dart:convert';

import 'package:yami_core/yami_core.dart';
import 'package:yaml/yaml.dart';

/// The type of a file loader function.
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
  const YamiContext({required this.weatherSystems, required this.gameMaps});

  /// Create an instance from YAML files.
  factory YamiContext.fromYaml({
    required List<String> Function() getWeatherSystemIds,
    required FileLoader getWeatherSystem,
    required FileLoader getGameMap,
    required FileLoader getSurface,
  }) {
    final weatherSystemIds = getWeatherSystemIds();
    final weatherSystems = weatherSystemIds.map((id) {
      final yaml = getWeatherSystem(id);
      final json = yamlToMap(yaml);
      return WeatherSystem.fromJson(json);
    }).toList();
  }

  /// The weather systems which this game knows about.
  final List<WeatherSystem> weatherSystems;

  /// The game maps which this game knows about.
  final List<GameMap> gameMaps;
}
