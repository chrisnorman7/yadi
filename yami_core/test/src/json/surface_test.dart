import 'dart:convert';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('Surface', () {
    test('Defaults', () {
      final surface = Surface.fromJson({'id': 'a', 'terrainId': 't'});
      expect(surface.id, 'a');
      expect(surface.terrainId, 't');
      expect(surface.label, 'Untitled surface');
      expect(surface.maxX, 100);
      expect(surface.maxY, 100);
      expect(surface.children, isEmpty);
      expect(surface.ambiances, isEmpty);
      expect(surface.defaultAmbiance, isNull);
    });

    test('fromJson with all fields', () {
      final surface = Surface.fromJson({
        'id': 'a',
        'terrainId': 't',
        'label': 'Village square',
        'maxX': 10,
        'maxY': 20,
        'children': [
          {'id': 'b', 'x': 1, 'y': 2},
        ],
        'ambiances': {'rain': 'rain.wav:50'},
        'defaultAmbiance': 'square.wav',
      });
      expect(surface.label, 'Village square');
      expect(surface.maxX, 10);
      expect(surface.maxY, 20);
      expect(surface.children.single.id, 'b');
      expect(surface.children.single.x, 1);
      expect(surface.children.single.y, 2);
      expect(surface.ambiances, {
        'rain': const SoundReference(path: 'rain.wav', volume: 0.5),
      });
      expect(surface.defaultAmbiance, const SoundReference(path: 'square.wav'));
    });

    test('Round trip', () {
      const surface = Surface(
        id: 'a',
        terrainId: 't',
        label: 'Label',
        maxX: 5,
        maxY: 6,
        children: [ChildSurface(id: 'b', x: 1, y: 1)],
        ambiances: {'sun': SoundReference(path: 'sun.wav')},
        defaultAmbiance: SoundReference(path: 'd.wav', volume: 0.2),
      );
      final json = jsonDecode(jsonEncode(surface)) as Map<String, dynamic>;
      final copy = Surface.fromJson(json);
      expect(copy.id, 'a');
      expect(copy.terrainId, 't');
      expect(copy.label, 'Label');
      expect(copy.maxX, 5);
      expect(copy.maxY, 6);
      expect(copy.children.single.id, 'b');
      expect(copy.ambiances, surface.ambiances);
      expect(copy.defaultAmbiance, surface.defaultAmbiance);
    });
  });
}
