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
      for (final point in [
        const Point(-1, 0),
        const Point(103, 0),
        const Point(0, -1),
        const Point(0, 103),
      ]) {
        expect(
          () => context.getTileAt(gameMap: gameMap, coordinates: point),
          throwsA(
            isA<StateError>().having(
              (error) => error.message,
              'message',
              'Invalid coordinates for map: $point.',
            ),
          ),
        );
      }
    });

    test('uses the outer surface offset for bounds and child spans', () {
      final offsetMap = GameMap(
        id: 'offset',
        outerSurface: ChildSurface(id: outer.id, x: -10, y: 20),
        weatherSystemIds: const [],
        startX: 99,
        startY: 99,
      );
      final tile = context.getTileAt(
        gameMap: offsetMap,
        coordinates: const Point(-4, 26),
      );
      expect(tile.surfaces.map((s) => s.surface.id), ['outer', 'hall', 'room']);
      expect(tile.surfaces.map((s) => s.start), const [
        Point(-10, 20),
        Point(-9, 21),
        Point(-4, 26),
      ]);
      for (final point in [const Point(-10, 20), const Point(92, 122)]) {
        expect(
          context.getTileAt(gameMap: offsetMap, coordinates: point).surfaces,
          hasLength(1),
        );
      }
      for (final point in [
        const Point(-11, 20),
        const Point(93, 20),
        const Point(-10, 19),
        const Point(-10, 123),
      ]) {
        expect(
          () => context.getTileAt(gameMap: offsetMap, coordinates: point),
          throwsStateError,
        );
      }
    });

    test('collects distinct terrains from all matching surfaces', () {
      const hallTerrain = Terrain(id: 'hallTerrain');
      final terrainContext = YamiContext(
        weatherSystems: const [],
        terrains: const [terrain, hallTerrain],
        surfaces: [
          outer,
          Surface(
            id: hall.id,
            terrainId: hallTerrain.id,
            maxX: hall.maxX,
            maxY: hall.maxY,
            children: hall.children,
          ),
          room,
        ],
        gameMaps: [gameMap],
      );

      expect(
        terrainContext
            .getTileAt(gameMap: gameMap, coordinates: const Point(0, 0))
            .terrains,
        {terrain},
      );
      expect(
        terrainContext
            .getTileAt(gameMap: gameMap, coordinates: const Point(6, 6))
            .terrains,
        {terrain, hallTerrain},
      );
    });

    test(
      'selects the first matching sibling, skipping nonmatching siblings',
      () {
        const first = Surface(
          id: 'first',
          terrainId: 'terrain',
          maxX: 2,
          maxY: 2,
        );
        const second = Surface(
          id: 'second',
          terrainId: 'terrain',
          maxX: 2,
          maxY: 2,
        );
        const parent = Surface(
          id: 'parent',
          terrainId: 'terrain',
          maxX: 10,
          maxY: 10,
          children: [
            ChildSurface(id: 'first', x: 1, y: 1),
            ChildSurface(id: 'second', x: 2, y: 2),
          ],
        );
        const siblingMap = GameMap(
          id: 'siblings',
          outerSurface: ChildSurface(id: 'parent'),
          weatherSystemIds: [],
        );
        const siblingContext = YamiContext(
          weatherSystems: [],
          terrains: [terrain],
          surfaces: [parent, first, second],
          gameMaps: [siblingMap],
        );

        expect(
          siblingContext
              .getTileAt(gameMap: siblingMap, coordinates: const Point(2, 2))
              .surfaces
              .map((s) => s.surface.id),
          ['parent', 'first'],
        );
        expect(
          siblingContext
              .getTileAt(gameMap: siblingMap, coordinates: const Point(4, 4))
              .surfaces
              .map((s) => s.surface.id),
          ['parent', 'second'],
        );
      },
    );

    test('propagates missing surface and terrain lookup errors', () {
      const emptyContext = YamiContext(
        weatherSystems: [],
        terrains: [],
        surfaces: [],
        gameMaps: [],
      );
      expect(
        () => emptyContext.getTileAt(
          gameMap: gameMap,
          coordinates: const Point(0, 0),
        ),
        throwsStateError,
      );
      final missingOuterTerrain = YamiContext(
        weatherSystems: const [],
        terrains: const [],
        surfaces: [outer],
        gameMaps: [gameMap],
      );
      expect(
        () => missingOuterTerrain.getTileAt(
          gameMap: gameMap,
          coordinates: const Point(0, 0),
        ),
        throwsStateError,
      );
      expect(
        () => missingOuterTerrain.getTileAt(
          gameMap: gameMap,
          coordinates: const Point(-1, 0),
        ),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'Invalid coordinates for map: Point(-1, 0).',
          ),
        ),
      );
      final missingChild = YamiContext(
        weatherSystems: const [],
        terrains: const [terrain],
        surfaces: [outer],
        gameMaps: [gameMap],
      );
      expect(
        () => missingChild.getTileAt(
          gameMap: gameMap,
          coordinates: const Point(1, 1),
        ),
        throwsStateError,
      );
      final missingChildTerrain = YamiContext(
        weatherSystems: const [],
        terrains: const [terrain],
        surfaces: [
          outer,
          Surface(id: hall.id, terrainId: 'missing'),
        ],
        gameMaps: [gameMap],
      );
      expect(
        missingChildTerrain
            .getTileAt(gameMap: gameMap, coordinates: const Point(0, 0))
            .terrains,
        {terrain},
      );
      expect(
        () => missingChildTerrain.getTileAt(
          gameMap: gameMap,
          coordinates: const Point(1, 1),
        ),
        throwsStateError,
      );
    });
  });

  group('Lookups', () {
    const rain = WeatherSystem(id: 'rain');
    const head = EquipmentPosition(id: 'head', name: 'Worn on head');
    final lookupContext = YamiContext(
      weatherSystems: const [rain],
      terrains: const [terrain],
      surfaces: [outer, hall, room],
      gameMaps: [gameMap],
      equipmentPositions: const [head],
    );

    test('Found by ID', () {
      expect(lookupContext.getWeatherSystem('rain'), same(rain));
      expect(lookupContext.getTerrain('terrain'), same(terrain));
      expect(lookupContext.getSurface('hall'), same(hall));
      expect(lookupContext.getGameMap('map'), same(gameMap));
      expect(lookupContext.getEquipmentPosition('head'), same(head));
    });

    test('Unknown IDs throw StateError', () {
      expect(() => lookupContext.getWeatherSystem('x'), throwsStateError);
      expect(() => lookupContext.getTerrain('x'), throwsStateError);
      expect(() => lookupContext.getSurface('x'), throwsStateError);
      expect(() => lookupContext.getGameMap('x'), throwsStateError);
      expect(() => lookupContext.getEquipmentPosition('x'), throwsStateError);
    });

    test('Equipment positions default to empty', () {
      expect(lookupContext.equipmentPositions, [head]);
      const bare = YamiContext(
        weatherSystems: [],
        terrains: [],
        surfaces: [],
        gameMaps: [],
      );
      expect(bare.equipmentPositions, isEmpty);
      expect(() => bare.getEquipmentPosition('head'), throwsStateError);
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
        'weather/sun.yaml': 'minDuration: 1s',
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
        'equipment/positions.yaml': '''
head: Worn on head
wield:
  name: Wielded
  required:
    - hand
hand: Held in hand
''',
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
        equipmentPositionsFilename: 'equipment/positions.yaml',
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
      expect(built.equipmentPositions.map((p) => p.id), [
        'head',
        'wield',
        'hand',
      ]);
      expect(built.getEquipmentPosition('wield').requiredIds, ['hand']);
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
      expect(built.equipmentPositions, isEmpty);
    });

    test('Equipment positions file is optional and only read when given', () {
      final requested = <String>[];
      YamiContext.fromYaml(
        loadFile: (id) {
          requested.add(id);
          return '';
        },
        getWeatherSystemFilenames: () => [],
        getTerrainFilenames: () => [],
        getSurfaceFilenames: () => [],
        getGameMapFilenames: () => [],
      );
      expect(requested, isEmpty);
    });

    test('Invalid equipment positions throw FormatException', () {
      expect(
        () => YamiContext.fromYaml(
          loadFile: (id) => 'a:\n  name: A\n  required:\n    - missing\n',
          getWeatherSystemFilenames: () => [],
          getTerrainFilenames: () => [],
          getSurfaceFilenames: () => [],
          getGameMapFilenames: () => [],
          equipmentPositionsFilename: 'positions.yaml',
        ),
        throwsFormatException,
      );
    });
  });
}
