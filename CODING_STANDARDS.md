# Coding standards (for review)

Judgement rules a linter cannot check. Mechanical ones live in `tools/hooks/pre-commit`, `test/guards_test.dart`,
`test/assets_declared_test.dart` and `analysis_options.yaml`. Printer behaviour behind these rules:
`docs/printer-facts.md`.

1. **Dynamic per printer.** Sizes, limits, paths, temperatures and capabilities come from what the printer reports
   (Klipper config, Moonraker roots/metadata, :9999 status). A value typed into the code for "the K1C" is a defect.
2. **Read-only by default towards the printer.** Code that sends a command to the printer runs only from an explicit
   user action (a button, a confirmation). Background code (services, providers, sync) only reads.
3. **Riverpod waits listen.** Code that waits for a provider to change (polling, "until confirmed") holds its own
   subscription (`ref.listenManual` / `ref.listen`) for the whole wait. `ref.read` inside a loop is stale on covered
   pages (Riverpod 3 pauses them).
4. **Sockets and timers have one owner.** Every connection, stream subscription and timer is closed by the object
   that opened it, including the late result of a connect that timed out or was superseded.
5. **Survive freeze and restart.** Anything kept across app background (connections, markers, timers) must recover
   when the process is frozen for minutes or recreated: re-validate stored state, never trust a value saved mid-print
   (e.g. a history job with `end_time -1`).
   A screen fed by a one-shot read plus a live stream (console store + `notify_gcode_response`, v2/29) buffers the
   stream during the read, joins the two by position (runs of lines, never "seen this text") and redoes the read on
   every reconnect.
6. **Pure logic first.** Decisions (what to show, when to retry, what a printer state means) live in plain Dart under
   `lib/print|printers|files|filament|notify|camera` with unit tests; widgets only wire them.
7. **Comments say why.** Doc comments explain the printer fact or ticket that forces the code (`ticket v2/NN`), not
   what the next line does.
8. **:9999 frames copy a capture.** A command sent to :9999 reproduces a real capture (Creality Print, the printer's
   screen) byte for byte, key order included, and has an exact-frame test naming its source. Guessing a shape from
   field names silently does nothing on this firmware (v2/20).
