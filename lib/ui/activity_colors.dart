import 'package:flutter/material.dart';

import '../app/theme.dart';
import '../print/printer_activity.dart';

/// Palette of the [PrinterActivity] tones (ticket v2/30). The dot sits next to a printer name (green = free); the chip
/// is filled behind white text on the Dispositivos card (grey = free, as the reference app's "Standby").
extension ActivityColors on ActivityTone {
  static const _blue = Color(0xFF3E8CFE);

  Color get dot => switch (this) {
    ActivityTone.offline => K1cColors.textSecondary,
    ActivityTone.free || ActivityTone.printing => K1cColors.primary,
    ActivityTone.busy => _blue,
    ActivityTone.warning => K1cColors.warning,
    ActivityTone.error => K1cColors.error,
  };

  Color get chip => switch (this) {
    ActivityTone.offline || ActivityTone.free => K1cColors.textSecondary,
    ActivityTone.printing => K1cColors.primaryDark,
    ActivityTone.busy => _blue,
    ActivityTone.warning => K1cColors.warning,
    ActivityTone.error => K1cColors.error,
  };
}
