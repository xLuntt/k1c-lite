import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/app/theme.dart';

void main() {
  tearDown(() => K1cColors.accent = AccentTheme.green);

  test('palette: current green first, then teal #14B8A6 (ticket v2/08)', () {
    expect(AccentTheme.values.first, AccentTheme.green);
    expect(AccentTheme.green.color, const Color(0xFF47EA6F));
    expect(AccentTheme.teal.color, const Color(0xFF14B8A6));
    expect(AccentTheme.teal.label, 'Teal');
  });

  test('primary follows the selected accent, also inside the Material theme', () {
    K1cColors.accent = AccentTheme.teal;
    expect(K1cColors.primary, const Color(0xFF14B8A6));
    expect(buildK1cTheme().colorScheme.primary, const Color(0xFF14B8A6));
  });

  test('stored name round trip, unknown → green', () {
    expect(AccentTheme.byName('teal'), AccentTheme.teal);
    expect(AccentTheme.byName('nope'), AccentTheme.green);
    expect(AccentTheme.byName(null), AccentTheme.green);
  });
}
