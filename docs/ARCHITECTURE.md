# Architecture — what the app does and where

Flutter app (Riverpod 3, no codegen in `lib/`), on a pruned Mobileraker core (`packages/moonraker_core`: Moonraker
JSON-RPC client + freezed DTOs) and a patched `packages/flutter_webrtc` (software H.264 only, track registration).
Vocabulary: `GLOSSARY.md`. Decisions: `docs/adr/`. Printer behaviour behind the code: `docs/printer-facts.md`.

## Layers

| Layer | Folder | Rule |
|---|---|---|
| Pure logic | `lib/print`, `lib/printers` (parsers, commands), `lib/files`, `lib/filament`, `lib/notify/print_watch.dart`, `lib/camera/camera_hub.dart`, `lib/util` | Plain Dart, unit-tested; decides what things mean. |
| Connections | `lib/printers/printer_session.dart` (Moonraker), `lib/printers/creality_channel.dart` (:9999), `lib/camera/creality_webrtc_view.dart` (WebRTC), `lib/notify/print_monitor_service.dart` (background isolate), `lib/notify/print_poller.dart` (its HTTP poll, client injected for tests) | Own sockets/timers; survive freeze and restart. |
| State | `lib/printers/printer_providers.dart` (`printerActivityProvider`: snapshot + :9999 → `PrinterActivity`), `lib/printers/console_store.dart`, `lib/filament/filament_store.dart`, `lib/camera/active_stream.dart`, `lib/app/accent_store.dart` | Riverpod providers wiring connections to screens. |
| Screens | `lib/ui/**` | Widgets only; call pure logic, never decide. |

## Features → files

