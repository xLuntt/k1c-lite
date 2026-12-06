# 02 — Tela inicial "Dispositivos"
Status: done
Blocked by: 01

## Decisions
- App opens on "Dispositivos(N)" (model `Modelo Tela Resumo.png`); the Bancada becomes the printer page opened from it.
- Card: status dot + On-line/Off-line, gear (→ Informações do dispositivo, ticket 03), image `K1C MODELO.png` with green name band,
  name, status chip in place of "Administrador", temps bico/mesa/câmara with the new design icons.
- Status chip: Imprimindo / Pausada / Parada etc. from Klipper; Homing / Calibrando from :9999 (`deviceState`, `state`, `autohome`) —
  map values by LISTENING (read-only) while the user homes and levels from the printer screen (G16).
- Offline: no temps, no status chip; name band grey instead of green.
- Top-right: "+" (add printer) instead of the sort icon (G17). Empty state keeps "Adicionar impressora".
- Bancada (G18): keep name ▾ quick switcher (red box) + refresh + gear; remove list and "+" (yellow box); add back arrow to Dispositivos.

## Acceptance
Opens on Dispositivos; online/offline/status correct incl. Homing and Calibrando; tap → Bancada; switcher still works.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-02-dispositivos-arm64.apk).
- Observed (read-only logger, user homed + leveled from the printer screen):
  - Homing: Klipper idle_timeout.state "Printing", homed_axes "" → x → xy → xyz; :9999 autohome "X:1 Y:0 Z:0"…; deviceState stays 0.
    ALSO: the printer's own homing reset curFeedratePct 50 → 100 — the likely real cause of v2/01's "speed back to 100%".
  - Auto bed leveling: :9999 deviceState 0 → 3 (11:49:10), bed_mesh profile "" then "default", idle_timeout "Ready" at the end
    (11:55:21) while deviceState still 3 → Calibrando only trusted while idle_timeout is "Printing".
- Code: PrinterSnapshot.idleState (idle_timeout subscribed by the session, stripped before the core parser),
  CrealityStatus.deviceState/calibrating, lib/ui/device_status.dart (+ test), lib/ui/devices_page.dart (home),
  Bancada without list/+ (back arrow to Dispositivos), assets/design/ (k1c_modelo.png, temp icons).
- 12:00:31: deviceState still 3, 5 min after leveling ended → it is sticky; the idle_timeout gate is required.
- 12:04 user cancelled a print: nexusp print_stats.state "cancelling" (unknown to the core → whole print_stats update dropped). Added PrintState.cancelling (core regen), PrintPhase/DeviceStatus/status text "Cancelando", no new print while cancelling. APK rebuilt (same name).
- 2026-11-12: validated by the user on the S24.
