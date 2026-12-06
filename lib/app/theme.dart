import 'package:flutter/material.dart';

/// Accent colours the user can pick in Configurações → Tema (ticket v2/08). Add new ones here.
enum AccentTheme {
  green('Verde', Color(0xFF47EA6F), Color(0xFF20A44B)),
  teal('Teal', Color(0xFF14B8A6), Color(0xFF0F766E));

  const AccentTheme(this.label, this.color, this.dark);

  final String label;
  final Color color;

  /// Darker shade for chips with white text.
  final Color dark;

  static AccentTheme byName(String? name) => values.where((a) => a.name == name).firstOrNull ?? green;
}

/// The app's dark palette: near-black greys with one accent colour, in the style of the reference app (ADR 0004).
abstract final class K1cColors {
  /// Selected accent; set at start-up and by the Tema setting (then the whole tree is rebuilt).
  static AccentTheme accent = AccentTheme.green;

  static Color get primary => accent.color;
  static Color get primaryDark => accent.dark; // white text on accent chips
  static const background = Color(0xFF0B0C0E);
  static const surface = Color(0xFF1D1F23);
  static const card = Color(0xFF26292E);
  static const cardHigh = Color(0xFF33363F);
  static const outline = Color(0xFF4B4F59);
  static const divider = Color(0xFF2F3239);
  static const textPrimary = Color(0xFFF3F3F3);
  static const textSecondary = Color(0xFF9A9A9A);
  static const error = Color(0xFFFF4747);
  static const warning = Color(0xFFFF7301);

  /// Light backdrop behind the printer picture (Dispositivos card, Informações do dispositivo).
  static const photoBackdrop = Color(0xFFEFF0F3);

  /// Money values (ticket v2/12): fixed, does not follow the accent theme.
  static const money = Color(0xFF22C55E);
}

ThemeData buildK1cTheme() {
  final scheme = ColorScheme.dark(
    primary: K1cColors.primary,
    onPrimary: Colors.black,
    secondary: K1cColors.primary,
    surface: K1cColors.surface,
    onSurface: K1cColors.textPrimary,
    onSurfaceVariant: K1cColors.textSecondary,
    surfaceContainer: K1cColors.card,
    surfaceContainerHigh: K1cColors.cardHigh,
    outline: K1cColors.outline,
    outlineVariant: K1cColors.divider,
    error: K1cColors.error,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: K1cColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: K1cColors.background,
      foregroundColor: K1cColors.textPrimary,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: K1cColors.card,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    dividerTheme: const DividerThemeData(color: K1cColors.divider, thickness: 1, space: 1),
    inputDecorationTheme: InputDecorationTheme(
      // Underlined fields: outlined ones overlapped labels in the fork.
      border: const UnderlineInputBorder(),
      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: K1cColors.primary, width: 2)),
      labelStyle: const TextStyle(color: K1cColors.textSecondary),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: K1cColors.primary,
        foregroundColor: Colors.black,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: K1cColors.primary,
      unselectedLabelColor: K1cColors.textSecondary,
      indicatorColor: K1cColors.primary,
      dividerColor: Colors.transparent,
    ),
  );
}
