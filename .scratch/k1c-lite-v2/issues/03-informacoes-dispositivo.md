# 03 — Informações do dispositivo
Status: done
Blocked by: 02

## Decisions
- Page with `K1C MODELO.png` on top; name, bed dimensions (Klipper stepper limits), firmware, IP, MAC, total print time,
  other relevant facts — only what the printer really reports (G20). Probe read-only at implementation time:
  MAC (machine.system_info / :9999), firmware (printer.info says "?"; :9999 modelVersion only has DWIN V1.0.0.2),
  total time (:9999 totalUsageTime / server.history.totals), filament total (:9999 totalUsageMaterial).
- Absorbs today's PrinterSettingsPage (edit name/IP, remove) (G19); reached from the Dispositivos card gear and from Configurações.

## Comments
- 2026-11-12 implemented (APK builds/k1c-lite-v2-03-informacoes-arm64.apk).
- Sources (read-only, all over the Moonraker websocket; fixtures test/fixtures/k1c_{printer_info,server_info,system_info,history_totals}.json):
  printer.info (hostname; software_version "?" hidden), server.info (nexusp_version, api_version_string),
  machine.system_info (network.wlan0.mac_address, cpu, memory, SD capacity, Buildroot/kernel), server.history.totals
  (jobs, total print time, filament, longest print), :9999 model + modelVersion (DWIN sw ver = screen firmware; printer sw ver empty).
- User rule (2026-11-12): nothing hard-coded per model, values must be dynamic for other printers. Bed area = bed_mesh
  mesh_min + mesh_max (symmetric inset), fallback X/Y position_max; max Z = stepper_z position_max; kinematics from [printer];
  card band text = :9999 model. Known leftover from v1: AxisLimits.zTravelMax = 250 (K1C) for the jog safety zone.
- Code: lib/printers/device_info.dart (pure, test/device_info_test.dart), PrinterSession.info() → DeviceInfoRaw,
  lib/ui/device_info_page.dart (replaces PrinterSettingsPage; edit/remove; long press copies a value).
- 2026-11-12 user: Armazenamento must show used and total → disk_usage of the gcodes root (used/total/free); SD card capacity dropped (3.2 GiB, not the real storage). APK rebuilt (same name).
- 2026-11-12: validated by the user on the S24.
