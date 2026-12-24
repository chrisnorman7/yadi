// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:math';

import 'package:yami_core/yami_core.dart';

const _encoder = JsonEncoder.withIndent('  ');
void main() {
  const rainId = 'rain';
  const sun = WeatherSystem(id: 'sun', nextId: rainId);
  final thunder = WeatherSystem(
    id: 'thunder',
    nextId: sun.id,
    randomSounds: [
      const RandomSound(
        sound: SoundReference(path: 'thunder/thunder*.wav'),
        minDuration: Duration(minutes: 2),
        maxDuration: Duration(minutes: 5),
      ),
    ],
  );
  final rain = WeatherSystem(
    id: rainId,
    endSound: const SoundReference(path: 'rain/end*.wav'),
    nextId: thunder.id,
    startSound: const SoundReference(path: 'rain/start*.wav'),
  );
  const wallTerrain = Terrain(id: 'wall');
  const concreteTerrain = Terrain(id: 'concrete');
  final square = Surface(
    id: 'square',
    terrainId: concreteTerrain.id,
    defaultAmbiance: const SoundReference(
      path: 'ambiances/village_square.wav',
      volume: 0.2,
    ),
    label: 'Village square',
  );
  final walls = Surface(
    id: 'wall',
    terrainId: wallTerrain.id,
    label: 'Walls',
    maxX: 102,
    maxY: 102,
    children: [ChildSurface(id: square.id, x: 1, y: 1)],
  );
  final map = GameMap(
    outerSurface: ChildSurface(id: walls.id, x: -1, y: -1),
    id: 'village_square',
    weatherSystemIds: [sun.id, rain.id, thunder.id],
    music: const SoundReference(path: 'music/village.mp3', volume: 0.1),
  );
  final context = YamiContext(
    weatherSystems: [sun, rain, thunder],
    terrains: [wallTerrain, concreteTerrain],
    surfaces: [walls, square],
    gameMaps: [map],
  );
  print(_encoder.convert(square));
  final tile = context.getTileAt(gameMap: map, coordinates: const Point(3, 3));
  for (final span in tile.surfaces) {
    final start = span.start;
    final end = span.end;
    final surface = span.surface;
    print('${surface.label}: $start -> $end.');
  }
}
