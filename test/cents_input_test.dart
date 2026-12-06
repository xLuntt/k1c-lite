import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/filament/money.dart';

void main() {
  const f = CentsInputFormatter();
  TextEditingValue v(String t) => TextEditingValue(
    text: t,
    selection: TextSelection.collapsed(offset: t.length),
  );
  String type(String old, String next) => f.formatEditUpdate(v(old), v(next)).text;

  test('digits enter from the right, like bank apps: 5,3,1,2 → 0,05 → 0,53 → 5,31 → 53,12', () {
    var t = '0,00';
    final seen = <String>[];
    for (final d in ['5', '3', '1', '2']) {
      t = type(t, '$t$d');
      seen.add(t);
    }
    expect(seen, ['0,05', '0,53', '5,31', '53,12']);
  });

  test('backspace walks back; thousands get a dot', () {
    expect(type('53,12', '53,1'), '5,31');
    expect(type('0,05', '0,0'), '0,00');
    expect(type('1.234,56', '1.234,567'), '12.345,67');
  });

  test('cursor always at the end; junk ignored', () {
    final r = f.formatEditUpdate(v('0,05'), v('0,05a3'));
    expect(r.text, '0,53');
    expect(r.selection.baseOffset, r.text.length);
  });

  test('wherever the cursor is, digits enter from the right and backspace removes the last one', () {
    TextEditingValue at(String t, int o) => TextEditingValue(
      text: t,
      selection: TextSelection.collapsed(offset: o),
    );
    expect(f.formatEditUpdate(at('0,00', 0), at('50,00', 1)).text, '0,05');
    expect(f.formatEditUpdate(at('5,31', 1), at(',31', 0)).text, '0,53');
  });

  test('zero means no price', () {
    expect(Money.parse('0,00'), 0);
    expect(Money.priceOrNull('0,00'), isNull);
    expect(Money.priceOrNull('53,12'), 53.12);
  });
}
