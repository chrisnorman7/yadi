import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('parseDuration', () {
    test('Valid input', () {
      expect(parseDuration('1h'), const Duration(hours: 1));
      expect(parseDuration('1m 30s'), const Duration(minutes: 1, seconds: 30));
    });

    test('Invalid input', () {
      for (final string in ['1h 1h', '']) {
        expect(
          () => parseDuration(string),
          throwsFormatException,
          reason: string,
        );
      }
    });
  });
}
