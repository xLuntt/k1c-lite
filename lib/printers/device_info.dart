import 'package:moonraker_core/data/dto/machine/printer.dart';

import '../files/gcode_files.dart';
import 'creality_channel.dart';
import 'printer_commands.dart';
import 'printer_config.dart';

/// Raw read-only answers used by "Informações do dispositivo". Each part is optional (nexusp varies).
class DeviceInfoRaw {
  const DeviceInfoRaw({this.printerInfo, this.serverInfo, this.systemInfo, this.historyTotals, this.diskUsage});

  /// `printer.info`
  final Map<String, dynamic>? printerInfo;

  /// `server.info`
  final Map<String, dynamic>? serverInfo;

  /// `machine.system_info` → `system_info`
  final Map<String, dynamic>? systemInfo;

  /// `server.history.totals` → `job_totals`
  final Map<String, dynamic>? historyTotals;

  /// `server.files.get_directory {path: gcodes}` → `disk_usage` (bytes: total, used, free) of the gcode storage.
  final Map<String, dynamic>? diskUsage;
}

/// Row label the info page makes editable (manual Z height override).
const heightLabel = 'Altura útil (Z)';

typedef InfoSection = ({String title, List<(String, String)> rows});

/// Builds the rows of the device info page; only values the printer really reports (ticket v2/03).
abstract final class DeviceInfo {
  static List<InfoSection> sections({
    required PrinterConfig config,
    required DeviceInfoRaw raw,
    required Printer? printer,
    required CrealityStatus? creality,
  }) {
    String? str(Object? v) {
      if (v == null) return null;
      final s = '$v'.trim();
      return s.isEmpty || s == '?' ? null : s;
    }

    Map<String, dynamic>? map(Object? v) => v is Map ? v.cast<String, dynamic>() : null;
    num? number(Object? v) => v is num ? v : null;

    final system = raw.systemInfo;
    final cpu = map(system?['cpu_info']);
    final distro = map(system?['distribution']);
    final network = map(system?['network']);
    final model = str(creality?.model);

    String? mac() {
      final wlan = map(network?['wlan0']);
      final fromWlan = str(wlan?['mac_address']);
      if (fromWlan != null) return fromWlan;
      for (final entry in (network ?? const {}).entries) {
        final m = str(map(entry.value)?['mac_address']);
        if (m != null) return m;
      }
      return null;
    }

    final macWifi = mac();
    // Everything below comes from the printer's own Klipper config (no per-model tables): works for any printer.
    final raw0 = printer?.configFile.rawConfig;
    List<num>? pair(Object? v) => v is List && v.length >= 2 && v.every((e) => e is num) ? v.cast<num>() : null;
    final meshMin = pair(map(raw0?['bed_mesh'])?['mesh_min']);
    final meshMax = pair(map(raw0?['bed_mesh'])?['mesh_max']);
    final zMax = number(map(raw0?['stepper_z'])?['position_max']);
    final kinematics = str(map(raw0?['printer'])?['kinematics']);
    // Bed size: the probing mesh is normally inset by the same margin on both sides → min + max.
    // Without a mesh, fall back to the X/Y stepper maxima.
    final bed = (meshMin != null && meshMax != null)
        ? '${_n((meshMin[0] + meshMax[0]).toDouble())} × ${_n((meshMin[1] + meshMax[1]).toDouble())} mm'
        : printer == null
        ? null
        : () {
            final l = AxisLimits.of(printer);
            return '${_n(l.max[0])} × ${_n(l.max[1])} mm';
          }();

    final travel = printer == null
        ? null
        : () {
            final l = AxisLimits.of(printer);
            String r(int a) => '${_n(l.min[a])}–${_n(l.max[a])}';
            return 'X ${r(0)} · Y ${r(1)} · Z ${r(2)}';
          }();

    final server = [
      if (str(raw.serverInfo?['nexusp_version']) case final v?) 'nexusp $v',
      if (str(raw.serverInfo?['moonraker_version']) case final v?) 'Moonraker $v',
      if (str(raw.serverInfo?['api_version_string']) case final v?) 'API $v',
    ].join(' · ');
    final os = [?str(distro?['name']), if (str(distro?['kernel_version']) case final v?) 'kernel $v'].join(' · ');
    final cpuText = [
      if (number(cpu?['cpu_count']) case final n?) '$n núcleos',
      [str(cpu?['processor']), str(cpu?['bits'])].whereType<String>().join(' '),
    ].where((s) => s.isNotEmpty).join(' · ');
    final memKb = number(cpu?['total_memory']);
    final diskTotal = number(raw.diskUsage?['total']);
    final diskUsed = number(raw.diskUsage?['used']);
    final diskFree = number(raw.diskUsage?['free']);
    final storage = diskTotal == null || diskUsed == null
        ? null
        : '${_gb(diskUsed)} de ${_gb(diskTotal)} usados${diskFree == null ? '' : ' (${_gb(diskFree)} livres)'}';

    final totals = raw.historyTotals;
    final jobs = number(totals?['total_jobs']);
    final printTime = number(totals?['total_print_time']);
    final filament = number(totals?['total_filament_used']);
    final longest = number(totals?['longest_print']);

    List<(String, String)> rows(List<(String, String?)> r) => [
      for (final (k, v) in r)
        if (v != null && v.isNotEmpty) (k, v),
    ];

    return [
      (
        title: 'Dispositivo',
        rows: rows([
          ('Nome', config.name),
          ('Modelo', model),
          ('Nome na rede', str(raw.printerInfo?['hostname'])),
          ('IP', config.host),
          ('Porta', config.port == 7125 ? null : '${config.port}'),
          ('MAC (Wi-Fi)', macWifi),
          ('Área da mesa', bed),
          (
            heightLabel,
            zMax == null && config.zHeightOverride == null
                ? null
                : '${_n(AxisLimits.usableHeight(zMax?.toDouble() ?? 0, override: config.zHeightOverride))} mm'
                      ' (${config.zHeightOverride == null ? 'automática' : 'manual'})',
          ),
          ('Curso dos eixos (Klipper)', travel),
          ('Cinemática', kinematics),
        ]),
      ),
      (
        title: 'Firmware e software',
        rows: rows([
          ('Firmware da tela', creality?.screenFirmware),
          ('Klipper', str(raw.printerInfo?['software_version'])),
          ('Servidor', server),
          ('Sistema', os),
          ('Estado', str(raw.printerInfo?['state_message'])),
        ]),
      ),
      (
        title: 'Uso',
        rows: rows([
          ('Trabalhos', jobs?.toInt().toString()),
          ('Tempo de impressão total', printTime == null ? null : GcodeFiles.formatDuration(printTime.toDouble())),
          ('Filamento total', filament == null ? null : '${(filament / 1000).toStringAsFixed(1)} m'),
          ('Impressão mais longa', longest == null ? null : GcodeFiles.formatDuration(longest.toDouble())),
        ]),
      ),
      (
        title: 'Hardware',
        rows: rows([
          ('Processador', cpuText),
          ('Memória', memKb == null ? null : '${(memKb / 1024).round()} MB'),
          ('Armazenamento', storage),
        ]),
      ),
    ].where((s) => s.rows.isNotEmpty).toList();
  }

  static String _gb(num bytes) => '${(bytes / 1e9).toStringAsFixed(2)} GB';

  static String _n(double v) => v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);
}
