# 08 — Configurações do app na tela inicial + temas de cor
Status: done
Blocked by: 07

## Request (user, 2026-11-12)
- The app Configurações screen (the one with Sobre / licenças) gets a button on the Dispositivos start screen, next to "+".
- New "Tema" option inside Configurações: accent colour choice. For now two: the current green (#46E96E) and teal.
- Teal is the first new colour; more may come later (design the palette as a list, not a hard-coded pair).

## Notes for implementation
- K1cColors.primary is a compile-time const used everywhere → needs a runtime theme (ThemeExtension or provider-driven
  ColorScheme) and replacing direct K1cColors.primary uses; persist the choice (SharedPreferences, per phone).
- Teal = #14B8A6 (user choice, 2026-11-12).
- Dark background stays (light theme is out of scope).

## Comments
- 2026-11-12 user: the Configurações entry belongs on the start screen (Dispositivos), next to "+".
- 2026-11-12 user: remove the Configurações gear from the Bancada (only on Dispositivos).
- 2026-11-12 implemented (APK builds/k1c-lite-v2-08-temas-arm64.apk).
  - theme.dart: AccentTheme enum (Verde #46E96E, Teal #14B8A6; add more there), K1cColors.primary/primaryDark are getters of
    K1cColors.accent; consts around them removed (19 places). accentHueFilter() hue-rotates green artwork (temperature wheel).
  - app/accent_store.dart: loadAccent() before runApp, AccentNotifier.select saves (SharedPreferences "theme.accent") and
    marks the whole element tree dirty so open pages repaint. test/accent_theme_test.dart.
  - Configurações: "Tema" → Cor de destaque (circles). Dispositivos app bar: "+" then gear → Configurações. Bancada gear removed.
    Dispositivos name band uses the accent's dark shade.
- 2026-11-12: validated by the user on the S24.
