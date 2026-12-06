# 30 — Atividade da impressora (um module só)
Status: done
Blocked by: 29

## What
Architecture review 2026-11-29, candidate 1 (report: scratchpad `architecture-review-20261129.html`, not in git).
"Is it printing / busy / online?" is decided in ~12 places that disagree. Deepen it into one module, **Printer
activity** (GLOSSARY), that every screen and the background service ask.

## Decisions (grill 2026-11-29)
- Q1: the Creality start sequence (:9999 `state` 9, Klipper still standby) is active, phase Preparando: blocks a new
  print start, the Terminal asks before sending, the chip shows Preparando, the notification bridge starts.
- Q2: Cancelando is active everywhere. Active = Preparando (incl. state 9), Imprimindo, Pausada, Cancelando.
- Q3 A: the background service (ADR 0006, own isolate) uses the same rule, fed plain values (Klipper state string,
  :9999 state). The rest of its duplication (metadata, progress, remaining time) stays for candidate 2.
- Q4 B: busy outside a print (Homing, Calibrando, Ocupada) blocks starting a print and Extrusão/Retração. Jog and
  Terminal stay free (Klipper queues).
- Q5 A: one word per state for the chip and the title, feminine (a impressora): Parada, Preparando, Imprimindo,
  Pausada, Cancelando, Concluída, Cancelada, Erro, Homing, Calibrando, Ocupada, Indisponível, Conectando, Offline.
  The v2/25 descriptions stay; Homing/Calibrando/Ocupada/Preparando (state 9) get short new ones.
- Q6 A: during state 9 the Impressão screen shows Preparando with Pausar/Cancelar disabled until Klipper prints (no
  captured :9999 frame to stop the sequence, CODING_STANDARDS rule 8).
- Q7: the Terminal confirms only while a print is active, not while merely busy.
- Q8 A: name "Printer activity" / `PrinterActivity` in `lib/print/`; `PrintPhase` becomes part of it.

## Scope
- `lib/print/printer_activity.dart` (pure, tested): from the snapshot (link, Klipper print state, print duration,
  idle_timeout, homed axes) + :9999 status (state, deviceState) → link, phase, busy kind, label/description/colour
  role, and the rules: reachable, active, canStartPrint, canExtrude, canPause, canResume, canCancel,
  confirmBeforeSend. A plain-values entry for the background isolate.
- Callers switch to it, then the copies go: `DeviceStatus` (ui/device_status.dart), `PrinterStatusText`
  (ui/printer_status_text.dart), `_isBusy` (control_page), Bancada's `active`, `PrintWatch._activeStates` and its
  copy in print_monitor_service, the hand-written `ready || klippyNotReady` (devices_page, device_info_page,
  printer_providers), `ConsoleRules.confirmBeforeSend`. `GcodeFiles.canStartPrint` and `PrintStart.confirmed` use the
  module's rules.
- A provider `printerActivityProvider(config)` combining `printerSnapshotProvider` and `crealityStatusProvider`.
- Docs: ARCHITECTURE (feature row + layers), GLOSSARY already has the term.

## Out of scope
- Candidate 2 (one sample → print job derivation for both transports, the subfolder remaining-time bug).
- Any new :9999 command.

## Testing
- Unit, through the module's interface only: every phase from Klipper states; state 9 → Preparando + active + no
  pause/cancel; deviceState 3 trusted only while idle_timeout Printing; homing by homed axes; cancelling active; busy
  blocks start and extrusion but not send; labels per state (one word, feminine); plain-values entry agrees with the
  snapshot entry for the same inputs.
- Existing tests that covered the removed copies (device_status_test, print_watch_test active cases) move to or call
  the module.

## Comments
- 2026-11-29 implemented. `lib/print/printer_activity.dart`: `PrinterActivity` (`of(snapshot, creality)` and
  `fromValues(...)` for the background isolate), `PrintPhase` (moved here; idle label now "Parada"), `PrinterBusy`,
  `ActivityTone` (palette in `ui/activity_colors.dart`: dot and chip). Rules: reachable, active, canStartPrint,
  canExtrude, canJog, canPause/Resume/Cancel, confirmBeforeSend, plus whyNoStart / whyNoExtrude texts.
  `printerActivityProvider(config)`; `printJobProvider` takes the activity's phase.