| Feature (ticket) | Logic | Screens / wiring | Tests |
|---|---|---|---|
| Printers: add, edit, remove, switch (v1, v2/02) | `printers/printer_config.dart` | `ui/devices_page.dart`, `ui/add_printer_page.dart`, `ui/printer_list_sheet.dart`, `ui/settings_page.dart` | `device_info_test` (config + Z override) |
| Printer activity: link, print phase, busy (Homing, Calibrando, Ocupada), what is allowed; status chip and titles (v2/02, v2/25, v2/30) | `print/printer_activity.dart` (`PrinterActivity`, `PrintPhase`, `PrinterBusy`; `fromValues` for the background isolate) | `printerActivityProvider`, `ui/activity_colors.dart`; asked by Dispositivos, Bancada, Controle, Terminal, Arquivos, Impressão, notifications | `printer_activity_test` |
| Device information (v2/03, v2/07 Z height) | `printers/device_info.dart`, `printers/printer_commands.dart` (`AxisLimits`) | `ui/device_info_page.dart` | `device_info_test` |
| Live session, reconnect on resume, wait until reachable (v2/32) | `printers/printer_snapshot.dart` (`PrinterLink`, `PrinterSnapshot`, `untilReachable`), `printers/snapshot_assembler.dart` (`SnapshotAssembler`: link + Klipper status + `idle_timeout` + printing file metadata → `PrinterSnapshot`), `printers/printer_status_parser.dart` | `printers/printer_session.dart` (socket, reconnect, RPC, `untilReachable`), `main.dart` (`_ReconnectOnResume`) | `snapshot_assembler_test`, `printer_status_parser_test`, `live_session_test` (K1C_HOST) |
| Bancada: parameters, LED | `printers/creality_channel.dart` (`CrealityStatus`, `CrealityCommands.light`) | `ui/bancada_page.dart` | `creality_channel_test` |
| Control: jog, home, temperatures, fans, speed (v1, v2/01, v2/04, v2/05) | `printers/printer_commands.dart` (`SpeedPreset`, `TempInput`, `Heater`, fans) | `ui/control/*` | `printer_commands_test`, `speed_preset_test`, `temp_input_test` |
| Running a command with an outcome: confirmed by the printer's state, failed (Klipper's cause, no connection) or expired after 90 s; used by Controle, XYZ, sheets, Impressão, Terminal (v2/33) | `printers/command_runner.dart` (`CommandRunner`, `PrinterNow`, `ConfirmWhen`, `CommandOutcome`) | `runPrinterCommand` in `printers/printer_providers.dart`, `ui/printer_command.dart` (`sendPrinterCommand`: snackbar) | `command_runner_test` |
| Terminal: console log, G-code commands with suggestions, Comandos tab with favourites (v2/27, v2/28, v2/29) | `printers/console.dart` (`ConsoleFilter`, `ConsoleLog` with separate caps, `ConsoleMerge` store/live line-up, `ConsoleRules`, `CommandKey`, `CommandSuggestions`, `CommandHistory`, `CommandCatalog`) | `printers/console_store.dart` (`consoleProvider`), `PrinterSession.gcodeStore/gcodeHelp/gcodeResponses`, `ui/control/terminal_page.dart` | `console_test`, `command_catalog_test`, `live_session_test` (K1C_HOST) |
| Files: list, sort, rename, delete, detail, thumbnail (v1) | `files/gcode_files.dart` | `ui/files/*` | `gcode_files_test` |
| Print start with Calibragem (v2/20, ADR 0005) | `print/print_start.dart` (`PrintStart`), `CrealityCommands.print` | `ui/files/file_actions.dart` (`_startViaCreality`) | `print_start_test`, `print_start_wait_test`, `creality_channel_leak_test` |
| Print screen: progress, layer, remaining time, pause/resume/cancel (v1, v2/09, v2/15, v2/31) | `print/print_job.dart` (`PrintJob.of`: one derivation for both transports; the printer's own remaining time via `CrealityStatus.isAbout`), `print/layer_table.dart` | `ui/print/print_page.dart`, `printJobProvider`, `layerTableProvider` | `print_job_test`, `layer_table_test` |
| Camera (v1, v2/10, v2/13, v2/18, v2/19, ADR 0003, 0008) | `camera/camera_hub.dart` (`CameraHub`, `CameraIcePlan`, `FrameWatch`, `RenderCheck`), `camera/creality_signalling.dart` | `camera/creality_webrtc_view.dart` (`CameraConnection`), `ui/camera/camera_tile.dart` | `camera_test`, `camera_hub_test`, `frame_watch_test` |
| Filament: spools, consumption, price, named "Outro" (v2/06, v2/12, v2/17, v2/21, ADR 0007) | `filament/filament.dart` (`Spool`, `FilamentLedger`, `FilamentMarker`, `JobOffset`, `PriceMode`), `filament/money.dart` | `filament/filament_store.dart`, `ui/filament/*`, cost row in `ui/files/file_detail_page.dart` | `filament_test`, `filament_price_test`, `filament_marker_test`, `filament_custom_name_test`, `cents_input_test` |
| Print notifications (v2/14, v2/31, ADR 0006) | `notify/print_watch.dart` (`PrintWatch`, `WatchSample.of(PrintJob)`, `WatchSample.ended`) | `notify/print_poller.dart` (`PrintPoller`: HTTP poll → `PrintJob.of`, metadata cache, history's last job, thumbnail), `notify/print_monitor_service.dart` (foreground service), `notify/print_notifications.dart` (bridge, setting, tap) | `print_watch_test`, `print_poller_test` |
| Themes (v2/08) | `app/theme.dart` (`AccentTheme`) | `app/accent_store.dart`, `ui/settings_page.dart` | `accent_theme_test` |
| App icon, notification icon (v2/16) | — | `android/app/src/main/res` (adaptive icon, `drawable-*dpi/ic_stat_k1c.png`) | `guards_test` |
| In-app icons, temperature wheel (v2/23) | — | `ui/k1c_icons.dart` (`K1cIcons`, MDI font in `assets/fonts/`), `ui/control/temperature_sheet.dart` (`_WheelPainter`) | `k1c_icons_test` |

## Data flow

- **Moonraker** (`PrinterSession`): one websocket per printer → `printerSnapshotProvider` (status), plus one-shot
  calls (files, history, metadata, roots). Commands only from user actions, through `CommandRunner`.
- **"Is it printing / busy / online?"**: only `PrinterActivity` (via `printerActivityProvider`, or
  `PrinterActivity.fromValues` in the background isolate) decides; screens never read Klipper or :9999 states for it.
- **:9999** (`CrealityChannel`): one websocket per printer → `crealityStatusProvider`; LED and print start.
- **Camera** (`CameraHubNotifier` → `CameraConnection`): one connection app-wide, held by the visible tile or
  fullscreen.
- **Background** (`PrintMonitorHandler`): its own isolate, its own HTTP polling (`PrintPoller`) and :9999 channel;
  talks to the UI only through notifications (tap opens the print screen).
- **Progress / remaining time**: only `PrintJob.of` derives them, from the websocket `Printer` (Impressão) or the
  poller's `Printer` (`PrinterStatusParser.fromPartialQuery`, notifications); both show the same numbers.
- **Phone storage** (SharedPreferences): printers, spools, spool in use, filament markers/offsets, accent, settings,
  Terminal command history and favourites per printer.

## Riverpod notes

Screens covered by another page have their subscriptions paused (Riverpod 3, TickerMode). Code that waits for a
provider during an action subscribes through the `ProviderContainer` for the whole wait (see `_startViaCreality`).
