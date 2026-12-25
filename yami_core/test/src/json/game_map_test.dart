import 'dart:convert';
import 'dart:math';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('GameMap', () {
    test('Defaults', () {
      final map = GameMap.fromJson({
        'id': 'm',
        'outerSurface': {'id': 'o'},
        'weatherSystemIds': <String>[],
      });
      expect(map.id, 'm');
      expect(map.outerSurface.id, 'o');
      expect(map.weatherSystemIds, isEmpty);
      expect(map.music, isNull);
      expect(map.defaultFacing, 0);
      expect(map.startX, 0);
      expect(map.startY, 0);
    });

    test('fromJson with all fields', () {
      final map = GameMap.fromJson({
        'id': 'm',
        'outerSurface': {'id': 'o', 'x': 2, 'y': 3},
        'weatherSystemIds': ['sun', 'rain'],
        'music': 'music.mp3:10',
        'defaultFacing': 90,
        'startX': 4,
        'startY': 5,
      });
      expect(map.weatherSystemIds, ['sun', 'rain']);
      expect(map.music, const SoundReference(path: 'music.mp3', volume: 0.1));
      expect(map.defaultFacing, 90);
      expect(map.startX, 4);
      expect(map.startY, 5);
    });

    test('startCoordinates comes from the outer surface', () {
      const map = GameMap(
        id: 'm',
        outerSurface: ChildSurface(id: 'o', x: -1, y: -2),
        weatherSystemIds: [],
      );
      expect(map.startCoordinates, const Point(-1, -2));
    });

    test('Round trip', () {
      const map = GameMap(
        id: 'm',
        outerSurface: ChildSurface(id: 'o', x: 1, y: 2),
        weatherSystemIds: ['sun'],
        music: SoundReference(path: 'm.mp3', volume: 0.4),
        defaultFacing: 180,
        startX: 7,
        startY: 8,
      );
      final json = jsonDecode(jsonEncode(map)) as Map<String, dynamic>;
      final copy = GameMap.fromJson(json);
      expect(copy.id, 'm');
      expect(copy.outerSurface.id, 'o');
      expect(copy.outerSurface.coordinates, const Point(1, 2));
      expect(copy.weatherSystemIds, ['sun']);
      expect(copy.music, map.music);
      expect(copy.defaultFacing, 180);
      expect(copy.startX, 7);
      expect(copy.startY, 8);
    });
  });
}
