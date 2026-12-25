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

  group('Lookups', () {
    const rain = WeatherSystem(id: 'rain');
    final lookupContext = YamiContext(
      weatherSystems: const [rain],
      terrains: const [terrain],
      surfaces: [outer, hall, room],
      gameMaps: [gameMap],
    );

    test('Found by ID', () {
      expect(lookupContext.getWeatherSystem('rain'), same(rain));
      expect(lookupContext.getTerrain('terrain'), same(terrain));
      expect(lookupContext.getSurface('hall'), same(hall));
      expect(lookupContext.getGameMap('map'), same(gameMap));
    });

    test('Unknown IDs throw StateError', () {
      expect(() => lookupContext.getWeatherSystem('x'), throwsStateError);
      expect(() => lookupContext.getTerrain('x'), throwsStateError);
      expect(() => lookupContext.getSurface('x'), throwsStateError);
      expect(() => lookupContext.getGameMap('x'), throwsStateError);
    });
  });

  group('yamlToMap', () {
    test('Converts YAML to a map', () {
      expect(yamlToMap('a: 1\nb:\n  - x\n  - y\nc:\n  d: true\n'), {
        'a': 1,
        'b': ['x', 'y'],
        'c': {'d': true},
      });
    });
  });

  group('loadYamlObject', () {
    test('ID comes from the filename without its extension', () {
      final result = loadYamlObject(
        loadFile: (id) => 'terrainId: t',
        filename: 'maps/station/surfaces/floor.yaml',
        loader: Surface.fromJson,
      );
      expect(result.id, 'floor');
      expect(result.terrainId, 't');
    });

    test('Overrides any ID in the file', () {
      final result = loadYamlObject(
        loadFile: (id) => 'id: other',
        filename: 'sand.yaml',
        loader: Terrain.fromJson,
      );
      expect(result.id, 'sand');
    });

    test('Passes the filename to the file loader', () {
      String? requested;
      loadYamlObject(
        loadFile: (id) {
          requested = id;
          return 'canWalk: false';
        },
        filename: 'terrains/wall.yaml',
        loader: Terrain.fromJson,
      );
      expect(requested, 'terrains/wall.yaml');
    });
  });

  group('YamiContext.fromYaml', () {
    test('Builds every collection', () {
      final files = {
        'weather/rain.yaml': 'nextId: sun\nstartSound: rain.wav:50',
        'weather/sun.yaml': 'minDuration: 1000000',
        'terrains/wall.yaml': 'canWalk: false',
        'surfaces/walls.yaml': '''
terrainId: wall
label: Walls
maxX: 10
maxY: 10
children:
  - id: square
    x: 1
    y: 1
''',
        'surfaces/square.yaml': 'terrainId: wall',
        'maps/village.yaml': '''
outerSurface:
  id: walls
weatherSystemIds:
  - rain
  - sun
''',
      };
      final built = YamiContext.fromYaml(
        loadFile: (id) => files[id]!,
        getWeatherSystemFilenames: () => [
          'weather/rain.yaml',
          'weather/sun.yaml',
        ],
        getTerrainFilenames: () => ['terrains/wall.yaml'],
        getSurfaceFilenames: () => [
          'surfaces/walls.yaml',
          'surfaces/square.yaml',
        ],
        getGameMapFilenames: () => ['maps/village.yaml'],
      );
      expect(built.weatherSystems.map((w) => w.id), ['rain', 'sun']);
      expect(
        built.getWeatherSystem('rain').startSound,
        const SoundReference(path: 'rain.wav', volume: 0.5),
      );
      expect(
        built.getWeatherSystem('sun').minDuration,
        const Duration(seconds: 1),
      );
      expect(built.getTerrain('wall').canWalk, isFalse);
      expect(built.surfaces.map((s) => s.id), ['walls', 'square']);
      expect(built.getSurface('walls').children.single.id, 'square');
      expect(built.getGameMap('village').outerSurface.id, 'walls');
      expect(built.getGameMap('village').weatherSystemIds, ['rain', 'sun']);
    });

    test('Empty file lists give an empty context', () {
      final built = YamiContext.fromYaml(
        loadFile: (id) => '',
        getWeatherSystemFilenames: () => [],
        getTerrainFilenames: () => [],
        getSurfaceFilenames: () => [],
        getGameMapFilenames: () => [],
      );
      expect(built.weatherSystems, isEmpty);
      expect(built.terrains, isEmpty);
      expect(built.surfaces, isEmpty);
      expect(built.gameMaps, isEmpty);
    });
  });
}
