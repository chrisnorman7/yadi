import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('SoundReference', () {
    test('Valid input', () {
      expect(SoundReference.fromJson('a'), const SoundReference(path: 'a'));
      expect(
        SoundReference.fromJson('b:80'),
        const SoundReference(path: 'b', volume: 0.8),
      );
    });

    test('Default volume', () {
      expect(const SoundReference(path: 'a').volume, 0.7);
    });

    test('toJson', () {
      expect(const SoundReference(path: 'a').toJson(), 'a:70');
      expect(const SoundReference(path: 'a', volume: 1).toJson(), 'a:100');
    });

    test('toJson rounds rather than floors', () {
      for (final percent in List.generate(101, (i) => i)) {
        final reference = SoundReference(path: 'a', volume: percent / 100);
        expect(reference.toJson(), 'a:$percent', reason: '$percent');
      }
    });

    test('Round trip', () {
      const reference = SoundReference(path: 'a/b*.wav', volume: 0.29);
      expect(SoundReference.fromJson(reference.toJson()), reference);
    });

    test('Equality', () {
      const a = SoundReference(path: 'a', volume: 0.5);
      expect(a, const SoundReference(path: 'a', volume: 0.5));
      expect(a.hashCode, const SoundReference(path: 'a', volume: 0.5).hashCode);
      expect(a, isNot(const SoundReference(path: 'b', volume: 0.5)));
      expect(a, isNot(const SoundReference(path: 'a', volume: 0.6)));
    });

    test('Invalid input', () {
      expect(() => SoundReference.fromJson(''), throwsFormatException);
      expect(() => SoundReference.fromJson('a:b:c'), throwsFormatException);
      expect(
        () => SoundReference.fromJson('a:forty-five'),
        throwsFormatException,
      );
    });
  });
}
