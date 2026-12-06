import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k1c_lite/printers/creality_channel.dart';
import 'package:k1c_lite/printers/device_info.dart';
import 'package:k1c_lite/printers/printer_config.dart';
import 'package:k1c_lite/printers/printer_status_parser.dart';
import 'package:moonraker_core/util/logger.dart';

void main() {
  setUpAll(setupIsolateLogger);

  Map<String, dynamic> result(String name) =>
      (jsonDecode(File('test/fixtures/$name').readAsStringSync()) as Map<String, dynamic>)['result']
          as Map<String, dynamic>;

  final objects = (result('k1c_objects_list.json')['objects'] as List).cast<String>();
  late final printer = PrinterStatusParser.fromQuery(
    objects,
    result('k1c_objects_query.json')['status'] as Map<String, dynamic>,
  );
  const config = PrinterConfig(id: 'a', name: 'Minha K1C', host: '192.168.1.50');
  final creality = const CrealityStatus().merge(
    jsonEncode({
      'model': 'K1C',
      'modelVersion': 'printer hw ver:;printer sw ver:;DWIN hw ver:CR4SU200382C13;DWIN sw ver:V1.0.0.26.20251024S;',
    }),
  );

  final raw = DeviceInfoRaw(
    printerInfo: result('k1c_printer_info.json'),
    serverInfo: result('k1c_server_info.json'),
    systemInfo: result('k1c_system_info.json')['system_info'] as Map<String, dynamic>,
    historyTotals: result('k1c_history_totals.json')['job_totals'] as Map<String, dynamic>,
    diskUsage: result('k1c_get_directory.json')['disk_usage'] as Map<String, dynamic>,
  );

  Map<String, String> flat(List<InfoSection> sections) => {
    for (final s in sections)
      for (final r in s.rows) r.$1: r.$2,
  };

  test('identity and network', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: raw, printer: printer, creality: creality));
    expect(rows['Nome'], 'Minha K1C');
    expect(rows['Modelo'], 'K1C');
    expect(rows['Nome na rede'], 'K1C-0000');
    expect(rows['IP'], '192.168.1.50');
    expect(rows['MAC (Wi-Fi)'], '02:00:00:00:00:01');
  });

  test('dimensions come from the printer config, not from a model table', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: raw, printer: printer, creality: creality));
    expect(rows['Área da mesa'], '220 × 220 mm'); // bed_mesh 10..210 → 10 + 210
    expect(rows['Altura útil (Z)'], '250 mm (automática)'); // stepper_z position_max 255.5 rounded down (v2/07)
    expect(rows['Cinemática'], 'corexy');
    expect(rows['Curso dos eixos (Klipper)'], matches(RegExp(r'^X .+ · Y .+ · Z .+$')));
  });

  test('manual Z height shows as manual', () {
    final rows = flat(
      DeviceInfo.sections(config: config.withZHeight(248), raw: raw, printer: printer, creality: creality),
    );
    expect(rows['Altura útil (Z)'], '248 mm (manual)');
  });

  test('firmware/software: screen firmware from :9999, nexusp, no "?" values', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: raw, printer: printer, creality: creality));
    expect(rows['Firmware da tela'], 'V1.0.0.26.20251024S');
    expect(rows['Servidor'], 'nexusp v0.1.1 · API 1.4.0');
    expect(rows['Sistema'], 'Buildroot 2020.02.1 · kernel 5.10.186');
    expect(rows.values, isNot(contains('?')));
    expect(rows.containsKey('Klipper'), isFalse); // software_version "?"
  });

  test('usage from Moonraker history totals', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: raw, printer: printer, creality: creality));
    expect(rows['Trabalhos'], '17');
    expect(rows['Tempo de impressão total'], '8h 3min'); // 29013 s
    expect(rows['Filamento total'], '64.7 m');
    expect(rows['Impressão mais longa'], '1h 56min'); // 7009 s
  });

  test('hardware', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: raw, printer: printer, creality: creality));
    expect(rows['Processador'], '2 núcleos · mips 32bit');
    expect(rows['Memória'], '201 MB');
    // gcode storage (total 6846967808, used 319905792, free 6157492224 bytes), not the SD card size
    expect(rows['Armazenamento'], '0.32 GB de 6.85 GB usados (6.16 GB livres)');
  });

  test('everything missing: only config rows, no crash', () {
    final rows = flat(DeviceInfo.sections(config: config, raw: const DeviceInfoRaw(), printer: null, creality: null));
    expect(rows.keys, containsAll(['Nome', 'IP']));
    expect(rows.containsKey('MAC (Wi-Fi)'), isFalse);
  });
}
