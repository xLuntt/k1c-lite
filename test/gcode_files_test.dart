import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/files/gcode_files.dart';

void main() {
  final directory =
      (jsonDecode(File('test/fixtures/k1c_get_directory.json').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;

  group('GcodeFiles.fromDirectory', () {
    final files = GcodeFiles.fromDirectory(directory);

    test('lists every gcode of the printer, skipping the .thumbs dir', () {
      expect(files, hasLength(11));
      expect(files.map((f) => f.name), contains('3DBenchy_PLA_19m.gcode'));
    });

    test('reads the slicer metadata and the largest thumbnail', () {
      final benchy = files.firstWhere((f) => f.name == '3DBenchy_PLA_19m.gcode');
      expect(benchy.estimatedTime, 1158);
      expect(benchy.filamentWeightTotal, closeTo(10.95, 0.001));
      expect(benchy.layerHeight, 0.25);
      expect(benchy.bigImagePath, '.thumbs/3DBenchy_PLA_19m-300x300.png');
      expect(benchy.pathForPrint, '3DBenchy_PLA_19m.gcode');
    });

    test('ignores non-gcode files', () {
      final withJunk = {
        ...directory,
        'files': [
          ...(directory['files'] as List),
          {'filename': 'notes.txt', 'modified': 1.0, 'size': 3},
        ],
      };
      expect(GcodeFiles.fromDirectory(withJunk), hasLength(11));
    });
  });

  group('FileSort', () {
    final files = GcodeFiles.fromDirectory(directory);

    test('newest first by default', () {
      final sorted = FileSort.newest.apply(files);
      expect(sorted.first.name, 'Letters_PLA_1h55m0s.gcode');
      for (var i = 1; i < sorted.length; i++) {
        expect(sorted[i - 1].modified >= sorted[i].modified, isTrue);
      }
    });

    test('name is case-insensitive A→Z', () {
      final names = FileSort.name.apply(files).map((f) => f.name.toLowerCase()).toList();
      expect(names, [...names]..sort());
    });

    test('size largest first', () {
      final sorted = FileSort.size.apply(files);
      expect(sorted.first.name, 'Delta filament barrel base_Hyper PLA_49m.gcode');
    });

    test('does not mutate the input', () {
      final copy = [...files];
      FileSort.name.apply(files);
      expect(files, copy);
    });
  });

  group('GcodeFiles.renameError', () {
    const existing = ['a.gcode', 'B.gcode'];

    test('accepts a new valid name', () => expect(GcodeFiles.renameError('novo.gcode', 'a.gcode', existing), isNull));
    test('rejects empty', () => expect(GcodeFiles.renameError('  ', 'a.gcode', existing), isNotNull));
    test('rejects slashes', () => expect(GcodeFiles.renameError('x/y.gcode', 'a.gcode', existing), isNotNull));
    test('rejects names that already exist', () {
      expect(GcodeFiles.renameError('B.gcode', 'a.gcode', existing), isNotNull);
    });
    test('rejects unchanged', () => expect(GcodeFiles.renameError('a.gcode', 'a.gcode', existing), isNotNull));
    test('rejects dropping the .gcode extension', () {
      expect(GcodeFiles.renameError('novo', 'a.gcode', existing), isNotNull);
    });
  });

  test('withGcodeExtension appends the extension only when missing', () {
    expect(GcodeFiles.withGcodeExtension('peça'), 'peça.gcode');
    expect(GcodeFiles.withGcodeExtension('peça.GCODE'), 'peça.GCODE');
    expect(GcodeFiles.withGcodeExtension(' peça '), 'peça.gcode');
  });

  test('thumbnailUri points at the gcodes root on :7125, url-encoded', () {
    expect(
      GcodeFiles.thumbnailUri('192.168.1.50', 7125, '.thumbs/Body 2-300x300.png').toString(),
      'http://192.168.1.50:7125/server/files/gcodes/.thumbs/Body%202-300x300.png',
    );
  });

  test('formatters', () {
    expect(GcodeFiles.formatDuration(1158), '19min');
    expect(GcodeFiles.formatDuration(6900), '1h 55min');
    expect(GcodeFiles.formatDuration(null), '--');
    expect(GcodeFiles.formatSize(2513968), '2.4 MB');
    expect(GcodeFiles.formatSize(473775), '463 KB');
  });
}
