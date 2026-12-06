# 32 — Montagem do snapshot fora do transporte
Status: done
Blocked by: 31

## What
Architecture review 2026-11-29, candidate 4 (report: scratchpad `architecture-review-20261129.html`, not in git).
`PrinterSession` (`lib/printers/printer_session.dart`) mixes the websocket with the deep part of the session:
joining the Klipper status (subscribe + `notify_status_update`), `idle_timeout.state` (`_takeExtras`) and the
printing file's metadata (`_withCurrentFile`, `_fetchMetadata` retry) into a `PrinterSnapshot` (`_emit`). That part
is private and only runs against a printer (`live_session_test`, K1C_HOST). Separately, `gcodeFilesProvider` and
`printerInfoProvider` each rewrite "wait until reachable" (`snapshots.firstWhere(reachable).timeout(20 s / 15 s)`).
No visible change for the user.

## Decisions (grill 2026-11-29)
- Q1 A: two tickets, this one first; commands (candidate 3) are v2/33.
- Q4 A: a pure snapshot reducer + one way to wait for the connection.

## Scope
- New pure class (e.g. `lib/printers/snapshot_assembler.dart`, `SnapshotAssembler`): no socket, no timer, no
  clock of its own (time passed in where the metadata retry needs it). Inputs: link events (connecting, offline,
  klippy not ready + message, ready), the subscribe result (objects list + status), each status update, metadata
  fetched / failed for a filename. Output: the `PrinterSnapshot` to emit, plus "fetch metadata for X now" as a
  value the session acts on (the session keeps doing the JSON-RPC call).
- Behaviour kept exactly: `idle_timeout` taken out before the core parser and carried on the snapshot; the last
  known `idleState` kept across updates that do not mention it; `currentFile` attached only when its name matches
  `print.filename`; one fetch at a time per file; 30 s before retrying a failed fetch; status updates ignored
  unless ready.
- `PrinterSession` keeps: the client, listeners, reconnect/watchdog, the RPC wrappers, and forwarding to the
  assembler. The one-line RPC wrappers stay (not in scope to move).
- `PrinterSession.untilReachable({Duration timeout})` (name free): the only "wait for the websocket" used by
  `gcodeFilesProvider` and `printerInfoProvider` (each keeps its own timeout value if different). `ConsoleNotifier`'s
  reconnect edge (`_reachable`, resync on every reconnect, CODING_STANDARDS 5) is a different need and stays.
- Docs: ARCHITECTURE "Live session" row (assembler + its test); GLOSSARY only if a domain term appears.

## Out of scope
- Candidate 3 (commands; v2/33), 5, 6.
- Changing what is subscribed or parsed; moonraker_core changes.

## Testing
- Unit, through the assembler with the real fixtures (`k1c_objects_list.json`, `k1c_objects_query.json`): ready
  snapshot from subscribe; an update changes the printer; `idle_timeout` comes out of the status, is on the
  snapshot and survives an update without it; update before ready is ignored; klippy not ready carries its message.
- Metadata: printing a file asks for its metadata once; result attached to `currentFile`; another file asks
  again; a failure waits 30 s (time injected) before asking again; a late result for a file no longer printing is
  not attached.
- `untilReachable`: completes on a reachable snapshot, times out otherwise (fake session stream).
- `live_session_test` (K1C_HOST) still passes unchanged.

## Comments

- 2026-11-30 (agent): `SnapshotAssembler` (`lib/printers/snapshot_assembler.dart`) now holds the link/status/
  `idle_timeout`/metadata logic; `PrinterSession` forwards events and acts on `AssemblerStep` (emit, metadata to
  fetch). `PrinterLink`/`PrinterSnapshot` moved to `lib/printers/printer_snapshot.dart` (re-exported by the
  session) so the assembler does not import the socket file. `untilReachable(timeout:)` replaces the two
  `firstWhere(reachable).timeout` waits (20 s files, 15 s device info). Tests: `snapshot_assembler_test` (11),
  all 315 pass; `live_session_test` against 192.168.1.50 passes unchanged.
- Code review (standards + spec): no blocking finding. Fixed: circular import, duplicated snapshot rebuilds
  (`PrinterSnapshot.copyWith`), session `current` now read from the assembler, `metadataToFetch` name, one
  `untilReachable` signature, metadata fetch sent before the emit (as before), non-map status payload ignored
  instead of thrown. Kept: a `Stream<PrinterSnapshot>` extension behind `PrinterSession.untilReachable` (tested
  without a socket).
- APK: `../builds/k1c-lite-v2-32-montagem-do-snapshot-arm64.apk`. No visible change expected: check status chip,
  Impressão progress/ETA (metadata), Arquivos list and Informações do dispositivo load after opening the app.
