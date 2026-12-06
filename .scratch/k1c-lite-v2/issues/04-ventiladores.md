# 04 — Ventiladores
Status: done
Blocked by: 03

## Decisions
- Layout like `Slider, modelo.png`: card per fan, green fan icon + name + "?" + switch; when on: "NN%" + slider between small/big fan icons.
- Names (G7): model_fan = "Ventilador de extrusão", side_fan = "Ventilador auxiliar", chassis_fan = "Ventilador da câmara".
  "?" opens the matching `Referencia bico ventilador extrusão|auxiliar|camara.webp`.
- Slider sends on release only; switch on → last used % (default 100%); slider visible only when on (G8).
- Icon spins while the fan is on, speed proportional to % (G9). Plain Flutter animation (no package expected).

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-04-ventiladores-arm64.apk).
- lib/ui/control/fans_sheet.dart replaces FansSheet: one card per fan_generic the printer reports (dynamic; known K1 names get
  pt-BR labels + reference photo, unknown fans shown by their Klipper name, absent ones hidden). Switch (on → last % used or 100),
  "NN%" + slider 1..100 only when on, sent on release; SpinningFan (green design icon, RotationTransition, speed from
  PrinterCommands.fanTurnsPerSecond). "?" opens assets/design/fan_ref_{model,side,chassis}.webp. Controle tile renamed "Ventiladores".
- Removed PrinterCommands.fanToggleTarget (50 %/off icon toggle) → fanSwitchOnTarget; tests updated.
- 2026-11-12: validated by the user on the S24.
