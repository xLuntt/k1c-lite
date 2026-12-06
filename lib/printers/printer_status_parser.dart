import 'package:moonraker_core/data/dto/machine/printer.dart';
import 'package:moonraker_core/data/dto/machine/printer_builder.dart';
import 'package:moonraker_core/util/extensions/string_extension.dart';
import 'package:moonraker_core/util/logger.dart';

/// Pure helpers turning Moonraker `printer.objects.*` payloads into a [Printer].
class PrinterStatusParser {
  const PrinterStatusParser._();

  /// Objects to query/subscribe: every object Mobileraker's core knows how to parse.
  static Map<String, List<String>?> queryableObjects(List<String> objects) => {
    for (final obj in objects)
      if (obj.toKlipperObjectIdentifier().$1 != null) obj: null,
  };

  /// Builds the initial [Printer] from `printer.objects.list` + `printer.objects.query` results.
  static Printer fromQuery(List<String> objectList, Map<String, dynamic> status) {
    final builder = PrinterBuilder()..queryableObjects = List.unmodifiable(objectList);
    _apply(builder, status);
    return builder.build();
  }

  /// Builds a [Printer] from a query of only some objects (the background poll asks `print_stats` + `virtual_sdcard`,
  /// ticket v2/31): the objects the core requires but the query left out get their defaults.
  static Printer fromPartialQuery(Map<String, dynamic> status) =>
      fromQuery(status.keys.toList(), {for (final key in _coreRequiredObjects) key: <String, dynamic>{}, ...status});

  static const _coreRequiredObjects = ['toolhead', 'gcode_move', 'configfile'];

  /// Applies a `notify_status_update` params[0] map to the current [Printer].
  static Printer applyUpdate(Printer current, Map<String, dynamic> update) {
    final builder = PrinterBuilder.fromPrinter(current);
    _apply(builder, update);
    return builder.build();
  }

  static void _apply(PrinterBuilder builder, Map<String, dynamic> status) {
    for (final key in status.keys) {
      try {
        builder.partialUpdateField(key, status);
      } catch (e, s) {
        talker.error('[PrinterStatusParser] could not parse "$key"', e, s);
      }
    }
  }
}
