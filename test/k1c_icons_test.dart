import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/ui/k1c_icons.dart';

/// Code points covered by the font's cmap format-12 subtable (MDI glyphs live above U+FFFF).
bool Function(int) _cmap12(ByteData d) {
  final tables = d.getUint16(4);
  for (var i = 0; i < tables; i++) {
    final rec = 12 + 16 * i;
    if (String.fromCharCodes(Uint8List.sublistView(d, rec, rec + 4)) != 'cmap') continue;
    final cmap = d.getUint32(rec + 8);
    for (var j = 0; j < d.getUint16(cmap + 2); j++) {
      final sub = cmap + d.getUint32(cmap + 4 + 8 * j + 4);
      if (d.getUint16(sub) != 12) continue;
      final groups = d.getUint32(sub + 12);
      return (cp) {
        for (var g = 0; g < groups; g++) {
          final o = sub + 16 + 12 * g;
          if (cp >= d.getUint32(o) && cp <= d.getUint32(o + 4)) return true;
        }
        return false;
      };
    }
  }
  throw StateError('no cmap format 12');
}

void main() {
  test('every icon code point in k1c_icons.dart exists in the bundled MDI font', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    expect(pubspec, contains('family: MDI'));
    expect(pubspec, contains('asset: assets/fonts/materialdesignicons-webfont.ttf'));
    expect(pubspec, contains('- assets/fonts/MDI-LICENSE.md'), reason: 'licence page reads it (lib/app/licences.dart)');

    final source = File('lib/ui/k1c_icons.dart').readAsStringSync();
    final codePoints = [
      for (final m in RegExp(r'IconData\((0x[0-9a-fA-F]+), fontFamily: _family\)').allMatches(source))
        int.parse(m.group(1)!),
    ];
    expect(codePoints, hasLength(RegExp(r'IconData\(').allMatches(source).length), reason: 'unexpected IconData form');
    expect(codePoints, isNotEmpty);

    final covered = _cmap12(
      ByteData.sublistView(File('assets/fonts/materialdesignicons-webfont.ttf').readAsBytesSync()),
    );
    for (final cp in codePoints) {
      expect(covered(cp), isTrue, reason: '0x${cp.toRadixString(16)} missing from the font');
    }
    expect(covered(0x10ffff), isFalse);
    expect(K1cIcons.nozzle.fontFamily, 'MDI');
  });
}
