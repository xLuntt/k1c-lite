import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Every asset path used in lib/ must be declared in pubspec.yaml (v2/06: spool images were missing).
void main() {
  test('assets used in code are declared in pubspec.yaml (as a folder or the file itself)', () {
    final pubspec = File('pubspec.yaml').readAsStringSync();
    final declared = RegExp(
      r'^\s+- (assets/[^\s]+)\s*$',
      multiLine: true,
    ).allMatches(pubspec).map((m) => m.group(1)!).toSet();
    final used = <String>{}; // full paths
    final prefixes = <String>{}; // interpolated paths, e.g. 'assets/rolo/n$n-corpo.webp' → 'assets/rolo/n'
    for (final f in Directory(
      'lib',
    ).listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'))) {
      for (final m in RegExp(r"'(assets/[^'$]+)(['$])").allMatches(f.readAsStringSync())) {
        (m.group(2) == "'" ? used : prefixes).add(m.group(1)!);
      }
    }
    expect(used, isNotEmpty);
    expect(prefixes, isNotEmpty);
    for (final path in {...used, ...prefixes}) {
      final covered = declared.any((d) => d.endsWith('/') ? path.startsWith(d) : path == d);
      expect(covered, isTrue, reason: '$path: declare it (or its folder) under flutter: assets:');
    }
    for (final path in used) {
      expect(File(path).existsSync(), isTrue, reason: '$path missing');
    }
  });

  test('every spool level image exists (n1..n8 body, n1..n7 filament)', () {
    for (var n = 1; n <= 8; n++) {
      expect(File('assets/rolo/n$n-corpo.webp').existsSync(), isTrue);
      if (n < 8) expect(File('assets/rolo/n$n-fio.webp').existsSync(), isTrue);
    }
  });
}
