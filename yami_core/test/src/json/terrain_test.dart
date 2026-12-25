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

    group('weather-dependent values', () {
      const rain = WeatherSystem(id: 'rain');
      const sun = WeatherSystem(id: 'sun');
      const rainSound = SoundReference(path: 'rain.wav');
      const defaultSound = SoundReference(path: 'default.wav');
      const terrain = Terrain(
        id: 'ground',
        stepLengths: {'rain': 0.0},
        defaultStepLength: 2.0,
        stepIntervals: {'rain': Duration.zero},
        defaultStepInterval: Duration(seconds: 1),
        footstepSounds: {'rain': rainSound},
        defaultFootstepSound: defaultSound,
      );

      test('uses the step length for the weather or the default', () {
        expect(terrain.getStepLength(rain), 0.0);
        expect(terrain.getStepLength(sun), 2.0);
      });

      test('uses the step interval for the weather or the default', () {
        expect(terrain.getStepInterval(rain), Duration.zero);
        expect(terrain.getStepInterval(sun), const Duration(seconds: 1));
      });

      test('uses the footstep sound for the weather or the default', () {
        expect(terrain.getFootstepSound(rain), rainSound);
        expect(terrain.getFootstepSound(sun), defaultSound);
      });

      test('returns null when no footstep sound is configured', () {
        const silent = Terrain(id: 'silent');
        expect(silent.getFootstepSound(sun), isNull);
      });
    });
  });
}
