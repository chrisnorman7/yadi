import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('DurationConverter', () {
    const converter = DurationConverter();

    test('fromJson', () {
      expect(
        converter.fromJson('1m 30s'),
        const Duration(minutes: 1, seconds: 30),
      );
    });

    test('toJson', () {
      expect(
        converter.toJson(const Duration(minutes: 1, seconds: 30)),
        '1m 30s',
      );
    });

    test('Invalid input throws FormatException', () {
      expect(() => converter.fromJson('nope'), throwsFormatException);
    });

    test('Negative durations throw ArgumentError', () {
      expect(
        () => converter.toJson(const Duration(seconds: -1)),
        throwsArgumentError,
      );
    });
  });

  group('DurationMapConverter', () {
    const converter = DurationMapConverter();

    test('fromJson', () {
      expect(converter.fromJson({'a': '1s', 'b': '2h'}), {
        'a': const Duration(seconds: 1),
        'b': const Duration(hours: 2),
      });
    });

    test('toJson', () {
      expect(
        converter.toJson({
          'a': const Duration(seconds: 1),
          'b': const Duration(hours: 2),
        }),
        {'a': '1s', 'b': '2h'},
      );
    });

    test('Empty map', () {
      expect(converter.fromJson({}), isEmpty);
      expect(converter.toJson({}), isEmpty);
    });

    test('Invalid values throw FormatException', () {
      expect(() => converter.fromJson({'a': 'nope'}), throwsFormatException);
    });
  });
}
