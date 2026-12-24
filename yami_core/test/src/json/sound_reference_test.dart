import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('SoundReference', () {
    test('Valid input', () {
      expect(
        SoundReference.fromJson('a'),
        const SoundReference(path: 'a', volume: 0.7),
      );
      expect(
        SoundReference.fromJson('b|80'),
        const SoundReference(path: 'b', volume: 0.8),
      );
    });

    test('Invalid input', () {
      expect(() => SoundReference.fromJson(''), throwsFormatException);
      expect(() => SoundReference.fromJson('a|b|c'), throwsFormatException);
      expect(
        () => SoundReference.fromJson('a|forty-five'),
        throwsFormatException,
      );
    });
  });
}
