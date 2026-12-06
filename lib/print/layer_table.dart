/// Layer tops of a gcode from the slicer's `;Z:` markers (OrcaSlicer, PrusaSlicer, Creality Print), so the current
/// layer is right even with variable layer height (ticket v2/15). Pure; the provider streams the file into it.
class LayerTable {
  LayerTable._(this._tops);

  /// Sorted, distinct layer top Z values.
  final List<double> _tops;

  int get count => _tops.length;

  static final _marker = RegExp(r'^;Z:\s*([0-9.]+)');

  static LayerTable fromLines(Iterable<String> lines) => tryFromLines(lines) ?? LayerTable._(const []);

  static LayerTable? tryFromLines(Iterable<String> lines) {
    final tops = <double>{};
    for (final line in lines) {
      if (!line.startsWith(';Z:')) continue;
      final z = double.tryParse(_marker.firstMatch(line)?.group(1) ?? '');
      if (z != null) tops.add(z);
    }
    return tops.isEmpty ? null : LayerTable._(tops.toList()..sort());
  }

  /// 1-based layer whose top is the highest at or below [z] (small tolerance for float noise); at least 1.
  int layerAt(double z) {
    var lo = 0, hi = _tops.length;
    while (lo < hi) {
      final mid = (lo + hi) >> 1;
      if (_tops[mid] <= z + 0.001) {
        lo = mid + 1;
      } else {
        hi = mid;
      }
    }
    return lo < 1 ? 1 : lo;
  }
}
