# 02 — Controle tab
Status: done
Blocked by: 01

## Scope
Reference: `device_detail_ctrl_widget`, `device_move_axis_dialog`, `device_set_temp_dialog`, `device_set_speed_dialog`, `device_set_other_dialog`.
- Jog X/Y/Z, steps 1/10/50 mm → `G0 <axis><target>` absolute from real Moonraker position, clamped to `toolhead.axis_maximum`/minimum. Home `G28 X Y` / `G28 Z`.
- Temps: nozzle `M104 S`, bed `M140 S`, 0–300.
- Speed `M220 S`, up to 1000%.
- Fans `SET_FAN_SPEED FAN=model_fan|side_fan|chassis_fan SPEED=0..1`; slider 0–100%, icon tap toggles 50%/0.
- LED via port 9999 `lightSw` (verify payload; first write only with printer idle + user OK).
- While printing: jog/home disabled.
- TDD: unit tests for command mapping and the 9999 parser.

## Acceptance
Each control acts on the K1C and the UI reflects the new state.

## Comments

### 2026-11-10 — implemented, awaiting validation on S24
- Navigation follows the reference: Bancada "Tudo" → `lib/ui/control/control_page.dart` with tabs **Controle | XYZ** (replaces the planned detail tabs; files/printing become their own pages in stages 4/5, Bancada shows a "próxima etapa" snackbar for now).
- Controle: Mesa / Bico sheets (M140/M104, clamped to Klipper max_temp), Velocidade (M220, chips 50/100/150/200 + 1–1000 input), luz LED switch (port 9999 `lightSw`), Extrusão/Retração (M109 + M83 G1 E±10 F300, 170..max; disabled while printing), Ventiladores (model_fan/side_fan/chassis_fan, slider + icon toggle 50/0).
- XYZ: positions from `gcode_move.gcode_position`, D-pad + Z column, steps 1/10/50, `G90\nG0 <axis><target> F7800` (Z F600) clamped to stepper limits; home `G28 X Y` / `G28 Z`; disabled while printing/paused. Klipper errors (e.g. unhomed axis) show as snackbar.
- Deviation from the reference, deliberate: jog sends `G90` + explicit feedrate (reference sends bare `G0`), so a macro leaving G91 or a slow F can't cause a wrong/slow move.
- Left out: "Detecção automática da impressora" (self-test) — not in ticket scope; add on request.
- Tests: `printer_commands_test.dart` (12), `creality_channel_test.dart` (4, 9999 fixtures); live test now also sends harmless `M115` and reads `lightSw`. All passing. LED WRITE not tested from WSL — first write is the user's tap on the S24.
- APK: `APP_K1C/builds/k1c-lite-02-controle-arm64.apk`.

### 2026-11-10 — S24 feedback #1 (all controls worked) → changes
- Safety zone for manual moves (user): head 10 mm from X/Y edges, bed 5 mm from Z min/max (`AxisLimits.withSafetyMargins`). Any step (1/10/50) stops at the edge; at the edge or outside the zone a move further out is a no-op + snackbar (never jumps backwards). K1C safe zone: X 3..219, Y 8.5..215, Z 0..250.5.
- Z buttons were inverted: "up" now raises the bed = Z decreases (`PrinterCommands.bedUpSign = -1`).
- New quick buttons (user): Cabeça no centro (X111 Y111.75), Cabeça no canto (top-right on the D-pad: X219 Y215), Mesa no meio (Z125.25). All disabled while printing; need homed axes (Klipper error otherwise).
- Tests 19 in printer_commands_test. APK `APP_K1C/builds/k1c-lite-02b-limites-arm64.apk`. Awaiting re-validation.

### 2026-11-10 — S24 feedback #2 (margins/Z/quick buttons worked) → final changes
- Slow zone: raising the bed (Z decreasing) below Z50 uses F180 (3 mm/s); a move crossing Z50 is split: fast to Z50, then slow. Lowering is never slowed.
- Homing required: X/Y/Z jog buttons and quick buttons enabled only when `toolhead.homed_axes` contains the axis (`PrinterCommands.canJog`); banner tells which axes lack home. Home buttons always enabled (when not printing).
- Answered user question: motor-current/StallGuard collision detection only exists during homing in Klipper (K1C Z uses prtouch); not usable for normal jogs.
- Tests: 23 in printer_commands_test (30 total). APK `APP_K1C/builds/k1c-lite-02c-home-arm64.apk`.

### 2026-11-10 — S24 feedback #3 → changes
- Z safe zone is now Z5..Z245 (user): Z clamped to nominal 0..250 travel (`AxisLimits.zTravelMax`), minus 5 mm each side. Mesa no meio = Z125.
- Reconnection bug (app stuck "Conectando" after background/screen lock): Android kills the socket silently. Fixes: `PrinterSession.reconnect()` rebuilds the JsonRpcClient; watchdog reconnects if no ready/klippy state for 20 s; `_ReconnectOnResume` (main.dart) reconnects all sessions + 9999 channels when the app returns after ≥10 s hidden; small refresh button in the Bancada header (`reconnectAllPrinters`). Live test covers reconnect().
- APK `APP_K1C/builds/k1c-lite-02d-reconexao-arm64.apk`.

### 2026-11-10 — validated by user on S24 ✅ (APK 02d)
