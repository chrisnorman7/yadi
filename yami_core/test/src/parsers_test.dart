import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('parseDuration', () {
    test('Valid input', () {
      expect(parseDuration('1h'), const Duration(hours: 1));
      expect(parseDuration('1m 30s'), const Duration(minutes: 1, seconds: 30));
    });

    test('Every unit', () {
      expect(parseDuration('2d'), const Duration(days: 2));
      expect(parseDuration('3h'), const Duration(hours: 3));
      expect(parseDuration('4m'), const Duration(minutes: 4));
      expect(parseDuration('5s'), const Duration(seconds: 5));
      expect(parseDuration('6ms'), const Duration(milliseconds: 6));
      expect(parseDuration('7us'), const Duration(microseconds: 7));
      expect(
        parseDuration('1d 2h 3m 4s 5ms 6us'),
        const Duration(
          days: 1,
          hours: 2,
          minutes: 3,
          seconds: 4,
          milliseconds: 5,
          microseconds: 6,
        ),
      );
    });

    test('Whitespace', () {
      expect(
        parseDuration('  1m   30s  '),
        const Duration(minutes: 1, seconds: 30),
      );
    });

    test('Invalid input', () {
      for (final string in [
        '1h 1h',
        '',
        '5',
        '5x',
        'h',
        '-5s',
        '1.5s',
        '1h30m',
      ]) {
        expect(
          () => parseDuration(string),
          throwsFormatException,
          reason: string,
        );
      }
    });
  });
}
