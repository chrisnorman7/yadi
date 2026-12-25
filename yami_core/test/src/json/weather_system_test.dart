import 'dart:convert';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('WeatherSystem', () {
    test('Defaults', () {
      final weather = WeatherSystem.fromJson({'id': 'sun'});
      expect(weather.id, 'sun');
      expect(weather.minDuration, const Duration(minutes: 20));
      expect(weather.durationOffset, const Duration(minutes: 5));
      expect(weather.nextId, isNull);
      expect(weather.startSound, isNull);
      expect(weather.endSound, isNull);
      expect(weather.randomSounds, isEmpty);
    });

    test('fromJson with all fields', () {
      final weather = WeatherSystem.fromJson({
        'id': 'rain',
        'minDuration': '1m',
        'durationOffset': '10s',
        'nextId': 'thunder',
        'startSound': 'start.wav',
        'endSound': 'end.wav:30',
        'randomSounds': [
          {'sound': 'drip.wav', 'minDuration': '1s'},
        ],
      });
      expect(weather.minDuration, const Duration(minutes: 1));
      expect(weather.durationOffset, const Duration(seconds: 10));
      expect(weather.nextId, 'thunder');
      expect(weather.startSound, const SoundReference(path: 'start.wav'));
      expect(
        weather.endSound,
        const SoundReference(path: 'end.wav', volume: 0.3),
      );
      expect(weather.randomSounds, hasLength(1));
      expect(weather.randomSounds.single.sound.path, 'drip.wav');
      expect(
        weather.randomSounds.single.minDuration,
        const Duration(seconds: 1),
      );
    });

    test('Durations are dumped as strings', () {
      final json = const WeatherSystem(id: 'a').toJson();
      expect(json['minDuration'], '20m');
      expect(json['durationOffset'], '5m');
    });

    test('Invalid duration throws FormatException', () {
      expect(
        () => WeatherSystem.fromJson({'id': 'a', 'minDuration': 'soon'}),
        throwsFormatException,
      );
    });

    test('Round trip', () {
      const weather = WeatherSystem(
        id: 'thunder',
        nextId: 'sun',
        startSound: SoundReference(path: 'a.wav'),
        randomSounds: [
          RandomSound(
            sound: SoundReference(path: 'b.wav', volume: 0.9),
            minDuration: Duration(seconds: 30),
            maxDuration: Duration(minutes: 1),
          ),
        ],
      );
      final json = jsonDecode(jsonEncode(weather)) as Map<String, dynamic>;
      final copy = WeatherSystem.fromJson(json);
      expect(copy.id, 'thunder');
      expect(copy.nextId, 'sun');
      expect(copy.startSound, weather.startSound);
      expect(copy.endSound, isNull);
      expect(copy.minDuration, weather.minDuration);
      expect(
        copy.randomSounds.single.sound,
        const SoundReference(path: 'b.wav', volume: 0.9),
      );
      expect(copy.randomSounds.single.maxDuration, const Duration(minutes: 1));
    });
  });
}
