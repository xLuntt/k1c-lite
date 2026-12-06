# K1C Lite

Android Flutter app for a Creality K1C on the local network, looking like Creality Cloud Lite, built on a pruned
Mobileraker core (`packages/moonraker_core`) and a patched `packages/flutter_webrtc`. Personal use; the user validates
every build on a Samsung S24 Ultra.

## Working a ticket

1. Tickets live in `.scratch/<feature>/issues/NN-*.md` (`Status:` line; see `docs/agents/`). New requests: the user
   describes them, a short grill settles decisions, then a ticket. One ticket at a time, in the user's order.
2. Test first for logic changes (pure Dart + `test/`). Live read-only tests run with `K1C_HOST=<printer ip>`.
3. Done when `flutter analyze lib test` is clean, `flutter test` passes, `/mattpocock-skills:code-review` (since the
   ticket's base commit, spec = the ticket) has its findings fixed, and the pre-commit hook accepts the commit.
4. APK: `source ~/dev/env.sh && nice flutter build apk --release --split-per-abi --target-platform android-arm64`,
   copied to `../builds/k1c-lite-v2-NN-<slug>-arm64.apk` (install with adb, see `tools/README.md`).
5. Append findings to the ticket's `## Comments`; set `Status: ready-for-human`; commit. It becomes `done` when the
   user says "validado": then set `Status: done`, commit and `git push` (standing approval; private remote
   `origin` = github.com/xLuntt/k1c-lite, `gh` in `~/.local/bin`).

## Rules from the user

- The printer may be printing: only read from it. Commands (print, LED, temperatures, moves) need the user's go-ahead.
- Nothing per model: every value comes from what each printer reports.
- Ask before installing tools or packages.
- Talk to the user in Portuguese (pt-BR).

## Where things are

- Printer, camera and Android behaviour that is in no config: `docs/printer-facts.md` — read before touching printer
  communication, the camera, notifications or the print start.
- What the app does and where (feature → files → tests): `docs/ARCHITECTURE.md`.
- Review rules: `CODING_STANDARDS.md`. Decisions: `docs/adr/`, vocabulary: `GLOSSARY.md`.
- Debugging the phone or the printer (adb, logcat, read-only monitors): `tools/README.md`.
- Guardrail: `git config core.hooksPath tools/hooks` once per clone (format, analyze, tests on every commit).
- Design inputs (outside git): `../Design`, `../rolo`. Builds: `../builds`.

## Agent skills

### Issue tracker

Issues live as local markdown files under `.scratch/<feature>/`, committed to this repo's git (private GitHub remote, no GitHub Issues). See `docs/agents/issue-tracker.md`.

### Triage labels

The five default roles (`needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`), recorded as a `Status:` line in each issue file. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: one `GLOSSARY.md` + `docs/adr/` at the repo root. See `docs/agents/domain.md`.
