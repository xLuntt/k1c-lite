import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:moonraker_core/util/logger.dart';

import 'dart:io';

void main() {
  final host = Platform.environment['K1C_HOST'];
  test(
    ':9999 live pushes carry the print state the start confirmation needs (read-only)',
    () async {
      await setupIsolateLogger();
      final ch = CrealityChannel(host!)..start();
      final seen = <String>[];
      final sub = ch.status.listen(
        (s) => seen.add('state=${s.printState} device=${s.deviceState} file=${s.printFileName}'),
      );
      await Future<void>.delayed(const Duration(seconds: 6));
      await sub.cancel();
      // ignore: avoid_print
      print(seen.toSet().join('\n'));
      expect(seen.any((l) => !l.startsWith('state=null')), isTrue, reason: 'printState never parsed from real pushes');
      await ch.dispose();
    },
    skip: host == null ? 'set K1C_HOST to run against a real printer' : false,
  );
}
