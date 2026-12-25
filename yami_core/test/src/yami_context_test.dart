import 'dart:math';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  const terrain = Terrain(id: 'terrain');
  final room = Surface(id: 'room', terrainId: terrain.id, maxX: 10, maxY: 10);
  final hall = Surface(
    id: 'hall',
    terrainId: terrain.id,
    maxX: 50,
    maxY: 50,
    children: [ChildSurface(id: room.id, x: 5, y: 5)],
  );
  final outer = Surface(
    id: 'outer',
    terrainId: terrain.id,
    maxX: 102,
    maxY: 102,
    children: [ChildSurface(id: hall.id, x: 1, y: 1)],
  );
  final gameMap = GameMap(
    id: 'map',
    outerSurface: ChildSurface(id: outer.id),
    weatherSystemIds: const [],
  );
  final context = YamiContext(
    weatherSystems: const [],
    terrains: const [terrain],
    surfaces: [outer, hall, room],
    gameMaps: [gameMap],
  );

  List<String> idsAt(int x, int y) => context
      .getTileAt(gameMap: gameMap, coordinates: Point(x, y))
      .surfaces
      .map((s) => s.surface.id)
      .toList();

  group('getTileAt', () {
    test('returns only the outer surface outside any child', () {
      expect(idsAt(0, 0), ['outer']);
      expect(idsAt(102, 102), ['outer']);
      expect(idsAt(80, 80), ['outer']);
    });

    test('descends into a child surface', () {
      expect(idsAt(1, 1), ['outer', 'hall']);
      expect(idsAt(51, 51), ['outer', 'hall']);
    });

    test('descends through multiple levels', () {
      expect(idsAt(6, 6), ['outer', 'hall', 'room']);
      expect(idsAt(16, 16), ['outer', 'hall', 'room']);
      expect(idsAt(17, 17), ['outer', 'hall']);
    });

    test('computes the start coordinates of each span', () {
      final spans = context
          .getTileAt(gameMap: gameMap, coordinates: const Point(6, 6))
          .surfaces;
      expect(spans.map((s) => s.start), const [
        Point(0, 0),
        Point(1, 1),
        Point(6, 6),
      ]);
    });

    test('throws StateError for coordinates outside the map', () {
      expect(() => idsAt(-1, 0), throwsStateError);
      expect(() => idsAt(0, 103), throwsStateError);
    });
  });
}
