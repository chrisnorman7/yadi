import 'dart:convert';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('Terrain', () {
    test('Defaults', () {
      final terrain = Terrain.fromJson({'id': 'grass'});
      expect(terrain.id, 'grass');
      expect(terrain.canWalk, isTrue);
      expect(terrain.canShoot, isTrue);
      expect(terrain.stepLengths, isEmpty);
      expect(terrain.defaultStepLength, 1.0);
      expect(terrain.stepIntervals, isEmpty);
      expect(terrain.defaultStepInterval, const Duration(milliseconds: 500));
      expect(terrain.footstepSounds, isEmpty);
      expect(terrain.defaultFootstepSound, isNull);
    });

    test('fromJson with all fields', () {
      final terrain = Terrain.fromJson({
        'id': 'wall',
        'canWalk': false,
        'canShoot': false,
        'stepLengths': {'run': 2.5},
        'defaultStepLength': 0.5,
        'stepIntervals': {'run': '250ms'},
        'defaultStepInterval': '750ms',
        'footstepSounds': {'run': 'run*.wav:40'},
        'defaultFootstepSound': 'step*.wav',
      });
      expect(terrain.canWalk, isFalse);
      expect(terrain.canShoot, isFalse);
      expect(terrain.stepLengths, {'run': 2.5});
      expect(terrain.defaultStepLength, 0.5);
      expect(terrain.stepIntervals, {'run': const Duration(milliseconds: 250)});
      expect(terrain.defaultStepInterval, const Duration(milliseconds: 750));
      expect(terrain.footstepSounds, {
        'run': const SoundReference(path: 'run*.wav', volume: 0.4),
      });
      expect(
        terrain.defaultFootstepSound,
        const SoundReference(path: 'step*.wav'),
      );
    });

    test('Durations are dumped as strings', () {
      final json = const Terrain(
        id: 'a',
        stepIntervals: {'run': Duration(milliseconds: 250)},
      ).toJson();
      expect(json['defaultStepInterval'], '500ms');
      expect(json['stepIntervals'], {'run': '250ms'});
    });

    test('Round trip', () {
      const terrain = Terrain(
        id: 'sand',
        canWalk: false,
        stepLengths: {'walk': 0.8},
        stepIntervals: {'walk': Duration(milliseconds: 600)},
        footstepSounds: {'walk': SoundReference(path: 'sand*.wav')},
        defaultFootstepSound: SoundReference(path: 'default.wav', volume: 0.2),
      );
      final json = jsonDecode(jsonEncode(terrain)) as Map<String, dynamic>;
      final copy = Terrain.fromJson(json);
      expect(copy.id, 'sand');
      expect(copy.canWalk, isFalse);
      expect(copy.stepLengths, terrain.stepLengths);
      expect(copy.stepIntervals, terrain.stepIntervals);
      expect(copy.footstepSounds, terrain.footstepSounds);
      expect(copy.defaultFootstepSound, terrain.defaultFootstepSound);
    });
  });
}
