# 33 — Execução de comandos com resultado
Status: done
Blocked by: 32

## What
Architecture review 2026-11-29, candidate 3 (report: scratchpad `architecture-review-20261129.html`, not in git).
The pure parts (`PrinterCommands`, `SpeedPreset`, `TempInput`) are tested, but the bugs live in the callers, each of
which builds its own send:
- `gcodeSender` (`ui/control/control_page.dart`) is a pass-through + snackbar, imported back by the sheets
  (`fans_sheet`, `speed_sheet`, `temperature_sheet`: a circular import);
- `PrinterSession.gcode` uses `timeout: Duration.zero` (wait forever: Klipper answers `printer.gcode.script` only
  when the script ends), so a printer that stops answering leaves a spinner turning forever;
- each screen has its own "pending until the state changes": Impressão (`_pending` + 90 s timer, cleared inside
  `build`), fans (`_pending` until the reported %), temperature (`_sent` until the target), speed (closes on reply);
- Terminal (`ConsoleNotifier.send`) writes the error itself when Klipper does not echo it.

## Decisions (grill 2026-11-29)
- Q1 A: after v2/32.
- Q2 A: the module confirms by the printer's state: the caller gives the script + "confirmed when …" over the live
  snapshot / activity (phase left Imprimindo, fan at 50 %, target at 210 ℃); the result is confirmed / failed (with
  the cause, e.g. Klipper's "Must home axis first" or no connection) / expired. Screens only show it.
- Q3 A: one cap of 90 s. After 90 s without reply nor confirmation → expired, shown as "Sem resposta; a impressora
  pode ainda estar executando". A dropped connection fails at once (not after 90 s).

## Scope
- New module (e.g. `lib/printers/command_runner.dart`): runs a script through the session and returns the outcome;
  the "confirmed when" predicate is checked against the snapshot stream it subscribes to itself for the whole wait
  (CODING_STANDARDS 3/4: own subscription and timer, closed on every outcome). Without a predicate, confirmed =
  Klipper's reply (speed preset, jog, home, extrude).
- A reply from Klipper before the predicate holds keeps waiting for the state (until the 90 s cap); a predicate that
  holds before the reply confirms at once.
- One widget-side helper shows failed / expired (snackbar text in pt-BR), replacing `gcodeSender`; the sheets stop
  importing `control_page.dart`.
- Callers move to it: Controle tab (LED excluded: :9999), XYZ (jog, home), extrude sheet, fans, speed, temperature,
  Impressão pause/resume/cancel (the 90 s timer and the state clearing in `build` go). Terminal uses the same run
  without a predicate for the cap and the error cause, keeping its echo merge (`ConsoleMerge.echoed`) and its
  confirmation while active.
- Commands still only from a user action (CODING_STANDARDS 2); nothing sent in tests against the real printer.
- Docs: ARCHITECTURE "Control" row (runner + test); printer-facts: `printer.gcode.script` answers when the script
  ends (why there is a cap and not a short timeout).

## Out of scope
- New confirmations before sending (only the Terminal's, as today).
- :9999 commands (LED, print start: ADR 0005, candidate 5), candidates 5 and 6.
- New command texts or buttons.

## Testing
- Unit, with a fake session (gcode future + snapshot stream) and fake time: reply without predicate → confirmed;
  predicate true after reply → confirmed when the state arrives; predicate true before reply → confirmed;
  `JRpcError` → failed with Klipper's message; socket error → failed at once; no reply and no state for 90 s →
  expired; subscription and timer closed in every case.
- Existing `printer_commands_test`, `speed_preset_test`, `temp_input_test`, `console_test` unchanged or moved to
  the new interface.
- On the S24: fan, temperature, speed and pause/resume during a real print only with the user's go-ahead.

## Comments

### 2026-11-30 — implementation (agent)
- `lib/printers/command_runner.dart`: `CommandRunner.run` (own subscription + 90 s timer, closed on every outcome),
  `PrinterNow` (snapshot + :9999 status, `activity`), `ConfirmWhen` (fanAt, heaterTarget, leftPhase: the screens'
  predicates, unit-tested on the K1C fixture), `CommandOutcome` (confirmed / failed with Klipper's cause or no
  connection / expired, with the pt-BR text). `runPrinterCommand` (printer_providers) holds the session and the
  :9999 channel through the ProviderContainer for the wait; `ui/printer_command.dart` (`sendPrinterCommand`) shows the
  snackbar and replaces `gcodeSender`; the sheets no longer import `control_page.dart`.
- Callers moved: Controle (extrude), XYZ (jog, home, quick moves), fans (until the reported %), temperature (until the
  reported target), speed (closes on Klipper's reply), Impressão (until the phase changes; its 90 s timer and the
  clearing in `build` are gone), Terminal (no predicate: cap + cause; echo merge unchanged; expired writes
  `!! Sem resposta; …`).
- Found while reviewing: moonraker_core does not fail a pending request when the socket drops, and the websocket sink
  buffers what is sent while connecting. So the runner sends only once the first state shows a reachable link; a tap
  while connecting fails at once ("Sem conexão com a impressora") and sends nothing (test). Recorded in printer-facts.
- Review fixes: predicates moved from the screens into `ConfirmWhen` (rule 6); a send replaced by a later one (fan
  slider moved again, another temperature) shows no snackbar 90 s later.
- Review items left as they are: pt-BR texts in `CommandOutcome` (same as `PrintPhase` labels); the :9999 channel is
  held during every wait (the screens that send already watch it through `printerActivityProvider`); tests use an
  80 ms cap instead of fake time (fake_async is not a direct dependency; asking before adding packages).
- Behaviour change to check: the temperature "Sim" button stays busy until the printer reports the new target (a
  status update, < 1 s), not only until Klipper's reply.
- `flutter analyze` clean, 328 tests pass. APK: `../builds/k1c-lite-v2-33-execucao-de-comandos-arm64.apk`.
- To validate on the S24 (sends commands: only with your go-ahead): fan switch/slider, temperature, speed, jog/home
  with an axis not homed (snackbar "Comando falhou: Must home axis first…"), Terminal with a wrong command, and
  pause/resume during a real print.

### 2026-11-30 — validated
- User: "validado" on the S24.
