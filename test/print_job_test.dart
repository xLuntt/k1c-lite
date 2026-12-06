import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/print/layer_table.dart';
import 'package:k1c_lite/print/print_job.dart';
import 'package:k1c_lite/print/printer_activity.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/data/dto/files/gcode_file.dart';
import 'package:moonraker_core/data/dto/machine/printer.dart';
import 'package:moonraker_core/util/logger.dart';

void main() {
  setUpAll(setupIsolateLogger);
  Map<String, dynamic> load(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;

  final objects = (load('k1c_objects_list.json')['objects'] as List).cast<String>();
  final status = load('k1c_objects_query.json')['status'] as Map<String, dynamic>;

  // Fixture: Body2 printing, 1983 s printed, Z 28.2, sdcard layer 461 (nexusp extension).
  final body2 = GCodeFile.fromJson({
    'filename': 'Body2_PLA_55m31s.gcode',
    'modified': 1.0,
    'size': 1614136,
    'layer_count': 388,
    'layer_height': 0.2,
    'first_layer_height': 0.2,
    'object_height': 50,
    'estimated_time': 3331,
    'filament_total': 4264.27,
    'gcode_start_byte': 24884,
    'gcode_end_byte': 1592403,
  }, 'gcodes');

  Printer printer({Map<String, dynamic> patch = const {}, GCodeFile? file}) {
    final p = PrinterStatusParser.applyUpdate(PrinterStatusParser.fromQuery(objects, status), patch);
    return file == null ? p : p.copyWith(currentFile: file);
  }

  final now = DateTime(2026, 11, 11, 14, 0);

  test('printing: phase, file, byte progress from metadata', () {
    final job = PrintJob.of(printer(file: body2), now: now);
    expect(job.phase, PrintPhase.printing);
    expect(job.filename, 'Body2_PLA_55m31s.gcode');
    expect(job.progress, closeTo((976850 - 24884) / (1592403 - 24884), 1e-6));
    expect(job.elapsed, const Duration(seconds: 1983));
  });

  group('remaining time: slicer estimate blended into the real pace as progress grows (ticket v2/09)', () {
    // Body2: estimated 3331 s, gcode bytes 24884..1592403, file_position 976850 → p ≈ 0.6073, print_duration 1983.88 s.
    const start = 24884, end = 1592403;
    double p(int pos) => (pos - start) / (end - start);
    double blended(double progress, double printed) =>
        (1 - progress) * ((1 - progress) * 3331 + progress * (printed / progress));

    test('mid print: weighted by progress, ETA as clock time', () {
      final job = PrintJob.of(printer(file: body2), now: now);
      expect(job.remaining!.inSeconds, closeTo(blended(p(976850), 1983.88), 1));
      expect(job.eta, now.add(job.remaining!));
    });

    test('slowed-down print (printed longer than the slicer estimate) gets MORE time left, never runs out', () {
      final normal = PrintJob.of(printer(file: body2), now: now).remaining!;
      final slow = PrintJob.of(
        printer(
          patch: {
            'print_stats': {'print_duration': 4000.0},
          },
          file: body2,
        ),
        now: now,
      ).remaining!;
      expect(slow.inSeconds, closeTo(blended(p(976850), 4000), 1));
      expect(slow, greaterThan(normal));
    });

    test('start of the print: the slicer estimate', () {
      final pos = start + ((end - start) * 0.01).round();
      final job = PrintJob.of(
        printer(
          patch: {
            'print_stats': {'print_duration': 30.0},
            'virtual_sdcard': {'file_position': pos},
          },
          file: body2,
        ),
        now: now,
      );
      expect(job.remaining!.inSeconds, closeTo(3331 * 0.99, 1)); // too early for the pace
    });

    test('near the end: follows the real pace', () {
      final pos = start + ((end - start) * 0.95).round();
      final job = PrintJob.of(
        printer(
          patch: {
            'print_stats': {'print_duration': 5000.0},
            'virtual_sdcard': {'file_position': pos},
          },
          file: body2,
        ),
        now: now,
      );
      expect(job.remaining!.inSeconds, closeTo(blended(p(pos), 5000), 1));
      expect(job.remaining!.inSeconds, closeTo(5000 / 0.95 - 5000, 30)); // ≈ real pace
    });

    test('while printing it is never hidden: at least one minute', () {
      final pos = end - 10;
      final job = PrintJob.of(
        printer(
          patch: {
            'print_stats': {'print_duration': 9000.0},
            'virtual_sdcard': {'file_position': pos},
          },
          file: body2,
        ),
        now: now,
      );
      expect(job.remaining, const Duration(minutes: 1));
    });

    CrealityStatus creality(String path, int left) => const CrealityStatus().merge(
      '{"printLeftTime": $left, "printFileName": "/usr/data/printer_data/gcodes/$path"}',
    );

    test(
      "the printer's own remaining time (:9999 printLeftTime) wins: matches its screen, follows speed changes at once",
      () {
        final job = PrintJob.of(
          printer(file: body2),
          now: now,
          creality: creality('Body2_PLA_55m31s.gcode', 6262),
        );
        expect(job.remaining, const Duration(seconds: 6262));
        expect(job.eta, now.add(const Duration(seconds: 6262)));
      },
    );

    test('printer value 0 / missing / about another file → own estimate', () {
      final own = PrintJob.of(printer(file: body2), now: now).remaining;
      expect(
        PrintJob.of(
          printer(file: body2),
          now: now,
          creality: creality('Body2_PLA_55m31s.gcode', 0),
        ).remaining,
        own,
      );
      expect(
        PrintJob.of(
          printer(file: body2),
          now: now,
          creality: const CrealityStatus(),
        ).remaining,
        own,
      );
      expect(
        PrintJob.of(
          printer(file: body2),
          now: now,
          creality: creality('Other.gcode', 6262),
        ).remaining,
        own,
      );
    });

    test("file in a subfolder: still the printer's own remaining time (ticket v2/31 bug)", () {
      final sub = printer(
        patch: {
          'print_stats': {'filename': 'pasta/Body2_PLA_55m31s.gcode'},
        },
      );
      expect(
        PrintJob.of(sub, now: now, creality: creality('pasta/Body2_PLA_55m31s.gcode', 6262)).remaining,
        const Duration(seconds: 6262),
      );
      expect(
        PrintJob.of(sub, now: now, creality: creality('outra/Body2_PLA_55m31s.gcode', 6262)).remaining,
        isNot(const Duration(seconds: 6262)),
        reason: 'same name, other folder: not this file',
      );
    });

    test('without slicer metadata: real pace only', () {
      final job = PrintJob.of(printer(), now: now);
      expect(job.remaining!.inSeconds, closeTo(1983.88 / 0.605184 - 1983.88, 2));
    });
  });

  test(
    'total = slicer layer_count (Body2 really has 388 adaptive layers); without the gcode table, Z / layer height',
    () {
      final job = PrintJob.of(printer(file: body2), now: now, layerZ: 28.2);
      expect(job.totalLayers, 388);
      expect(job.currentLayer, 141); // (28.2 - 0.2) / 0.2 + 1 — fallback only
    },
  );

  test('current layer from the gcode layer tops (ticket v2/15): Body2 adaptive layers', () {
    final table = LayerTable.fromLines(File('test/fixtures/body2_layers.txt').readAsLinesSync());
    final job = PrintJob.of(
      printer(file: body2),
      now: now,
      layerZ: 28.2,
      layers: table,
    );
    expect(job.totalLayers, 388);
    expect(job.currentLayer, table.layerAt(28.2));
    expect(job.currentLayer, isNot(141));
  });

  test('wrong metadata object_height (tower: 3 mm) does not cap the total (ticket v2/15)', () {
    final tower = GCodeFile.fromJson({
      'filename': 'Body2_PLA_55m31s.gcode', // same name as the fixture's print_stats file
      'modified': 1.0,
      'size': 1,
      'layer_count': 250,
      'layer_height': 0.2,
      'first_layer_height': 0.2,
      'object_height': 3,
    }, 'gcodes');
    final job = PrintJob.of(printer(file: tower), now: now, layerZ: 28.2);
    expect(job.totalLayers, 250);
    expect(job.currentLayer, 141);
  });

  test('layer: print_stats.info wins when Klipper provides it', () {
    final job = PrintJob.of(
      printer(
        patch: {
          'print_stats': {
            'info': {'total_layer': 250, 'current_layer': 40},
          },
        },
        file: body2,
      ),
      now: now,
      layerZ: 28.2,
    );
    expect(job.currentLayer, 40);
    expect(job.totalLayers, 250);
  });

  test('layer unknown while preparing', () {
    final job = PrintJob.of(
      printer(
        patch: {
          'print_stats': {'print_duration': 0.0},
        },
        file: body2,
      ),
      now: now,
      layerZ: 5,
    );
    expect(job.phase, PrintPhase.preparing);
    expect(job.currentLayer, isNull);
    expect(job.totalLayers, 388);
    expect(job.remaining, isNull);
  });

  group('LayerZFilter (ignores Z-hop during travel)', () {
    final t0 = DateTime(2026);
    DateTime at(int s) => t0.add(Duration(seconds: s));

    test('first sample is taken as is', () => expect(LayerZFilter(0.2).update(0.6, at(0)), 0.6));

    test('a hop of more than one layer is ignored', () {
      final f = LayerZFilter(0.2)..update(0.6, at(0));
      expect(f.update(1.0, at(1)), 0.6);
      expect(f.update(0.6, at(2)), 0.6);
      expect(f.update(0.8, at(3)), 0.8); // next layer
    });

    test('a jump that persists is accepted (e.g. app opened mid-print after a long gap)', () {
      final f = LayerZFilter(0.2)..update(0.6, at(0));
      expect(f.update(5.0, at(1)), 0.6);
      expect(f.update(5.0, at(4)), 0.6);
      expect(f.update(5.0, at(7)), 5.0);
    });

    test('going down is always accepted', () {
      final f = LayerZFilter(0.2)..update(3.0, at(0));
      expect(f.update(0.4, at(1)), 0.4);
    });
  });

  test('paused / idle / finished phases', () {
    expect(
      PrintJob.of(
        printer(
          patch: {
            'print_stats': {'state': 'paused'},
          },
        ),
        now: now,
      ).phase,
      PrintPhase.paused,
    );
    expect(
      PrintJob.of(
        printer(
          patch: {
            'print_stats': {'state': 'standby', 'filename': ''},
          },
        ),
        now: now,
      ).phase,
      PrintPhase.idle,
    );
    expect(
      PrintJob.of(
        printer(
          patch: {
            'print_stats': {'state': 'complete'},
          },
        ),
        now: now,
      ).phase,
      PrintPhase.complete,
    );
    expect(
      PrintJob.of(
        printer(
          patch: {
            'print_stats': {'state': 'cancelled'},
          },
        ),
        now: now,
      ).phase,
      PrintPhase.cancelled,
    );
  });

  test('Creality start sequence: the activity phase wins, the card shows without a file name (ticket v2/30)', () {
    final standby = printer(
      patch: {
        'print_stats': {'state': 'standby', 'filename': '', 'print_duration': 0.0},
      },
    );
    final idle = PrintJob.of(standby, now: now);
    expect(idle.phase, PrintPhase.idle);
    expect(idle.shown, isFalse);
    final starting = PrintJob.of(standby, now: now, phase: PrintPhase.preparing);
    expect(starting.phase, PrintPhase.preparing);
    expect(starting.shown, isTrue);
    expect(starting.title, 'Preparando a impressão…');
    expect(PrintJob.of(printer(), now: now).title, isNot('Preparando a impressão…'));
  });

  test('without metadata: sdcard progress, no layers', () {
    final job = PrintJob.of(printer(), now: now, layerZ: 28.2);
    expect(job.progress, closeTo(0.6052, 1e-3));
    expect(job.totalLayers, isNull);
    expect(job.currentLayer, isNull);
  });
}
