import 'package:moonraker_core/data/dto/files/gcode_file.dart';

/// Sort orders of the "Arquivos locais" list.
enum FileSort {
  newest('Mais recentes'),
  name('Nome (A→Z)'),
  size('Tamanho');

  const FileSort(this.label);

  final String label;

  List<GCodeFile> apply(List<GCodeFile> files) {
    final out = [...files];
    switch (this) {
      case FileSort.newest:
        out.sort((a, b) => b.modified.compareTo(a.modified));
      case FileSort.name:
        out.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      case FileSort.size:
        out.sort((a, b) => b.size.compareTo(a.size));
    }
    return out;
  }
}

/// Pure helpers for the printer's `gcodes` root (no nesting on the K1C: flat list).
abstract final class GcodeFiles {
  static const root = 'gcodes';

  /// `server.files.get_directory {path: gcodes, extended: true}` → gcode files with metadata.
  static List<GCodeFile> fromDirectory(Map<String, dynamic> result) => [
    for (final raw in (result['files'] as List? ?? const []).cast<Map<String, dynamic>>())
      if (_isGcode(raw['filename'] as String? ?? '')) GCodeFile.fromJson(raw, root),
  ];

  static bool _isGcode(String name) {
    final n = name.toLowerCase();
    return n.endsWith('.gcode') || n.endsWith('.g') || n.endsWith('.gco');
  }

  static String withGcodeExtension(String name) {
    final n = name.trim();
    return _isGcode(n) ? n : '$n.gcode';
  }

  /// Error message (pt-BR) for an invalid new name, or null when it can be used.
  static String? renameError(String newName, String oldName, Iterable<String> existing) {
    final n = newName.trim();
    if (n.isEmpty) return 'Digite um nome';
    if (n.contains('/') || n.contains('\\')) return 'O nome não pode ter "/"';
    if (!_isGcode(n)) return 'O nome precisa terminar em .gcode';
    if (n == oldName) return 'O nome é o mesmo';
    if (existing.any((e) => e.toLowerCase() == n.toLowerCase() && e != oldName)) {
      return 'Já existe um arquivo com esse nome';
    }
    return null;
  }

  /// Absolute path of the printer's gcodes folder, from Moonraker `server.files.roots` (ticket v2/20).
  static String? gcodesRootPath(List<Map<String, dynamic>> roots) =>
      roots.where((r) => r['name'] == root).map((r) => r['path'] as String?).firstOrNull;

  static String absolutePath(String rootPath, String relative) {
    final base = rootPath.endsWith('/') ? rootPath.substring(0, rootPath.length - 1) : rootPath;
    return '$base/$relative';
  }

  /// "folder/Benchy.gcode" or "/usr/data/printer_data/gcodes/Benchy.gcode" → "Benchy.gcode".
  static String baseName(String path) => path.split('/').last;

  static Uri thumbnailUri(String host, int port, String relativePath) =>
      Uri(scheme: 'http', host: host, port: port, pathSegments: ['server', 'files', root, ...relativePath.split('/')]);

  static String formatDuration(double? seconds) {
    if (seconds == null) return '--';
    final d = Duration(seconds: seconds.round());
    final h = d.inHours, m = d.inMinutes.remainder(60);
    return h > 0 ? '${h}h ${m}min' : '${m}min';
  }

  static String formatSize(int bytes) {
    if (bytes >= 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / 1024).round()} KB';
  }
}
