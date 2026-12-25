import 'dart:math';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  const outer = Surface(id: 'outer', terrainId: 'ground');
  const room = Surface(id: 'room', terrainId: 'ground');
  const outerSpan = SurfaceSpan(surface: outer, start: Point(0, 0));
  const roomSpan = SurfaceSpan(surface: room, start: Point(5, 6));

  group('GameMapTile.id', () {
    test('is empty when there are no surfaces', () {
      const tile = GameMapTile(surfaces: [], terrains: {});
      expect(tile.id, '');
    });

    test('uses the surface ID for a single surface', () {
      const tile = GameMapTile(surfaces: [outerSpan], terrains: {});
      expect(tile.id, 'outer');
    });

    test('joins surface IDs in order, preserving repeated IDs', () {
      const tile = GameMapTile(
        surfaces: [outerSpan, roomSpan, outerSpan],
        terrains: {},
      );
      expect(tile.id, 'outer/room/outer');
      const reversed = GameMapTile(
        surfaces: [roomSpan, outerSpan],
        terrains: {},
      );
      expect(reversed.id, 'room/outer');
    });

    test('does not depend on span coordinates or terrains', () {
      const tile = GameMapTile(
        surfaces: [SurfaceSpan(surface: outer, start: Point(-4, 12))],
        terrains: {Terrain(id: 'ground')},
      );
      expect(tile.id, 'outer');
    });
  });
}
