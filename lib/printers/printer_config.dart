import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// A printer the user added by hand (no discovery, see ADR 0002).
class PrinterConfig {
  const PrinterConfig({
    required this.id,
    required this.name,
    required this.host,
    this.port = 7125,
    this.zHeightOverride,
  });

  final String id;
  final String name;
  final String host;
  final int port;

  /// Usable Z height typed by the user; null = automatic from Klipper (ticket v2/07).
  final double? zHeightOverride;

  Uri get moonrakerWebsocket => Uri(scheme: 'ws', host: host, port: port, path: '/websocket');

  PrinterConfig copyWith({String? name, String? host, int? port}) => PrinterConfig(
    id: id,
    name: name ?? this.name,
    host: host ?? this.host,
    port: port ?? this.port,
    zHeightOverride: zHeightOverride,
  );

  /// [height] null = back to automatic.
  PrinterConfig withZHeight(double? height) =>
      PrinterConfig(id: id, name: name, host: host, port: port, zHeightOverride: height);

  /// Identity for the live session: renaming must not reconnect, changing the address must.
  @override
  bool operator ==(Object other) =>
      other is PrinterConfig && other.id == id && other.host == host && other.port == port;

  @override
  int get hashCode => Object.hash(id, host, port);

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'host': host,
    'port': port,
    if (zHeightOverride != null) 'zHeight': zHeightOverride,
  };

  factory PrinterConfig.fromJson(Map<String, dynamic> json) => PrinterConfig(
    id: json['id'] as String,
    name: json['name'] as String,
    host: json['host'] as String,
    port: (json['port'] as num?)?.toInt() ?? 7125,
    zHeightOverride: (json['zHeight'] as num?)?.toDouble(),
  );
}

/// Persists the printer list locally.
class PrinterConfigStore {
  static const _key = 'printers';
  static const _selectedKey = 'selected_printer';

  Future<List<PrinterConfig>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).cast<Map<String, dynamic>>().map(PrinterConfig.fromJson).toList();
  }

  Future<void> save(List<PrinterConfig> printers) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(printers.map((p) => p.toJson()).toList()));
  }

  Future<String?> loadSelected() async => (await SharedPreferences.getInstance()).getString(_selectedKey);

  Future<void> saveSelected(String id) async => (await SharedPreferences.getInstance()).setString(_selectedKey, id);
}
