# 05 — Impressão tab
Status: done
Blocked by: 04

## Scope
Reference: `device_detail_printing_widget`. Thumbnail, file, progress, layer (current/total), elapsed/remaining, pause/resume (`PAUSE`/`RESUME`), cancel (`CANCEL_PRINT`, with confirmation).

## Acceptance
Matches a real print on the K1C; pause/resume/cancel work.

## Comments
- 2026-11-11 implemented (APK builds/k1c-lite-05-impressao-arm64.apk). Verified read-only against a live print
  (Flexi-Rex): layer 8/65, 12%, remaining 1925 s — identical to Creality's own :9999 values.
- nexusp facts: print_stats.info layers are always null; virtual_sdcard.layer (nexusp extension, now in the DTO) and
  :9999 `layer` jump with Z-hops / drift (Body2: 461 > 388) → layers derived from gcode Z + slicer layer heights,
  total = (object_height − first_layer_height)/layer_height + 1 (metadata layer_count can be wrong: Body2 388 vs 250).
  Z-hops filtered by LayerZFilter (jumps > 1.5 layers accepted only after 5 s).
  Remaining = slicer estimate − print_duration (Creality's printLeftTime); elapsed = print_duration (printJobTime).
  Phase "Preparando" = state printing && print_duration == 0 (heating/leveling).
  PAUSE / RESUME / CANCEL_PRINT macros exist (gcode.commands); not sent by the agent — user validates.
- Code: lib/print/print_job.dart (PrintPhase, PrintJob.of, LayerZFilter; test/print_job_test.dart),
  PrinterSession attaches server.files.metadata as Printer.currentFile (30 s retry backoff), printJobProvider,
  lib/ui/print/print_page.dart (camera, thumbnail, %, layer, elapsed/remaining/ETA, temps+speed → Controle,
  Pausar/Retomar + Cancelar with confirmation, spinner until phase changes). Bancada status → PrintPage and shows
  thumbnail/phase/layer/remaining; starting a print from Arquivos opens PrintPage.
- 2026-11-12: validated by the user on the S24 ("Validado"), incl. pause/resume/cancel.
