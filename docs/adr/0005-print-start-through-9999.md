# 0005 — Start prints through :9999 (the printer screen's own start), Moonraker only as fallback

Status: accepted (2026-11-21, ticket v2/20). Widens ADR 0002, which kept :9999 to the LED.

## Context
Prints started with Moonraker `printer.print.start` skip Creality's start sequence, so the printer never runs the
"Calibragem" its screen offers (adaptive bed probing: 3×3 for a small part, 7×7 for a full-bed part). nexusp has no
START_PRINT macro; the sequence lives in Creality's firmware and is reached through :9999.

## Decision
- Start with `{"method":"set","params":{"enableSelfTest":0|1,"opGcodeFile":"printprt:<absolute path>"}}`, frame copied
  from a K1C capture (OrcaSlicer #16695), `enableSelfTest` first (with `opGcodeFile` first the flag is ignored). The
  absolute path comes from Moonraker `server.files.roots`.
- The confirmation dialog carries "Calibrar antes de imprimir" (on by default, last choice remembered).
- The start is confirmed when Klipper prints the file or the :9999 `state` leaves the value it had before the tap.
- If the gcodes folder or :9999 is unavailable, the user may start through Moonraker (no Creality sequence), with a
  message naming the real cause.

## Consequences
- :9999 now also carries a command that moves the printer; it runs only from the user's confirmation.
- Verified by a differential test: screen and app starts produce identical :9999 and Klipper traces.
- A new firmware may change the frame; the exact-frame test in `test/print_start_test.dart` is where to update it.
