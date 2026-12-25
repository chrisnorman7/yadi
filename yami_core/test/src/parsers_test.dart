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

  group('dumpDuration', () {
    test('Every unit', () {
      expect(dumpDuration(const Duration(days: 2)), '2d');
      expect(dumpDuration(const Duration(hours: 3)), '3h');
      expect(dumpDuration(const Duration(minutes: 4)), '4m');
      expect(dumpDuration(const Duration(seconds: 5)), '5s');
      expect(dumpDuration(const Duration(milliseconds: 6)), '6ms');
      expect(dumpDuration(const Duration(microseconds: 7)), '7us');
    });

    test('Combined units, largest first', () {
      expect(dumpDuration(const Duration(minutes: 1, seconds: 30)), '1m 30s');
      expect(
        dumpDuration(
          const Duration(
            days: 1,
            hours: 2,
            minutes: 3,
            seconds: 4,
            milliseconds: 5,
            microseconds: 6,
          ),
        ),
        '1d 2h 3m 4s 5ms 6us',
      );
    });

    test('Zero components are omitted', () {
      expect(dumpDuration(const Duration(hours: 1, seconds: 1)), '1h 1s');
      expect(dumpDuration(const Duration(days: 1, microseconds: 1)), '1d 1us');
    });

    test('Overflowing values are normalised', () {
      expect(dumpDuration(const Duration(hours: 25)), '1d 1h');
      expect(dumpDuration(const Duration(seconds: 90)), '1m 30s');
      expect(dumpDuration(const Duration(milliseconds: 1500)), '1s 500ms');
      expect(dumpDuration(const Duration(days: 400)), '400d');
    });

    test('Zero', () {
      expect(dumpDuration(Duration.zero), '0s');
    });

    test('Negative durations throw ArgumentError', () {
      expect(
        () => dumpDuration(const Duration(seconds: -1)),
        throwsArgumentError,
      );
      expect(
        () => dumpDuration(const Duration(microseconds: -1)),
        throwsArgumentError,
      );
    });

    test('Round trips through parseDuration', () {
      for (final duration in [
        Duration.zero,
        const Duration(microseconds: 1),
        const Duration(milliseconds: 999),
        const Duration(minutes: 20),
        const Duration(days: 3, hours: 4, seconds: 5, microseconds: 6),
        const Duration(days: 1000, microseconds: 999999),
      ]) {
        expect(parseDuration(dumpDuration(duration)), duration);
      }
    });

    test('Parsed strings round trip through dumpDuration', () {
      for (final string in [
        '1d',
        '1h 30m',
        '2m 3s 4ms',
        '1d 2h 3m 4s 5ms 6us',
      ]) {
        expect(dumpDuration(parseDuration(string)), string);
      }
    });
  });
}
