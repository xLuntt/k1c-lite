import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/print/layer_table.dart';

void main() {
  group('layer table from the gcode ;Z: markers (ticket v2/15)', () {
    test('variable layer height: layer by count of layer tops at or below Z', () {
      final t = LayerTable.fromLines([';Z:0.2', 'G1 X1', ';Z:0.32', ';Z:0.44', ';Z:0.5', ';Z:0.6']);
      expect(t.count, 5);
      expect(t.layerAt(0.2), 1);
      expect(t.layerAt(0.44), 3);
      expect(t.layerAt(0.47), 3);
      expect(t.layerAt(0.6), 5);
      expect(t.layerAt(9), 5);
      expect(t.layerAt(0.05), 1);
    });

    test('repeated / out-of-order markers (e.g. sequential objects) are counted once, sorted', () {
      final t = LayerTable.fromLines([';Z:0.4', ';Z:0.2', ';Z:0.4', ';Z:0.6']);
      expect(t.count, 3);
      expect(t.layerAt(0.4), 2);
    });

    test('no markers → null', () => expect(LayerTable.tryFromLines(['G1 Z0.2', ';LAYER:0']), isNull));

    test('real files: Body2 388 layers (adaptive), tower 250', () {
      for (final (name, layers) in [('body2_layers.txt', 388), ('tower_layers.txt', 250)]) {
        final t = LayerTable.fromLines(File('test/fixtures/$name').readAsLinesSync());
        expect(t.count, layers, reason: name);
        expect(t.layerAt(50), layers);
      }
    });
  });
}
