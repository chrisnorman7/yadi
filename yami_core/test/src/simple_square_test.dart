import 'dart:io';
import 'dart:math';

import 'package:path/path.dart' as path;
import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  final root = path.join('test_maps', 'simple_square');
  List<String> yamlFiles(String directory) =>
      Directory(path.join(root, directory))
          .listSync()
          .whereType<File>()
          .map((file) => file.path)
          .where((filename) => path.extension(filename) == '.yaml')
          .toList();

  test('simple square fixture loads and has a walkable enclosed interior', () {
    final context = YamiContext.fromYaml(
      loadFile: (filename) => File(filename).readAsStringSync(),
      getWeatherSystemFilenames: () => yamlFiles('weather'),
      getTerrainFilenames: () => yamlFiles('terrains'),
      getSurfaceFilenames: () => yamlFiles('maps'),
      getGameMapFilenames: () => yamlFiles('game_maps'),
      equipmentPositionsFilename: path.join(
        'test_maps',
        'equipment',
        'equipment_positions.yaml',
      ),
    );
    expect(context.equipmentPositions.map((p) => p.id), [
      'head',
      'neck',
      'wield',
      'left_hand',
      'right_hand',
    ]);
    expect(context.getEquipmentPosition('wield').requiredIds, [
      'left_hand',
      'right_hand',
    ]);
    final gameMap = context.getGameMap('simple_square');
    expect(gameMap.weatherSystemIds, ['normal']);
    final weather = context.getWeatherSystem(gameMap.weatherSystemIds.single);
    expect(weather.minDuration, const Duration(minutes: 20));
    expect(
      weather.startSound,
      const SoundReference(
        path: 'sounds/weather/breeze_start.wav',
        volume: 0.5,
      ),
    );
    expect(
      weather.randomSounds.single.sound,
      const SoundReference(path: 'sounds/weather/bird.wav', volume: 0.4),
    );
    expect(
      weather.randomSounds.single.minDuration,
      const Duration(seconds: 30),
    );
    expect(weather.randomSounds.single.maxDuration, const Duration(minutes: 2));
    expect(
      gameMap.music,
      const SoundReference(path: 'sounds/music/square.ogg', volume: 0.2),
    );
    expect(
      context.getSurface('square').defaultAmbiance,
      const SoundReference(path: 'sounds/ambience/square.wav', volume: 0.3),
    );
    expect(
      context.getTerrain('brick').getFootstepSound(weather),
      const SoundReference(path: 'sounds/footsteps/brick.wav'),
    );
    expect(
      context.getTerrain('wall').getFootstepSound(weather),
      const SoundReference(path: 'sounds/footsteps/wall.wav', volume: 0.6),
    );
    expect(Point(gameMap.startX, gameMap.startY), const Point(5, 5));

    for (var y = 0; y <= 12; y++) {
      for (var x = 0; x <= 15; x++) {
        final tile = context.getTileAt(
          gameMap: gameMap,
          coordinates: Point(x, y),
        );
        final isWall = x == 0 || x == 15 || y == 0 || y == 12;
        expect(tile.terrain.canWalk, !isWall, reason: 'at ($x, $y)');
        expect(tile.terrain.canShoot, !isWall, reason: 'at ($x, $y)');
      }
    }

    for (final coordinates in [
      const Point(-1, 0),
      const Point(16, 0),
      const Point(0, -1),
      const Point(0, 13),
    ]) {
      expect(
        () => context.getTileAt(gameMap: gameMap, coordinates: coordinates),
        throwsStateError,
      );
    }
  });
}
