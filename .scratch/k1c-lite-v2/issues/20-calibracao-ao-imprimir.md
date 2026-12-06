# 20 — Impressão iniciada pelo app não faz a calibração automática da mesa
Status: done

## Report (2026-11-20)
Print started from the app: only nozzle wipe + bed height check, no automatic bed leveling (the printer's own start does it).

## Findings (read-only)
- The app starts prints with Moonraker `printer.print.start`. nexusp has no START_PRINT gcode_macro (configfile has only
  cancel_print): the start sequence lives in Creality's firmware, reached through ws :9999.
- :9999 status shows `enableSelfTest` / `withSelfTest`. Creality Print / OrcaSlicer start K1C prints (no CFS) with
  `{"method":"set","params":{"opGcodeFile":"printprt:<absolute path>","enableSelfTest":1|0}}` — enableSelfTest is the
  "Calibrate before printing" checkbox (community PRs: OrcaSlicer #16794, #13752; issue #16695).
- Absolute gcode path: Moonraker `server.files.roots` → gcodes = /usr/data/printer_data/gcodes (dynamic, not hard-coded).

## Decisions (grill 2026-11-20)
- G1: start prints through :9999 (opGcodeFile printprt + enableSelfTest), like Creality Print.
- G2 A: "Iniciar impressão?" (and the insufficient-filament dialog) gets a "Calibrar antes de imprimir" checkbox, on by
  default, remembering the last choice.
- G3 A: :9999 not connected → "Não foi possível calibrar" with "Imprimir sem calibrar" (Moonraker) or Cancelar.
- G4: the printer is printing now → no commands; the user validates on the next print with logcat recording.

## Comments
- 2026-11-20 implemented (APK builds/k1c-lite-v2-20-calibracao-arm64.apk, installed on the S24 via adb), awaiting the
  user's next print. CrealityStatus.printCommand + CrealityChannel.startPrint; GcodeFiles.gcodesRootPath/absolutePath/
  startConfirmed (test/print_start_test.dart); PrinterSession.gcodesRootPath (server.files.roots, cached); FileActions:
  _PrintConfirmDialog with the checkbox (pref print.calibrate, default on) for both dialogs, start via :9999, wait ≤ 20 s
  for Klipper/:9999 to report the file, Moonraker fallback "Imprimir sem calibrar" when :9999 is down.
  Not verified live: the printer was printing (no commands sent).
- 2026-11-21 user: "porta 9999 não está disponível" on every try. Diagnosis (adb logcat + /proc/net/tcp on the S24):
  1. PrinterSession.gcodesRootPath always failed: the moonraker_core JSON-RPC client wraps LIST results as
     {'list': [...]} (RpcResponse.result is a map) → cast error → root null → fallback dialog. Fixed (read result['list']);
     live read-only test added (K1C_HOST) — red before, green after.
  2. CrealityChannel leaked sockets: WebSocket.connect(...).timeout() keeps connecting after the timeout and the late
     socket was never read/closed; reconnect()/dispose() during a connect did the same. The S24 held 6 CLOSE_WAIT + 1
     ESTABLISHED :9999 sockets with up to 255 KB unread; the live channel timed out repeatedly. Fixed with a connect
     generation (late/overtaken sockets closed on arrival); test/creality_channel_leak_test.dart (local slow WS server)
     red → green. Print flow waits ≤ 5 s for the channel (waitConnected) and keeps it alive (listenManual).
- 2026-11-21 test print (user-authorized, most recent file, driven via adb): :9999 state 0 → 9 (Creality start
  sequence) → home XYZ → state 1 printing in 36 s — NO calibration (no deviceState 3, enableSelfTest stayed 0) and the app
  said "não confirmou o início" (it waited for Klipper/printFileName; during the start sequence only :9999 state=9).
  K1C capture (OrcaSlicer #16695, fw 1.3.5.22): {"method":"set","params":{"enableSelfTest":1,"opGcodeFile":"printprt:…"}}
  — same keys/types, but enableSelfTest FIRST; we sent opGcodeFile first. Fixed key order (exact-frame test) and the start
  confirmation now accepts :9999 state != 0 (CrealityStatus.printState). APK rebuilt + installed; needs another test print.
- 2026-11-21 test print #2 (user-authorized, PTFE_Tube_Guide_PETG_22m47s, via adb): with enableSelfTest FIRST the
  printer's status switched to enableSelfTest 1 together with state 9 (it did not before) — but the run was the same:
  wipe → home → load mesh 'default' (7x7) → 3x3 probe at 77/110/143 (the "checagem de altura da mesa") → print. No
  deviceState 3 / withSelfTest 1, no full mesh. On this firmware (DWIN V1.0.0.26, nexusp) enableSelfTest alone does not
  trigger the full calibration; the capture it came from was K1C fw 1.3.5.22. OPEN: find what this firmware needs
  (differential test against a start that does calibrate — screen / Creality Print).
- App still said "não confirmou o início" and stayed on Detalhes: Riverpod 3 pauses subscriptions of invisible
  widgets (TickerMode); the :9999 status was only watched by pages covered by Detalhes, so ref.read returned the value
  from before the tap. Fix: lib/print/print_start.dart waitForPrintStart listens itself (listenManual).
  Regression test test/print_start_wait_test.dart (covered page watching + page on top waiting): red with ref.read,
  green with listenManual. Live read-only test test/live_creality_state_test.dart (printState parsed from real pushes).
- 2026-11-21 differential test (listen-only capture of :9999 + Klipper; capture reconnects every 120 s because the
  printer stops pushing to a silent client after a few minutes): the printer screen's file dialog has a "Calibragem"
  checkbox (photo). Screen start with Calibragem on (10:29:05) and app start (10:35:12) are IDENTICAL: :9999 state 9 →
  home X/Y/Z → state 1 (~55 s), printId "local_<ts>", enableSelfTest stays 1, withSelfTest stays 0; Klipper: wipe → home →
  purge → 3x3 probe (9 points) → print. User confirmed visually ("mesmo comportamento"). On this firmware "Calibragem" =
  the 9-point probe; the original bug was only the Moonraker start path, which skips Creality's start sequence.
- 2026-11-21 large part (200x200x200, Bench_Test): screen start with Calibragem → full-bed adaptive mesh 7x7 (10..210);
  app start with "Calibrar antes de imprimir" → the same 7x7 (10..210). Calibration is adaptive to the part's area (5 mm
  test part → 3x3). Counted with Moonraker gcode_store "probe at X,Y" lines (read-only).
- 2026-11-21: validated by the user on the S24 (APK builds/k1c-lite-v2-20-calibracao-arm64.apk).
- 2026-11-21 after the review fixes (PrintStart, container subscriptions, baseline confirmation): user started a print from the app → print screen opened with "calibração iniciada".
