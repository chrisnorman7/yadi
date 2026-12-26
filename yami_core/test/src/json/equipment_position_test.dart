import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';
import 'package:yami_core/yami_core.dart';

void main() {
  group('EquipmentPosition.fromJson', () {
    test('String is the name', () {
      final position = EquipmentPosition.fromJson('head', 'Worn on head');
      expect(position.id, 'head');
      expect(position.name, 'Worn on head');
      expect(position.requiredIds, isEmpty);
    });

    test('Map with name and required', () {
      final position = EquipmentPosition.fromJson('wield', {
        'name': 'Wielded',
        'required': ['left_hand', 'right_hand'],
      });
      expect(position.id, 'wield');
      expect(position.name, 'Wielded');
      expect(position.requiredIds, ['left_hand', 'right_hand']);
    });

    test('Map without required', () {
      final position = EquipmentPosition.fromJson('a', {'name': 'A'});
      expect(position.requiredIds, isEmpty);
    });

    test('Map with empty or null required', () {
      expect(
        EquipmentPosition.fromJson('a', {
          'name': 'A',
          'required': <String>[],
        }).requiredIds,
        isEmpty,
      );
      expect(
        EquipmentPosition.fromJson('a', {
          'name': 'A',
          'required': null,
        }).requiredIds,
        isEmpty,
      );
    });

    test('Invalid types throw FormatException', () {
      for (final value in [
        null,
        1,
        1.5,
        true,
        <String>['a'],
      ]) {
        expect(
          () => EquipmentPosition.fromJson('a', value),
          throwsFormatException,
          reason: '$value',
        );
      }
    });

    test('Empty name throws FormatException', () {
      expect(() => EquipmentPosition.fromJson('a', ''), throwsFormatException);
      expect(
        () => EquipmentPosition.fromJson('a', {'name': ''}),
        throwsFormatException,
      );
    });

    test('Missing or non-string name throws FormatException', () {
      for (final map in [
        <String, dynamic>{},
        {'required': <String>[]},
        {'name': 1},
        {'name': null},
      ]) {
        expect(
          () => EquipmentPosition.fromJson('a', map),
          throwsFormatException,
          reason: '$map',
        );
      }
    });

    test('Invalid required throws FormatException', () {
      for (final required in [
        'left_hand',
        1,
        <Object>[1],
        <Object>['a', 2],
      ]) {
        expect(
          () => EquipmentPosition.fromJson('a', {
            'name': 'A',
            'required': required,
          }),
          throwsFormatException,
          reason: '$required',
        );
      }
    });
  });

  group('EquipmentPosition.toJson', () {
    test('No required IDs gives a string', () {
      expect(
        const EquipmentPosition(id: 'head', name: 'Worn on head').toJson(),
        'Worn on head',
      );
    });

    test('Required IDs give a map', () {
      expect(
        const EquipmentPosition(
          id: 'wield',
          name: 'Wielded',
          requiredIds: ['left_hand', 'right_hand'],
        ).toJson(),
        {
          'name': 'Wielded',
          'required': ['left_hand', 'right_hand'],
        },
      );
    });
  });

  group('equipmentPositionsFromJson', () {
    test('Preserves order and mixes both forms', () {
      final positions = equipmentPositionsFromJson({
        'head': 'Worn on head',
        'wield': {
          'name': 'Wielded',
          'required': ['hand'],
        },
        'hand': 'Held in hand',
      });
      expect(positions.map((p) => p.id), ['head', 'wield', 'hand']);
      expect(positions.map((p) => p.name), [
        'Worn on head',
        'Wielded',
        'Held in hand',
      ]);
      expect(positions[1].requiredIds, ['hand']);
    });

    test('Empty map', () {
      expect(equipmentPositionsFromJson({}), isEmpty);
    });

    test('Required ID may refer to a later position', () {
      expect(
        equipmentPositionsFromJson({
          'a': {
            'name': 'A',
            'required': ['b'],
          },
          'b': 'B',
        }),
        hasLength(2),
      );
    });

    test('Unknown required ID throws FormatException', () {
      expect(
        () => equipmentPositionsFromJson({
          'a': {
            'name': 'A',
            'required': ['missing'],
          },
        }),
        throwsFormatException,
      );
    });

    test('Invalid entry throws FormatException', () {
      expect(
        () => equipmentPositionsFromJson({'a': 'A', 'b': 1}),
        throwsFormatException,
      );
    });

    test('Round trip', () {
      final json = {
        'head': 'Worn on head',
        'wield': {
          'name': 'Wielded',
          'required': ['hand'],
        },
        'hand': 'Held in hand',
      };
      final dumped = equipmentPositionsToJson(equipmentPositionsFromJson(json));
      expect(dumped, json);
      expect(dumped.keys.toList(), json.keys.toList());
      expect(
        equipmentPositionsFromJson(
          jsonDecode(jsonEncode(dumped)) as Map<String, dynamic>,
        ).map((p) => p.id),
        ['head', 'wield', 'hand'],
      );
    });
  });

  test('test_maps/equipment/equipment_positions.yaml', () {
    final yaml = File('test_maps/equipment/equipment_positions.yaml')
        .readAsStringSync();
    final positions = equipmentPositionsFromJson(yamlToMap(yaml));
    expect(positions.map((p) => p.id), [
      'head',
      'neck',
      'wield',
      'left_hand',
      'right_hand',
    ]);
    final byId = {for (final p in positions) p.id: p};
    expect(byId['head']!.name, 'Worn on head');
    expect(byId['neck']!.name, 'Worn about neck');
    expect(byId['left_hand']!.name, 'Held in left hand');
    expect(byId['right_hand']!.name, 'Held in right hand');
    expect(byId['wield']!.name, 'Wielded');
    expect(byId['wield']!.requiredIds, ['left_hand', 'right_hand']);
    expect(
      positions
          .where((p) => p.id != 'wield')
          .every((p) => p.requiredIds.isEmpty),
      isTrue,
    );
  });
}
