import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/printer_commands.dart';

void main() {
  test('the four presets of the reference app', () {
    expect(SpeedPreset.values.map((p) => (p.label, p.percent)), [
      ('Alta velocidade', 125),
      ('Padrão', 100),
      ('Estável', 50),
      ('Silencioso', 25),
    ]);
    expect(SpeedPreset.stable.command, 'M220 S50');
  });

  test('selection follows the printer speed_factor', () {
    expect(SpeedPreset.matching(0.5), SpeedPreset.stable);
    expect(SpeedPreset.matching(1.0), SpeedPreset.normal);
    expect(SpeedPreset.matching(1.25), SpeedPreset.high);
    expect(SpeedPreset.matching(0.2500001), SpeedPreset.silent);
    expect(SpeedPreset.matching(0.8), isNull); // custom speed → nothing selected, "Atual: 80%"
    expect(SpeedPreset.matching(null), isNull);
  });

  test('percentOf rounds the speed_factor', () {
    expect(SpeedPreset.percentOf(0.799999), 80);
    expect(SpeedPreset.percentOf(null), isNull);
  });

  test('speed is sent from one place only: the Velocidade sheet (ticket v2/01)', () {
    final dartFiles = Directory(
      'lib',
    ).listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.dart'));
    // A speed command being built ('M220 S…'); the bare name (a Terminal suggestion, v2/27) is not a sender.
    final m220 = [
      for (final f in dartFiles)
        if (f.readAsStringSync().contains(RegExp(r"M220 S"))) f.path,
    ];
    final senders = [
      for (final f in dartFiles)
        if (f.readAsStringSync() case final src when src.contains('SpeedPreset') && src.contains('.command')) f.path,
    ];
    expect(m220, ['lib/printers/printer_commands.dart']);
    expect(senders, ['lib/ui/control/speed_sheet.dart']..sort());
  });
}
