# 27 — Terminal e logs
Status: done
Blocked by: 04

## What
A "Terminal" tile on Controle, right after "Ventiladores", opening a screen with the printer's G-code console on top
and a command box at the bottom. While typing, suggestions show up just above the box, matching what was typed.

## Decisions (grill 2026-11-29)
- Q1 A: full screen (own page with back), not a sheet: log fills everything above, the command box sits on the
  keyboard.
- Q2 A: firmware debug lines and temperature reports are hidden by default; a "Mostrar tudo" toggle at the top shows
  everything (raw log).
- Q3 A: suggestions come from (1) the commands the printer reports (`printer.gcode.help`, name + short description),
  (2) the standard Klipper G-codes (G0/G1, G28, G90/G91, G92, M104/M109, M140/M190, M106/M107, M220/M221, M82/M83,
  M84, M114, M400…: Klipper's own set, not per model) and (3) the commands already sent from this screen.
- Q4 A: while printing (`print_stats.state` printing or paused) each send asks "Enviar mesmo assim?" first; otherwise
  it sends right away.

## Printer facts found (read-only, 2026-11-29, printer mid-print)
- `server.gcode_store` works (asked for 1000, got 1000). Almost all of it is firmware debug:
  `// [PRES_DATA_CH1_SRC_WAVE][...]`, `// [PRES_TIME_CH1_FTR][...]`, `// [DEBUG]probe_prepare`,
  `// [PROBE_STEP_INFO]...`, `// [WHY_DEBUG]...`, `// probe at X,Y is z=...`, plus `B:60/60 T0:220/220` reports.
- `printer.gcode.help` returns 94 extended commands with descriptions (RESTART, FIRMWARE_RESTART, SET_GCODE_OFFSET,
  GET_POSITION, Creality ones like CLEAN_EXTUDE…). It does not list the plain G/M codes, hence source (2).
- Add both to `docs/printer-facts.md`.

## Scope
- Log: on open, the last 200 lines of `server.gcode_store`; then live lines from `notify_gcode_response`, plus each
  command sent (shown as `› CMD`, accent colour). Errors (`!! ...`) in red. Each line has its time (HH:mm:ss).
  Auto-scroll to the bottom unless the user scrolled up; a "jump to bottom" button then appears. Keep at most ~1000
  lines in memory.
- Filter (pure Dart, tested): hidden = temperature reports (`GCodeStoreEntry.temperatureResponsePattern`), firmware
  debug lines (`// [TAG]...` with an upper-case tag, `// probe at ...`) and internal `_` commands. Anything else is
  shown, so a new kind of line is never lost.
- Suggestions (pure Dart, tested): match on the first word, case-insensitive, prefix matches first, then contains;
  at most 5, shown as a list above the box (name in bold + description when known). Tapping one fills the box with
  the command and a space, keeping focus. Hidden when the box is empty or the text already has a space (typing
  parameters). History first among equal matches.
- History: last 50 distinct commands sent, newest first, kept on the phone (SharedPreferences, per printer).
- Send: keyboard "enviar" action or a send button; empty text does nothing; box clears after sending. Disabled with
  a hint when the printer is offline. Sent through the existing `PrinterSession.gcode`.
- Session: `PrinterSession` gains `gcodeStore(count)`, `gcodeHelp()` and a stream of `notify_gcode_response` lines.
- Update `docs/ARCHITECTURE.md` (feature row) and `GLOSSARY.md` if a new term comes up.

## Out of scope
- Parameter suggestions (e.g. `SET_FAN_SPEED FAN=`), macros editor, saving or sharing the log.

## Testing
- Unit: filter (each sample above hidden, normal responses and `!!` errors shown, "Mostrar tudo" shows all),
  suggestions (prefix/contains order, limit, case, history first, hidden after a space), history (dedupe, cap 50).
- Live read-only (K1C_HOST): `gcodeStore` and `gcodeHelp` parse. No command is sent by tests; sending is checked
  by the user on the S24 (with their go-ahead, not mid-print).

## Comments
- 2026-11-29 implemented (APK builds/k1c-lite-v2-27-terminal-logs-arm64.apk), awaiting validation on the S24 (phone was
  offline on adb, not installed).
- Logic: `lib/printers/console.dart` (`ConsoleLine`, `ConsoleFilter`, `ConsoleLog` max 1000, `CommandHint(s)`,
  `CommandSuggestions` with Klipper's standard set in pt-BR, `CommandHistory` 50); test/console_test.dart (34 tests).
  The exact text typed is not suggested back (typing "restart" still offers "RESTART").
- State: `lib/printers/console_store.dart` (`consoleProvider`, autoDispose per printer). Live lines that arrive while
  the store is read are buffered, and those already among the store's last 50 are dropped. History in
  SharedPreferences `terminal.history.<printer id>`.
- Session: `PrinterSession.gcodeStore(count)`, `gcodeHelp()`, `gcodeResponses` (notify_gcode_response).
- Screen: `lib/ui/control/terminal_page.dart`, Controle tile "Terminal" after Ventiladores (opens even offline; the box
  is then disabled with "Impressora sem conexão"). Reversed list; when scrolled up the shown lines freeze (the debug
  flood does not move the text) and a ↓ button returns to the end. Long press copies a line. No forced caps on the
  keyboard: parameter values are case-sensitive (FAN=side_fan). If the RPC fails and Klipper does not echo `!! msg`
  within 1.5 s, the error is added to the log.
- Mid-print, all of the last 200 store lines were noise: the screen then says "N linhas de debug e temperatura
  escondidas. Ative "Mostrar tudo" para ver."
- Live read-only test (K1C_HOST, mid-print): store=200, shown=0, help=94. Sending was not tested (printing; needs the
  user's go-ahead).
- speed_preset_test guard (M220 only in printer_commands.dart) now also allows console.dart: it only names M220 as a
  suggestion.

- 2026-11-29: validated by the user on the S24.
