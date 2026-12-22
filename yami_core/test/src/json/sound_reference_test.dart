import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('SoundReference', () {
    test('Valid input', () {
      expect(
        SoundReference.fromString('a'),
        const SoundReference(path: 'a', volume: 0.7),
      );
      expect(
        SoundReference.fromString('b|80'),
        const SoundReference(path: 'b', volume: 0.8),
      );
    });

    test('Invalid input', () {
      expect(() => SoundReference.fromString(''), throwsFormatException);
      expect(() => SoundReference.fromString('a|b|c'), throwsFormatException);
      expect(
        () => SoundReference.fromString('a|forty-five'),
        throwsFormatException,
      );
    });
  });
}
