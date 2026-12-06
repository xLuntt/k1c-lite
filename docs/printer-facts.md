# Printer and platform facts (K1C, Creality "nexusp" firmware, Samsung S24)

Observed on the real hardware; none of this is written in any config. Each line names where it bites.
Printer: K1C, DWIN screen V1.0.0.26, Moonraker-compatible API on :7125, Creality's own websocket on :9999.

## Moonraker / Klipper (:7125)

- **Not a full Moonraker.** No `webcams` component; HTTP `/server/jsonrpc` missing (use the websocket). No START_PRINT
  gcode_macro: the start sequence lives in Creality's firmware (`configfile` has only `cancel_print`).
- **Print start:** `printer.print.start` skips Creality's start sequence (no "Calibragem"). Start through :9999 instead
  (below). Moonraker start is only the fallback when :9999 is down.
- **End of a print:** Klipper never reports `complete`. Moonraker answers 503 for ~2 s (Klipper restarts), then
  `print_stats` is `standby` with an empty filename. How it ended comes from `server.history.list` (latest job status).
- `print_stats.state` can be `cancelling` (added to the core `PrintState`). `print_stats.info` layers are always null;
  `virtual_sdcard.layer` is unreliable.
- `idle_timeout.state` is `Printing` while homing/leveling outside a print; homing has no flag of its own.
- The printer's own homing resets speed (M220) to 100 %.
- History: a running job is `in_progress` with `end_time -1`; `server.history.list {since: -1}` is rejected (400).
  `filament_used` is in mm, purge included, also for cancelled jobs.
- File metadata: `layer_count` is right (variable layer height: Body2 = 388 layers over 50 mm); `object_height` can be
  wrong (a 50 mm tower reported 3 mm). Layers are counted from the gcode's own `;Z:` markers.
- Klipper config: `stepper_z position_max 255.5`, no nominal height; bed size from `bed_mesh` `mesh_min..mesh_max`
  (10..210). Everything shown per printer comes from what it reports — no per-model constants.
- Paths: `server.files.roots` gives the gcodes folder (`/usr/data/printer_data/gcodes`).
- **Console (Terminal, v2/27):** `server.gcode_store` works, but the firmware floods it with pressure-probe debug
  (`// [PRES_DATA_CH1_SRC_WAVE][...]`, `// [DEBUG]...`, `// [WHY_DEBUG]...`, `// probe at X,Y is z=...`) and
  `B:60/60 T0:220/220` reports: mid-print, all of the last 200 lines were that (`ConsoleFilter` hides them).
  `printer.gcode.help` lists 94 extended commands with descriptions (Creality ones too, e.g. `CLEAN_EXTUDE`) but none of
  the plain G/M codes (G28, M104…), so the Terminal adds Klipper's standard set itself.
- **`printer.gcode.script` answers only when the script has run** (a PAUSE that parks the head, M109/M190 heating,
  G28): seconds to minutes, so no short RPC timeout fits. A dropped websocket does not fail the pending request either
  (moonraker_core keeps it until the client is disposed). Commands therefore go through `CommandRunner` (v2/33): one
  90 s cap, confirmation by the printer's state, and the link watched to fail at once.
- moonraker_core's JSON-RPC client wraps LIST results as `{'list': [...]}` — read them with `PrinterSession.listResult`.

## Creality websocket (:9999)

- Carries what Moonraker lacks: LED (`lightSw`), `deviceState` (3 = auto-leveling, sticky after it ends),
  `state` (print state machine: 0 idle, 9 Creality start sequence, 1 printing), `printLeftTime` (the screen's remaining
  time, follows speed changes at once), `printFileName` (absolute path, `/usr/data/printer_data/gcodes/pasta/x.gcode`;
  Klipper's `print_stats.filename` is relative to the gcodes root, so the app matches by suffix, ticket v2/31),
  `model`, `modelVersion` (DWIN firmware).
- **Start a print** (same as the screen's "Calibragem" checkbox):
  `{"method":"set","params":{"enableSelfTest":1,"opGcodeFile":"printprt:<absolute gcode path>"}}` —
  `enableSelfTest` must come **first** (with `opGcodeFile` first the flag is ignored). Calibration is adaptive: it
  probes the part's area (5 mm part → 3×3, full bed → 7×7). Screen and app starts are identical (differential test,
  ticket v2/20).
- **Start sequence timeline** (capture 2026-11-29, 7x7 calibration, ticket v2/30): `state` 0 → 9 (with
  `enableSelfTest` 1); Klipper stays `standby` with no file, `idle_timeout` goes Idle → Printing but drops to **Ready
  for ~0.5 s at Z homing and ~1.7 s just before the hand-off**; after 63 s `state` 9 → 1, `deviceState` 0 → 1 and
  `printFileName` set, Klipper `printing` in the same instant; then Klipper's own start gcode homes and probes again
  with `print_duration` 0 for > 80 s. So idle_timeout cannot gate state 9 (the app gates it by age instead).
- The first push after connecting is a full status dump, `state` included (capture 2026-11-29): after a reconnect
  the app forgets the age of `state` and takes it from that dump.
- It stops pushing to a client that never sends anything after a few minutes (reconnect, or a heartbeat).
- `WebSocket.connect(...).timeout(...)` leaks: the connect completes after the timeout and the socket sits unread;
  orphans pile up and stall new connections (see `CrealityChannel._connect`).

## Camera (WebRTC on :8000)

- `POST /call/webrtc_local` with base64(JSON offer) → base64(JSON answer). H.264 only; **software decoding only**
  (hardware decoding reboots the S24). The answer maps H.264 to PT 96 (packetization-mode 0) and PT 0 (mode 1)
  whatever the offer says.
- LAN host candidates are enough (no STUN); Google STUN is only a fallback.
- Attach the remote video to the renderer **by track id** (`setSrcObject(trackId:)`): by stream it races
  `onAddStream` and silently renders nothing after an app freeze/process restart.

## Android / Samsung S24 / Flutter

- One UI "Freecess" freezes the app process in the background (seconds to minutes); Android may also kill and recreate
  it. Anything timed or networked must survive both.
- Notification small icon must be a **PNG bitmap** to keep its colours; vector small icons are tinted white.
- Foreground service type `connectedDevice` (not `dataSync`, limited to 6 h/day on Android 15).
- `flutter_local_notifications` pinned ^22: v23 needs compileSdk 37 and AGP can't find the SDK's `android-37.0`.
- Riverpod 3 pauses the subscriptions of widgets that are not visible (TickerMode): a page covered by another stops
  updating its providers.
- Flutter tests can't decode WebP (use ffmpeg for visual checks). Asset folders must be declared in `pubspec.yaml`.
