import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/filament.dart';

void main() {
  Spool spool({FilamentType type = FilamentType.petg, String? name}) =>
      Spool(id: 's1', type: type, color: 0xFF000000, capacityG: 1000, remainingG: 700, customName: name);

  group('"Outro" with a name over a base filament (ticket v2/21)', () {
    test('label is the custom name; the base gives the density', () {
      final s = spool(name: 'Hyper PETG');
      expect(s.label, 'Hyper PETG');
      expect(s.type.grams(1000), FilamentType.petg.grams(1000));
    });

    test('no or blank name → base type label; legacy "other" stays "Outro"', () {
      expect(spool().label, 'PETG');
      expect(spool(name: '  ').label, 'PETG');
      expect(spool(type: FilamentType.other).label, 'Outro');
    });

    test('bases offered in the dialog exclude "Outro"', () {
      expect(FilamentType.bases, isNot(contains(FilamentType.other)));
      expect(FilamentType.bases.length, FilamentType.values.length - 1);
    });

    test('name survives JSON; old spools without it load fine; copyWith can clear it', () {
      final s = spool(name: 'Hyper PETG');
      expect(Spool.fromJson(s.toJson()), s);
      final old = s.toJson()..remove('customName');
      expect(Spool.fromJson(old).customName, isNull);
      expect(s.copyWith(remainingG: 10).customName, 'Hyper PETG');
      expect(s.copyWith(customName: () => null).customName, isNull);
      expect(s, isNot(spool(name: 'Outro nome')));
    });
  });
}
