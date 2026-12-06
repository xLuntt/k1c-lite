# 29 — Terminal: correções da revisão
Status: done
Blocked by: 28

## What
Fixes from the two-axis code review of the Terminal (tickets 27 + 28, `git diff da4c289...af2a90e`).

## Decisions (grill 2026-11-29)
- Q1 A: separate caps. Up to 1000 useful lines (commands, responses, errors) and, apart, the last 1000 noise lines
  (debug/temperature) for "Mostrar tudo". The firmware's debug flood must never push the user's commands out.
- Q2 A: when the link comes back (offline → ready, also after the app was frozen in background), re-read
  `server.gcode_store` (fill the gap without duplicating) and `printer.gcode.help`, by itself.
- Q3 A: history suggestions match on the command name (first word) only, as ticket 27 asked: "SET_" still offers
  "SET_FAN_SPEED FAN=side_fan", "side" does not.
- Q4: every extra stays (validated): long press to copy, the "N linhas … escondidas" notice, the app's own `!! erro`
  line, icons on suggestions, the extra standard G-codes (G4, M18, M105, M112, M115, M117, M204), Terminal opening
  offline.

## Scope — behaviour (spec review)
- Order: a command sent while the store is still loading goes after the stored lines (route it through the same
  buffer as live lines).
- Merge store + live by position, not by text: a genuinely repeated line (`ok`, the same error twice) that arrives
  during the load is kept. Same rule when re-reading after a reconnect (overlap = the longest suffix of what we have
  that is a prefix-aligned match in the new store window, or by store time when present).
- Saved lists: history and favourites are read from the phone before any write (sending or starring before the load
  ends must not overwrite what was saved).
- Echo check (`!! msg` already sent by Klipper) also looks at lines still buffered.
- Frozen view: unfreezes whenever the list is back at the bottom or no longer scrollable.
- Favourites match printer commands case-insensitively (one comparison rule for names everywhere: suggestions,
  history, catalog, favourites).

## Scope — standards (CODING_STANDARDS)
- Rule 6: move decisions out of widgets/state into `lib/printers/console.dart` with tests: "printing → confirm"
  (reuse the existing printing/paused predicate instead of a third copy), "online", the text a picked hint fills in
  (trailing space rule), the empty-state message choice, the store/live merge and the echo check.
- Rule 7: comments give the why for the 1.5 s echo wait, the store window (200) and the merge overlap.
- Judgement calls to apply: one shared row widget for name + description (suggestions and Comandos tab); drop
  `ConsoleLog.visible` if only tests use it; pass `ConsoleState` to the Comandos tab instead of four loose values;
  `send` checks the build generation, not only `ref.mounted`.

## Out of scope
- New features. Nothing changes in what the screens look like.

## Testing
- Unit: separate caps (1000 noise lines do not evict a command), merge (repeated lines kept, overlap not duplicated,
  command sent during load comes last), history first-word matching, favourite case-insensitive, picked-hint text,
  confirm/online predicates, echo check over buffered lines.
- Live read-only (K1C_HOST): re-read after `reconnect()` returns the store without duplicates.

## Comments
- 2026-11-29 implemented (APK builds/k1c-lite-v2-29-terminal-correcoes-revisao-arm64.apk), not installed (the user
  installs it).
- `ConsoleLog`: two queues (useful max 1000, noise max 1000) with a sequence number; `all` merges them in arrival
  order, `shown` = useful only, `hiddenCount`, `knownTail(n)` skips app-written lines (`ConsoleLine.local`).
- `ConsoleMerge`: `afterOverlap` (latest place where the last 10 known printer lines appear in the store → only what
  follows; no overlap → whole store), `skipAlreadyStored` (longest prefix of the buffered live lines equal to the
  store's suffix), `echoed`. Merge by runs of text, so genuine repeats are kept.
- `ConsoleRules`: `confirmBeforeSend(PrintPhase?)` reuses `PrintPhase.isActive` (via `printJobProvider`; preparing now
  also asks), `pickedText`, `emptyMessage`, `readingBack`. `PrinterLink.reachable` (printer_session.dart) replaces the
  two copies of "ready || klippyNotReady".
- `CommandKey` (extension type: first word, upper-case) is the one name comparison: suggestions (history matched on
  the command name only), standard merge, catalog sections, favourites toggle.
- `ConsoleNotifier`: syncs on every not-reachable → reachable edge of `snapshots` (first open, reconnect, back from
  freeze), buffering live lines and commands sent meanwhile; re-reads `gcodeHelp` too. A 15 s timer (cancelled on
  dispose) ends the first spinner when offline. History/favourites writes await the saved lists. Echo looked for among
  the live lines since the send (`_recentLive`, independent of the buffer). `send`/async paths check the generation.
- Screen: `_HintText` shared by suggestions and Comandos rows; `_CommandsTab` takes `ConsoleState`; frozen view thaws
  after a frame when the list is gone or back at the bottom. `ConsoleLog.visible/visibleOf` removed.
- Live read-only test now also reconnects and checks the second store read adds nothing already shown
  (2026-11-29: store=200, hidden=200, new after reconnect=0 of 200).

- 2026-11-29: validated by the user on the S24.
