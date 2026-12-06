# 31 — Trabalho de impressão: uma derivação para os dois transportes
Status: done
Blocked by: 30

## What
Architecture review 2026-11-29, candidate 2 (report: scratchpad `architecture-review-20261129.html`, not in git).
The Impressão screen (websocket, `printJobProvider` → `PrintJob.of`) and the background service (HTTP poll every
5 s in its own isolate, ADR 0006, `PrintMonitorHandler._poll`) each derive progress, remaining time and the
printer's own remaining time for the file in their own way, and the copies already disagree: the :9999
`printFileName` is the absolute path (`/usr/data/printer_data/gcodes/pasta/x.gcode`), `CrealityChannel` keeps only
the base name, and the screen compares it with Klipper's relative path (`pasta/x.gcode`), so **the printer's
remaining time disappears from the Impressão screen for files in a subfolder** (the service compares base names
and keeps it). Deepen it into one derivation, **PrintJob.of**, fed by either transport (two real adapters).

## Decisions (grill 2026-11-29)
- Q1 A: the background service builds the same moonraker_core `Printer` from its HTTP JSON
  (`PrinterStatusParser.fromQuery` + `GCodeFile.fromMetaData` for `currentFile`, all pure Dart) and calls the same
  `PrintJob.of`; its `WatchSample` comes from that `PrintJob`. The service's own progress / remaining-time code goes.
- Q2 A: "the :9999 is talking about this file" = the :9999 path ends with `'/' + <Klipper filename>` (exact with
  subfolders, no gcodes root fixed per model). `CrealityStatus.printFileName` keeps the full path.
- Q3 No: the ongoing notification keeps today's text (`Imprimindo 45% · restam 32 min`, Pausada, Cancelando,
  Preparando); only its numbers now match the screen. Layer counting (`LayerZFilter`, layer table) stays screen-only.
- Q4 A: fetching (metadata with its cache, Moonraker history's last job, thumbnail) stays in each adapter (JSON-RPC
  in `PrinterSession`, HTTP in the service). The derivation stays pure. The service's HTTP poll becomes its own
  class with an injected `http.Client`, tested with the real fixtures.

## Scope
- `PrintJob.of` takes the `CrealityStatus?` (not a pre-matched `printerLeftSeconds`) and applies the Q2 rule itself,
  so no caller can match differently; the rule lives once (e.g. `CrealityStatus.isAbout(klipperFilename)`).
- `CrealityChannel`: `printFileName` is the full :9999 path; every user of the base name (live tests, display)
  is checked.
- Background adapter, e.g. `lib/notify/print_poller.dart` (`PrintPoller(config, client)`): query
  `print_stats` + `virtual_sdcard` (+ whatever `PrintJob.of` needs for the phase and progress), metadata with the
  per-file cache, history's last job when an active print stops being active; returns the `WatchSample` built from
  `PrintJob.of(printer, creality: …, phase: PrinterActivity.fromValues(…).phase)`. `PrintMonitorHandler` keeps the
  service, notifications and thumbnail, and only calls the poller.
- `WatchSample`: built from a `PrintJob` (+ filament used, grams per mm, history status). `WatchSample.progressOf`
  and the service's call to `estimateRemainingSeconds` go (the core's `printProgress` already does the gcode-byte
  progress).
- Docs: ARCHITECTURE (print screen and notification rows: the derivation is shared; the poller), GLOSSARY if a term
  is added (adapter/poller), printer-facts (:9999 `printFileName` is the absolute path; matched by suffix).

## Out of scope
- Candidates 3–6 (command execution, snapshot assembly out of the transport, print start use case, provider
  decisions).
- Layers in the notification, new notification texts.
- Any new :9999 command; ADR 0006 stays (the isolate keeps its own sockets).

## Testing
- Unit, through `PrintJob.of`: the printer's remaining time is used for a file in a subfolder
  (`pasta/x.gcode` vs `/usr/data/printer_data/gcodes/pasta/x.gcode`), at the root, and not for another file nor for
  a same-named file in another folder; falls back to the estimate when :9999 says 0 or another file.
- Poller with a fake `http.Client` and the `test/fixtures` JSON (objects query, metadata, history): active sample
  (phase, progress, remaining), end of print from history (completed / cancelled / error), unreachable → null,
  metadata fetched once per file.
- Agreement: the same printer state gives the same progress and remaining time from the websocket `Printer` and
  from the poller's `Printer`.
- Existing `print_watch_test` / `print_job_test` cases that used `progressOf` or `printerLeftSeconds` move to the
  new interface.

## Comments
- 2026-11-29 implemented. `CrealityStatus.printFileName` keeps the :9999 absolute path; `CrealityStatus.isAbout(file)`
  is the Q2 rule; `PrintJob.of(printer, creality: …)` applies it (the `printerLeftSeconds` parameter is gone), so the
  Impressão screen keeps the printer's own remaining time for files in a subfolder.
- Background: `lib/notify/print_poller.dart` (`PrintPoller`, injected `http.Client`, closed in `onDestroy`). Same
  query as before (`print_stats&virtual_sdcard`); `PrinterStatusParser.fromPartialQuery` fills the objects the core
  requires (toolhead, gcode_move, configfile) with defaults, then the same `PrintJob.of`. `WatchSample.of(job)` for a
  live print, `WatchSample.ended(historyJob)` for a stopped one. Removed: `WatchSample.progressOf`, the service's
  own progress / remaining-time / metadata / history code.
- Deviation from Scope: the thumbnail fetch moved into `PrintPoller.thumbnail()` too (it needs the poller's metadata
  cache and is HTTP; fits Q4 "fetching stays in each adapter"). Behaviour as before (largest, next to the file).
- Known limit of the Q2 suffix rule (kept as decided, documented in `creality_channel_test`): a root file
  `Benchy.gcode` also matches a :9999 path `…/gcodes/pasta/Benchy.gcode`. Only a stale :9999 status about a
  same-named file in another folder could trigger it. Two different subfolders (`outra/` vs `pasta/`) do not match.
- Background remaining time is now null outside Imprimindo/Pausada (the PrintJob rule); no notification text used it.
- Tests: `print_poller_test` (fake client + real fixtures: active sample, agreement with the screen's `Printer`,
  subfolder, one metadata fetch per file, no metadata, history error/completed/cancelled, start sequence,
  unreachable, thumbnail), `isAbout` cases in `creality_channel_test`, subfolder cases in `print_job_test`.
- Review (standards + spec) fixed: the end-of-print sample is a pure `WatchSample.ended`, `_poll` pass-through
  inlined, `_coreRequiredObjects` name, ARCHITECTURE layer wording, test helpers (mock named `moonraker`, `standby`
  shared, `GcodeFiles.root`), completed/cancelled history cases. Left: `CrealityStatus` lives in a connection file
  (as for PrinterActivity), history job stays a raw map, no GLOSSARY entry (poller is not a domain term).
- APK: `../builds/k1c-lite-v2-31-trabalho-de-impressao-arm64.apk`.
