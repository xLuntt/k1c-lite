# 09 — Tempo restante não reflete a realidade
Status: done

## Report (user, 2026-11-12)
Bancada and Impressão: remaining time seems to be the slicer estimate counting down. When the print runs slower
(speed lowered, or anything that makes it take longer) the time reaches zero and disappears, leaving only % and layer.
Must show the same value the printer reports.

## Cause (known)
v1 ticket 05 chose remaining = slicer estimated_time − print_duration (matched Creality's :9999 printLeftTime at the time),
fallback file-position extrapolation; PrintJob hides it when ≤ 0. Any slowdown makes it hit 0.

## To do
- Klipper itself has no "remaining" field: it reports print_duration, total_duration, virtual_sdcard progress / file_position.
  Candidates: (a) :9999 printLeftTime (what the printer's own screen/app shows) — verify read-only during a print with
  a speed change whether it adapts or also runs out; (b) file-position extrapolation print_duration/progress − print_duration
  (adapts to speed); (c) blend slicer→file as progress grows.
- Never drop to 0/hidden while printing; ETA follows.
- Tests in test/print_job_test.dart for slowed-down prints.

## Decision (user, 2026-11-12)
- Source: MIXED — early in the print lean on the slicer estimate, shift to the real pace (file-position extrapolation:
  print_duration / progress − print_duration) as progress grows; adapts to speed changes and never runs out at 0.
- Queue: after 08.

## Implementation plan (written 2026-11-12 to resume cheaply — no exploration needed)
- Code: `lib/print/print_job.dart` → `PrintJob.of` "remaining" block (today: `printer.remainingTimeBySlicer ?? printer.remainingTimeByFile`,
  hidden when ≤ 0). Core getters in `packages/moonraker_core/lib/data/dto/machine/printer.dart` (remainingTimeBySlicer/ByFile,
  printProgress uses currentFile gcode_start/end bytes). Consumers: lib/ui/print/print_page.dart (_JobCard: Restante, Término),
  lib/ui/bancada_page.dart (_StatusSection "Restam …"), both via printJobProvider.
- Blend on TOTAL time, weight = progress p (0..1): slicerTotal = estimated_time; fileTotal = print_duration / p (only when p > ~0.02);
  total = (1 − p)·slicerTotal + p·fileTotal; remaining = max(total − print_duration, 60 s while printing).
  Without metadata → file only; without progress yet → slicer. Never hidden while printing/paused; ETA = now + remaining.
- TDD in test/print_job_test.dart (fixture Body2: estimated 3331 s, print_duration 1983.88, progress ≈ 0.608):
  slowed print (print_duration > estimated) still shows > 0; early print ≈ slicer; late print ≈ file pace.

## Comments
- 2026-11-13 implemented (APK builds/k1c-lite-v2-09-tempo-restante-arm64.apk).
- Plan formula corrected by TDD: blending TOTALS by p gives total − printed = slicer·(1 − p), i.e. the pace never matters.
  Now: estTotal = (1 − p)·slicer + p·(print_duration / p) [pace only once p ≥ 2 %]; remaining = max(estTotal·(1 − p), 60 s).
  Slower print → more time left; no metadata → pace only; nothing → null. Code: _remainingSeconds in lib/print/print_job.dart.
- Live (read-only, printer printing temperature_tower_PETG_57m21s): 10.9 %, 5:52 printed → 48:01 left (pace only: that file
  has no estimated_time / layer metadata, so the layer counter shows --/--; could fall back to :9999 layer/TotalLayer if wanted).
- 2026-11-13 user feedback: after 100 → 50 % the printer screen went 47 min → 1:41 h at once; the app stayed ≈ 47 and
  crawled to 51 min (cumulative pace reacts slowly). :9999 printLeftTime (read-only, 50 %: 6262 s ≈ 1:44 at 25.4 %) follows
  the speed immediately → now PREFERRED when > 0 and :9999 printFileName == Klipper filename; the blend stays as fallback
  (no :9999 / value 0). CrealityStatus.printLeftTime/printFileName; printJobProvider passes it. Live test confirms match.
  APK rebuilt (same name).
- 2026-11-13: validated by the user on the S24.