- Removed: `DeviceStatus`, `PrinterStatusText`, `_isBusy`, Bancada's `active`, `PrintWatch._activeStates` and the
  service's copy, hand-written `ready || klippyNotReady`, `ConsoleRules.confirmBeforeSend`, `GcodeFiles.canStartPrint`.
  `PrintStart.confirmed` uses `PrinterActivity.klipperPhase`. Tests: `printer_activity_test` (+ moved cases in
  `print_watch_test`, `print_job_test`; `device_status_test` deleted).
- State 9 guard, settled by a read-only capture of a real start (2026-11-29, user started a print; logs
  `watch-printer.py` + a 0.3 s Klipper poll): idle_timeout is NOT "Printing" all along — "Ready" for ~0.5 s at Z
  homing and ~1.7 s before the hand-off; state 9 lasted 63 s, then 9 → 1 with Klipper printing at once (facts in
  docs/printer-facts.md). The first guard (idle_timeout "Printing") would have flickered Parada/Preparando, opened the
  start button in the gaps and could post a false end notice from the background. Replaced by an **age limit**:
  state 9 counts while Klipper is standby and the 9 arrived < 5 min ago (`CrealityStatus.printStateSince`, set when the
  pushed state changes; `PrinterActivity.startSequenceLimit`). A stale 9 (client the printer stopped pushing to) stops
  counting after 5 min, long before a print ends. The background query no longer needs idle_timeout.
  Also fixed on the way: the optimistic LED switch replaced the whole :9999 status (print state, file, remaining time
  lost until the next push); now `withLight` keeps the rest.
- Other visible changes: labels feminine (Parada, Pausada, Concluída, Cancelada; chip "Standby" → "Parada");
  Arquivos says why a print can't start (print or Homing/Calibrando/Ocupada); Extrusão says "Indisponível agora
  (Homing)" while busy; Impressão shows a "Preparando a impressão…" card during state 9 with Pausar/Cancelar
  disabled, and the bar stays (disabled) while Cancelando; ongoing notification without a file name during state 9.
- Review (standards + spec) fixed: GLOSSARY name (`activity`, not `status`), file-name title moved to `PrintJob.title`,
  extrusion reason in the module, canExtrude = canStartPrint, PrintJob gets the phase instead of raw values, X/Y/Z
  homed via containsAll, state 9 has its own description, direct tests for canJog/whyNoStart/whyNoExtrude.
  Left as is: the pure module imports `printers/printer_session.dart` for `PrinterSnapshot`/`PrinterLink` (moving
  them is a separate cleanup); the filament code still asks `PrintJob.of(printer).phase.isActive` (Klipper only; no
  filament flows before Klipper prints, and Cancelando now counts, so the sync runs when the cancel finishes).
- APK: builds/k1c-lite-v2-30-atividade-impressora-arm64.apk
- 2026-11-29 second review (standards + spec, cf031dc..a0eebc9), fixed:
  - Reconnect kept the age of an old state 9 (frozen app missing a whole 9 → 1 → 0 cycle, then a new start read as
    Parada): `CrealityStatus.reconnected()` forgets the age on every connect; the connect dump carries `state` and
    stamps it again; a push without `state` never stamps it.
  - State 9 was ignored while Klipper still showed `error` from the last job: now any non-active Klipper state
    (standby, complete, cancelled, error) + a fresh 9 = Preparando.
  - Background false alert: a start sequence aborted before Klipper printed made the watch end with the previous
    job from history (false "Impressão finalizada"). `PrintWatch` now alerts only for the file it saw Klipper print,
    and only when the history job is that file. Trade-off: a service seeded active that never sees the file (print
    ended between the app seeing it and the first poll, seconds) ends silently.
  - `fromValues` takes the `CrealityStatus` (state, its age and deviceState no longer travel apart); `CrealityStatus`
    has one copy method (`_copy`) used by merge, withLight and reconnected; stale doc comments fixed.
  Tests: 287 pass (new: reconnect age, state 9 after complete/cancelled/error, aborted start, other history file).

- 2026-11-29: validated by the user on the S24 (APK builds/k1c-lite-v2-30-atividade-impressora-arm64.apk).
