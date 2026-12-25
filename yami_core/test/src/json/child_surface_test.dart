import 'dart:convert';
import 'dart:math';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('ChildSurface', () {
    test('Defaults', () {
      final child = ChildSurface.fromJson({'id': 'a'});
      expect(child.id, 'a');
      expect(child.x, 0);
      expect(child.y, 0);
    });

    test('coordinates', () {
      expect(
        const ChildSurface(id: 'a', x: 3, y: -4).coordinates,
        const Point(3, -4),
      );
    });

    test('Round trip', () {
      const child = ChildSurface(id: 'a', x: 1, y: 2);
      final json = jsonDecode(jsonEncode(child)) as Map<String, dynamic>;
      expect(json, {'id': 'a', 'x': 1, 'y': 2});
      final copy = ChildSurface.fromJson(json);
      expect(copy.id, 'a');
      expect(copy.coordinates, const Point(1, 2));
    });
  });
}
