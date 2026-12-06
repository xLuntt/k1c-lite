# 05 — Temperatura: new icons + heating screen
Status: done
Blocked by: 04

## Decisions
- Replace temperature icons with `Icone Bico Extrusão`, `Icone Cama aquecida`, `Icone Camara extrrusão` everywhere.
- Tapping the bico or mesa icon opens the temperature screen; câmara is sensor-only, not tappable (G3). Everywhere temps appear: Bancada, Controle, Impressão (G4).
- No material presets (G5 B). Limits: bico 300 °C (or printer max), mesa 100 °C (Creality maxBedTemp).
- G6: the wheel (`Roda de temperatura.webp`) is NOT an input — it spins as an animation while heating is active.

## Screen (from the video, 2026-11-12)
- Bottom sheet "Temp" + ✕.
- Wheel (`Roda de temperatura.webp`) with centre text "TEMP atual" / current °C / heater name ("Bocal").
  While heating is active a small ring dot orbits along the green ring (the animation of G6); no dot/orbit when the heater is off.
- "Defina temp": − [value] + (value field also typeable), steps of 1 °C (hold to repeat), clamped to limits.
- Heater selector: "Cama quente" | "Bocal" round icon buttons, selected one green; opens on the heater whose icon was tapped.
- "Sim" button (user, 2026-11-12): grey while the typed value equals the current setpoint (e.g. setpoint 0 → field 0 → grey);
  turns green when a different value is entered; tapping it sends M104/M140, the value becomes the setpoint and the button
  goes grey again. The sheet stays open (closed only by ✕).
- Target 0 = off.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-05-temperatura-arm64.apk).
- lib/ui/control/temperature_sheet.dart: showTemperatureSheet(config, Heater) — wheel asset (assets/design/temp_wheel.webp)
  with TEMP atual / °C / heater name; orbiting ring dot (radius 0.765 of half-size) while the heater has a target;
  "Defina temp" − [field] + (tap = 1 °C, hold repeats every 90 ms), helper 0–max; Cama quente | Bocal selector (field resets
  to that heater's setpoint); "Sim" grey/green per TempInput.canConfirm, sends M104/M140, stays open, sent value counts as
  setpoint until the printer reports it. Limits from Klipper max_temp (dynamic).
- Logic in printer_commands.dart: Heater enum, TempInput (test/temp_input_test.dart). Old TargetTempSheet removed.
- Design icons (TempIcons) in Bancada parameters, Controle tiles, Impressão parameters, Dispositivos card. Bico/Mesa tappable
  everywhere; câmara not tappable.
- 2026-11-12: validated by the user on the S24.
