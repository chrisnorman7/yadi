import 'dart:convert';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('RandomSound', () {
    test('fromJson', () {
      final sound = RandomSound.fromJson({
        'sound': 'thunder*.wav:50',
        'minDuration': const Duration(seconds: 2).inMicroseconds,
        'maxDuration': const Duration(seconds: 5).inMicroseconds,
      });
      expect(
        sound.sound,
        const SoundReference(path: 'thunder*.wav', volume: 0.5),
      );
      expect(sound.minDuration, const Duration(seconds: 2));
      expect(sound.maxDuration, const Duration(seconds: 5));
    });

    test('Default maxDuration', () {
      final sound = RandomSound.fromJson({'sound': 'a', 'minDuration': 1000});
      expect(sound.minDuration, const Duration(milliseconds: 1));
      expect(sound.maxDuration, Duration.zero);
    });

    test('Round trip', () {
      const sound = RandomSound(
        sound: SoundReference(path: 'a', volume: 0.3),
        minDuration: Duration(seconds: 1),
        maxDuration: Duration(seconds: 3),
      );
      final json = jsonDecode(jsonEncode(sound)) as Map<String, dynamic>;
      final copy = RandomSound.fromJson(json);
      expect(copy.sound, sound.sound);
      expect(copy.minDuration, sound.minDuration);
      expect(copy.maxDuration, sound.maxDuration);
    });
  });
}
