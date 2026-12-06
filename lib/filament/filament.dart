import 'dart:math' as math;

/// Filament materials offered when adding a spool, with typical densities (g/cm³) used to turn mm into grams.
enum FilamentType {
  pla('PLA', 1.24),
  plaPlus('PLA+', 1.24),
  hyperPla('Hyper PLA', 1.24),
  petg('PETG', 1.27),
  abs('ABS', 1.04),
  asa('ASA', 1.07),
  tpu('TPU', 1.21),
  pa('PA', 1.14),
  pc('PC', 1.20),
  other('Outro', 1.24);

  const FilamentType(this.label, this.density);

  final String label;
  final double density;

  /// 1.75 mm filament (all K1-family printers).
  static const diameterMm = 1.75;

  double grams(double mm) => mm * math.pi * math.pow(diameterMm / 2, 2) / 1000 * density;

  static FilamentType byName(String? name) => values.where((t) => t.name == name).firstOrNull ?? other;

  /// Bases a named "Outro" spool can borrow its data from (ticket v2/21).
  static List<FilamentType> get bases => values.where((t) => t != other).toList();
}

/// How the user typed the spool price (ticket v2/12); stored as price per kg.
enum PriceMode {
  perKg('Preço do kg'),
  perSpool('Preço do carretel');

  const PriceMode(this.label);

  final String label;

  double? toPerKg(double? value, {required double capacityG}) {
    if (value == null || value < 0) return null;
    if (this == perKg) return value;
    return capacityG > 0 ? value / capacityG * 1000 : null;
  }
}

/// One physical spool registered by the user (ticket v2/06). Stored on the phone only.
class Spool {
  const Spool({
    required this.id,
    required this.type,
    required this.color,
    required this.capacityG,
    required this.remainingG,
    this.pricePerKg,
    this.customName,
  });

  final String id;

  /// Base material: its density turns mm into grams, also when the spool has a [customName].
  final FilamentType type;

  /// Name the user gave an "Outro" spool (e.g. "Hyper PETG"), shown instead of [type]'s label (ticket v2/21).
  final String? customName;

  String get label => (customName?.trim().isNotEmpty ?? false) ? customName!.trim() : type.label;

  /// ARGB.
  final int color;

  /// Net filament of a full spool (1000, 1350… g).
  final double capacityG;
  final double remainingG;

  /// R\$ per kg (optional, ticket v2/12).
  final double? pricePerKg;

  /// Money value of everything already out of the spool (capacity − remaining).
  double? get spentValue =>
      pricePerKg == null ? null : (capacityG - remainingG).clamp(0, capacityG) * pricePerKg! / 1000;

  /// Cost of [grams] of this filament (e.g. the slicer's estimate for a file).
  double? costOf(double? grams) => (pricePerKg == null || grams == null) ? null : grams * pricePerKg! / 1000;

  double get fraction => capacityG <= 0 ? 0 : (remainingG / capacityG).clamp(0.0, 1.0);

  /// Spool image n1 (full) … n7 (almost empty), n8 = empty.
  int get level => remainingG <= 0 ? 8 : (1 + ((1 - fraction) * 7).floor()).clamp(1, 7);

  double projectedRemaining(double usedNowG) => math.max(0, remainingG - usedNowG);

  bool isInsufficientFor(double? neededG) => neededG != null && neededG > remainingG;

  /// [pricePerKg] and [customName] are thunks so they can be cleared: `copyWith(pricePerKg: () => null)`.
  Spool copyWith({
    FilamentType? type,
    int? color,
    double? capacityG,
    double? remainingG,
    double? Function()? pricePerKg,
    String? Function()? customName,
  }) => Spool(
    id: id,
    type: type ?? this.type,
    color: color ?? this.color,
    capacityG: capacityG ?? this.capacityG,
    remainingG: remainingG ?? this.remainingG,
    pricePerKg: pricePerKg == null ? this.pricePerKg : pricePerKg(),
    customName: customName == null ? this.customName : customName(),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'color': color,
    'capacityG': capacityG,
    'remainingG': remainingG,
    if (pricePerKg != null) 'pricePerKg': pricePerKg,
    if (customName != null) 'customName': customName,
  };

