# 17 — Filamento para de atualizar após trocar de rolo durante uma impressão (bug)
Status: done

## Report
Switched the spool in use during a print; afterwards the filament stopped updating, also after switching back.

## Root cause (confirmed with read-only probes on the K1C)
- `switchActiveSpool` (lib/filament/filament_store.dart) sets the per-printer marker to
  `session.lastFinishedJobEnd()`, which returns the `end_time` of the most recent history job WITHOUT checking its status.
- While printing, the most recent job is `in_progress` with `end_time = -1` (seen in server.history.list) → marker = -1.
- Every later `syncFilament` calls `server.history.list {since: -1}` → Moonraker 400
  "Unable to convert argument [since] to Number: value recieved: -1.0" (reproduced over the websocket JSON-RPC, same as
  the app) → caught as "sync failed" → nothing is ever deducted again.
- Switching back DURING a print sets -1 again (and its syncFilament first fails), so it stays stuck; it only recovers by
  chance if a switch/edit happens while no job is in progress. Editing the spool in use (SpoolEditPage → switchActiveSpool)
  has the same trap.

## Fix proposal (for the grill)
1. `lastFinishedJobEnd` skips jobs without a positive end_time / with status in_progress.
2. `syncFilament` treats a marker ≤ 0 (already stored on the phone) as invalid and repairs it instead of failing forever.
3. Design question: a job running while the spool is switched — today the whole job goes to the new spool. Option: store
   the running job's filament_used at the switch and split it (part before → old spool, rest → new spool).
4. Unit tests: marker selection with an in_progress job (-1), repair of a stored -1, split at switch (if chosen).

## Decisions (grill 2026-11-19)
- G1: marker skips running jobs; a stored invalid marker (< 0) restarts counting from the latest finished job (no retro —
  the user corrected the PETG spool by hand, −172 g).
- G2 B: a job running when the spool is switched goes wholly to the new spool (unchanged behaviour).
- G3: weighing the spool in use during a print → only what that job prints after the edit is deducted.
- G4: Filamento page shows "Não foi possível atualizar o consumo · Tentar de novo" when the history sync fails.

## Comments
- 2026-11-19 implemented (APK builds/k1c-lite-v2-17-filamento-troca-arm64.apk), awaiting validation on the S24.
  FilamentMarker (lastFinishedEnd skips in_progress/-1 → 0 when none; isValid ≥ 0; runningJobStart) and JobOffset +
  FilamentLedger.apply(offset:) in lib/filament/filament.dart (test/filament_marker_test.dart). PrinterSession.recentJobs
  replaces lastFinishedJobEnd. syncFilament repairs an invalid marker, applies/clears the offset, returns false + marks
  FilamentState.syncFailed on errors; switchActiveSpool(usedSoFarMm:) stores filament.offset.<printer> only for the spool in
  use weighed mid-print. Live read-only test: marker 1795101132 accepted by Moonraker.
- 2026-11-19: validated by the user on the S24.
