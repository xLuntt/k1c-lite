import 'package:flutter/widgets.dart';

/// Pictogrammers MDI icons used by the app (ticket v2/23), from the font declared as family `MDI` in pubspec.yaml.
/// Code points come from the font's `scss/_variables.scss`. Being `const`, the release build keeps only these glyphs.
/// `test/k1c_icons_test.dart` checks that the font has every code point written in this file.
abstract final class K1cIcons {
  static const nozzle = IconData(0xf18b8, fontFamily: _family); // printer-3d-nozzle-heat
  static const bed = IconData(0xf0438, fontFamily: _family); // radiator
  static const chamber = IconData(0xf0f55, fontFamily: _family); // home-thermometer-outline
  static const noPrinter = IconData(0xf1b0e, fontFamily: _family); // printer-3d-off
  static const noFiles = IconData(0xf0dcf, fontFamily: _family); // folder-open-outline
  static const gcodeFile = IconData(0xf102b, fontFamily: _family); // file-code-outline

  static const _family = 'MDI';
}
