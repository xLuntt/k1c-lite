# 06 — Filamento
Status: done
Blocked by: 05

## Decisions
- Bancada gets a "Filamento" card (G15 A) → spool page in the file-detail style: spool image on top, info below.
- Spools stored on the phone only (G11 B), several spools, one "em uso" receives deductions (G12 A).
- Add/edit spool: type (PLA, PLA+, Hyper PLA, PETG, ABS, ASA, TPU, PA, PC, Outro), colour, CAPACITY (net filament of a full
  spool: 1000 / 1350 g presets + custom) and REMAINING grams (e.g. 700) (G13′, 2026-11-12).
- Image n1..n8 by remaining ÷ capacity, fio layer tinted with the spool colour, n8 = empty.
- Consumption (G10): Moonraker history (`server.history.list`) `filament_used` mm per job incl. cancelled; grams = mm × π(1.75/2)² × density(type).
  On app open, deduct every job finished since the last processed job (works even if the app was closed). Live print shows projected remaining.
- Before printing (G14): if file filament_weight_total > remaining → popup "filamento insuficiente", confirm to print anyway.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-06-filamento-arm64.apk).
- History (read-only probe, fixture test/fixtures/k1c_history_list.json): each job has filament_used in mm incl. purge
  (pickup truck 808 mm vs slicer 766 mm), cancelled/error jobs too; `since` + `order: asc` work on nexusp.
  Grams = mm × π(0.875²)/1000 × density; matches slicer (Benchy 3670.81 mm PLA → 10.95 g).
- lib/filament/filament.dart (FilamentType densities, Spool level n1..n8, FilamentLedger; test/filament_test.dart),
  lib/filament/filament_store.dart (SharedPreferences: spools, spool in use per printer, marker = last processed end_time per
  printer; syncFilament on printer ready + print end, watched from Dispositivos cards, Bancada and FilamentPage; first run and
  spool switch start counting from the latest finished job — no retroactive deduction).
- UI: Bancada "Filamento" card → FilamentPage (spool image, data, live "Nesta impressão"/"Restante previsto", Meus rolos with
  Usar/Em uso, Adicionar filamento FAB) → SpoolEditPage (type chips, 13 colour presets + hex, capacity 1000/1350/other,
  remaining, "Usar este rolo agora"; editing the spool in use settles older jobs first). Print start warns when
  filament_weight_total > remaining ("Filamento insuficiente" → "Imprimir assim mesmo").
- Spool image = corpo + fio tinted with BlendMode.modulate (checked with an ffmpeg multiply composite).
- Known edge: registering a spool in the middle of a print deducts that whole job when it ends.
- 2026-11-12 user: spool drawing missing → assets/rolo/ was not declared in pubspec.yaml. Fixed; test/assets_declared_test.dart guards asset folders. APK rebuilt (same name), 15 rolo files verified inside.
- 2026-11-12: validated by the user on the S24.
