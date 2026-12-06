# 07 — Altura Z automática por impressora (limite de segurança dinâmico)
Status: done
Blocked by: 06

## Request (user, 2026-11-12)
The manual-move Z safety zone must not assume the K1C. Read each printer's real height automatically and apply the
5 mm margin on both ends: e.g. a 330 mm printer → Z 5..325; the K1C (250 mm) keeps Z 5..245.

## Context
- v1 hard-codes `AxisLimits.zTravelMax = 250` (lib/printers/printer_commands.dart) because Klipper's
  stepper_z position_max on the K1C is 255.5 (overtravel), not the 250 mm build height.
- So "the height" needs a source that gives 250 on the K1C, not 255.5.

## To decide at implementation (probe read-only first)
- Candidate sources: a :9999 field for build height, Creality printer.cfg extras, bed_mesh/other config sections,
  or position_max rounded down to the nearest 10 mm (255.5 → 250, 330 → 330) as fallback.
- Optional manual override per printer in Informações do dispositivo if no reliable source exists.

## Acceptance
K1C stays Z 5..245; the limit follows the printer's height with no per-model constant; tests in printer_commands_test.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-07-altura-z-arm64.apk).
- Probe (read-only): the K1C's whole configfile.settings has no 250 anywhere; only stepper_z position_max 255.5; :9999 has no height.
  → AxisLimits.usableHeight = position_max rounded down to 10 mm (255.5 → 250, 330 → 330, 305 → 300), capped by position_max;
  manual override per printer (PrinterConfig.zHeightOverride, JSON "zHeight") editable in Informações do dispositivo
  ("Altura útil (Z)" row, Automática / Salvar). zTravelMax constant removed. XYZ tab reads the latest saved override.
- Tests: printer_commands_test (usable height, 330 → 5..325, override), device_info_test (automática / manual).
- 2026-11-12: validated by the user on the S24.