  factory Spool.fromJson(Map<String, dynamic> j) => Spool(
    id: j['id'] as String,
    type: FilamentType.byName(j['type'] as String?),
    color: (j['color'] as num).toInt(),
    capacityG: (j['capacityG'] as num).toDouble(),
    remainingG: (j['remainingG'] as num).toDouble(),
    pricePerKg: (j['pricePerKg'] as num?)?.toDouble(),
    customName: j['customName'] as String?,
  );

  @override
  bool operator ==(Object other) =>
      other is Spool &&
      other.id == id &&
      other.type == type &&
      other.color == color &&
      other.capacityG == capacityG &&
      other.remainingG == remainingG &&
      other.pricePerKg == pricePerKg &&
      other.customName == customName;

  @override
  int get hashCode => Object.hash(id, type, color, capacityG, remainingG, pricePerKg, customName);
}

/// Result of applying Moonraker history to the spool in use.
class LedgerResult {
  const LedgerResult({required this.spool, required this.deductedG, required this.lastEndTime, required this.jobs});

  final Spool? spool;
  final double deductedG;
  final double lastEndTime;
  final int jobs;
}

/// "Count from now" markers over Moonraker history (ticket v2/17). The K1C reports a running job with end_time -1,
/// and `server.history.list {since: -1}` is rejected (400), so a running job must never become the marker.
abstract final class FilamentMarker {
  /// End time of the latest finished job in [jobsNewestFirst]; 0 when there is none (since 0 = all history).
  static double lastFinishedEnd(List<Map<String, dynamic>> jobsNewestFirst) {
    for (final job in jobsNewestFirst) {
      final end = job['end_time'];
      if (job['status'] != 'in_progress' && end is num && end > 0) return end.toDouble();
    }
    return 0;
  }

  static bool isValid(double? marker) => marker != null && marker >= 0;

  /// Start time of the job running now, if any.
  static double? runningJobStart(List<Map<String, dynamic>> jobsNewestFirst) {
    final job = jobsNewestFirst.where((j) => j['status'] == 'in_progress').firstOrNull;
    return (job?['start_time'] as num?)?.toDouble();
  }
}

/// Spool in use weighed during a print: that job's filament already used at that moment ([usedMm]) is in the
/// weight typed, so it is not deducted again when the job ends (ticket v2/17).
class JobOffset {
  const JobOffset({required this.startTime, required this.usedMm});

  final double startTime;
  final double usedMm;

  Map<String, dynamic> toJson() => {'startTime': startTime, 'usedMm': usedMm};

  factory JobOffset.fromJson(Map<String, dynamic> j) =>
      JobOffset(startTime: (j['startTime'] as num).toDouble(), usedMm: (j['usedMm'] as num).toDouble());

  @override
  bool operator ==(Object other) => other is JobOffset && other.startTime == startTime && other.usedMm == usedMm;

  @override
  int get hashCode => Object.hash(startTime, usedMm);
}

/// Deducts finished jobs (any status, incl. cancelled/error) from the spool in use (G10).
abstract final class FilamentLedger {
  static LedgerResult apply(
    Spool? spool,
    List<Map<String, dynamic>> jobs, {
    required double sinceEndTime,
    JobOffset? offset,
  }) {
    var last = sinceEndTime;
    var mm = 0.0;
    var count = 0;
    for (final job in jobs) {
      final end = job['end_time'];
      if (job['status'] == 'in_progress' || end is! num || end <= sinceEndTime) continue;
      var used = (job['filament_used'] as num?)?.toDouble() ?? 0;
      if (offset != null && (job['start_time'] as num?)?.toDouble() == offset.startTime) {
        used = math.max(0, used - offset.usedMm);
      }
      mm += used;
      count++;
      last = math.max(last, end.toDouble());
    }
    final grams = spool == null ? 0.0 : spool.type.grams(mm);
    return LedgerResult(
      spool: spool?.copyWith(remainingG: math.max(0, spool.remainingG - grams)),
      deductedG: grams,
      lastEndTime: last,
      jobs: count,
    );
  }
}
