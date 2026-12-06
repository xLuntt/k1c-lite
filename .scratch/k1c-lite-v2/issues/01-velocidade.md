# 01 — Velocidade: never overwrite the printer's speed; preset sheet
Status: done

## Problem (user)
Print started from the slicer at 50%; opening the app switched the printer to 100% (the app's last speed).

## Decisions
- The app sends M220 ONLY when the user opens the Velocidade sheet and picks an option. Find and remove whatever sends it otherwise.
- Selection always reflects the printer: `gcode_move.speed_factor` (live).
- Sheet like the reference screenshot: title "Velocidade" + ✕, cards with radio: Alta velocidade 125% · Padrão 100% · Estável 50% · Silencioso 25%.
- G1 A: speed not in the presets (e.g. 80%) → nothing selected, header shows "Atual: 80%".
- G2: same sheet from the Controle card and from the Impressão page.

## Acceptance
Start a print at 50% from the slicer, open the app: shows Estável 50% selected and the print stays at 50%. Picking another option changes it.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-01-velocidade-arm64.apk).
- Root cause search: K1C Lite v1 never sent M220 automatically (only on a chip tap in the old SpeedSheet). The reported
  screenshot is Creality Cloud Lite, so the overwrite most likely came from Creality's app. :9999 also exposes
  `curFeedratePct` (Creality's view of the same factor).
- Now: SpeedPreset enum (125/100/50/25) in printer_commands.dart (free-form speed() removed), lib/ui/control/speed_sheet.dart
  (live selection from gcode_move.speed_factor, "Atual: N%" when no preset matches, send only on tap, spinner, closes on success),
  opened from Controle card and Impressão "Velocidade". test/speed_preset_test.dart guards that M220 exists only in
  printer_commands.dart and only speed_sheet.dart sends it.
- 2026-11-12: validated by the user; app ⇄ slicer speed stay in sync both ways.
