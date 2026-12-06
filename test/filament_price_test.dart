import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/filament.dart';
import 'package:k1c_lite/filament/money.dart';

void main() {
  Spool spool({double capacity = 1350, double remaining = 1000, double? price}) => Spool(
    id: 's1',
    type: FilamentType.pla,
    color: 0xFFFF0000,
    capacityG: capacity,
    remainingG: remaining,
    pricePerKg: price,
  );

  group('price input: per kg or per spool (ticket v2/12)', () {
    test('per spool → per kg by the spool capacity: 1350 g at R\$ 69 = R\$ 51,11/kg', () {
      expect(PriceMode.perSpool.toPerKg(69, capacityG: 1350), closeTo(51.111, 0.001));
      expect(Money.format(PriceMode.perSpool.toPerKg(69, capacityG: 1350)!), 'R\$ 51,11');
    });

    test('per kg is kept as is; invalid capacity or value → null', () {
      expect(PriceMode.perKg.toPerKg(89.9, capacityG: 1350), 89.9);
      expect(PriceMode.perSpool.toPerKg(69, capacityG: 0), isNull);
      expect(PriceMode.perKg.toPerKg(null, capacityG: 1000), isNull);
      expect(PriceMode.perKg.toPerKg(-1, capacityG: 1000), isNull);
    });
  });

  group('spent and cost', () {
    test('spent = (capacity − remaining) × price/kg', () {
      final s = spool(price: PriceMode.perSpool.toPerKg(69, capacityG: 1350));
      expect(s.spentValue, closeTo(350 * 69 / 1350, 1e-9)); // R$ 17,89
      expect(Money.format(s.spentValue!), 'R\$ 17,89');
    });

    test('no price → no money values', () {
      expect(spool().spentValue, isNull);
      expect(spool().costOf(20), isNull);
    });

    test('cost of a print = slicer grams × price/kg; no estimate → null', () {
      expect(spool(price: 100).costOf(12.5), closeTo(1.25, 1e-9));
      expect(spool(price: 100).costOf(null), isNull);
    });

    test('price survives JSON; old spools without price load fine; copyWith can clear it', () {
      final s = spool(price: 51.11);
      expect(Spool.fromJson(s.toJson()), s);
      final old = s.toJson()..remove('pricePerKg');
      expect(Spool.fromJson(old).pricePerKg, isNull);
      expect(s.copyWith(remainingG: 10).pricePerKg, 51.11);
      expect(s.copyWith(pricePerKg: () => null).pricePerKg, isNull);
    });
  });

  group('Money (pt-BR, BRL)', () {
    test('format', () {
      expect(Money.format(0), 'R\$ 0,00');
      expect(Money.format(0.555), 'R\$ 0,56');
      expect(Money.format(1234.5), 'R\$ 1.234,50');
      expect(Money.format(1234567.891), 'R\$ 1.234.567,89');
    });

    test('parse what the user types (comma or dot decimal)', () {
      expect(Money.parse('69'), 69);
      expect(Money.parse('69,90'), 69.9);
      expect(Money.parse('69.90'), 69.9);
      expect(Money.parse('1.234,56'), 1234.56);
      expect(Money.parse(''), isNull);
      expect(Money.parse('abc'), isNull);
    });

    test('field text of a stored value', () {
      expect(Money.field(51.111), '51,11');
      expect(Money.field(70), '70,00');
    });
  });
}
