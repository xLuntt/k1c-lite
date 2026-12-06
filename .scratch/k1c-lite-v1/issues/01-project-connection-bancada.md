# 01 — Project setup, connection and Bancada
Status: done

## Scope
- `flutter create` (Android only, arm64), app id `com.xlunt.k1clite`, name "K1C Lite", release signing with `~/dev/keys/k1craker.jks`.
- Pruned Mobileraker core from upstream 2.9.14 (`6ad0c63`, `common/`): JSON-RPC client, DTOs/models, Moonraker services. No Firebase/ads/purchases/notifications/Obico/OctoEverywhere.
- Dark theme from reference colours (primary `#46E96E`, background `#0A0B0D`, surface `#1C1E22`, cards `#32353E`, outline `#4A4E58`, secondary text `#999999`, error `#FFB4AB`; radii 8/4/10, sheets 12–16). pt_BR strings.
- "Adicionar impressora" screen: name + IP (port 7125 default). Persisted locally.
- Bancada: list of printers; each card shows name, connection state, print state, nozzle/bed temps (current/target), progress + file name when printing, camera tile placeholder (camera comes in 03).
- No bottom bar; tapping a card opens an empty Printer detail scaffold (tabs Controle / Arquivos / Impressão); gear → settings placeholder.

## Acceptance
- Install on S24, add 192.168.1.50, card shows live temps and state, updates without refresh, survives app restart.
- Wrong IP shows a clear "offline" state, no crash.

## Comments

### 2026-11-10 — progress (paused, WIP commit)
Done:
- `flutter create` (Android), app id `com.xlunt.k1clite`, label "K1C Lite", release signing via `android/key.properties` (gitignored, copied from fork). Gradle jvmargs capped to 3G.
- `packages/moonraker_core`: upstream `common/` @ `6ad0c63`, pruned (no services/firebase/ui/hive/riverpod). Only `json_rpc_client` + DTOs + utils. `dart analyze` = 0 errors. Generated files via `dart run build_runner build` (not committed? they ARE committed — regenerate after editing annotated DTOs).
- `lib/printers/`: `printer_config.dart` (model + SharedPreferences store), `printer_status_parser.dart` (pure; tested), `printer_session.dart` (websocket, reconnect watchdog, server.info → objects.list → subscribe, notify_status_update), `printer_providers.dart` (Riverpod 3, no codegen).
- `lib/app/theme.dart` (dark Creality palette, underlined inputs).
- `assets/creality/` = reference device/empty/logo images, dark variants overriding light.
- `test/printer_status_parser_test.dart` with real K1C fixtures in `test/fixtures/` — 3/3 passing.
- Note: `Toolhead` has no axis_maximum; jog limits come from `printer.configFile.stepperX/Y/Z.positionMax` (X max 229, Y 225, Z 255.5 on this K1C).

Next:
1. `flutter pub get` (rxdart just added), `lib/main.dart`: `setupIsolateLogger()`, `ProviderScope`, `MaterialApp(theme: buildK1cTheme(), locale pt_BR)`.
2. UI per reference screenshot `APP_K1C/Prints/WhatsApp Image 2026-11-09 at 14.00.04.jpeg`: Bancada = selected printer view (header "K1C ▾" + status dot, list icon → printer list, "+" → add), camera tile placeholder (stage 3), status card (state + description, "Arquivos locais"), "Parâmetros de impressão" card (nozzle/bed/chamber `temperature_sensor chassis`). Tap → Printer detail (tabs Controle/Arquivos/Impressão placeholders). Gear → settings placeholder. AddPrinterPage (name, IP, port 7125).
3. `flutter analyze`, `flutter test`, build `flutter build apk --release --split-per-abi --target-platform android-arm64` (nice), copy to `APP_K1C/builds/k1c-lite-01-*.apk`, ask user to validate on S24.

### 2026-11-10 — implemented, awaiting validation on S24
- UI: `lib/main.dart`, `lib/ui/` (bancada_page, printer_list_sheet, add_printer_page, printer_detail_page with placeholder tabs, settings_page, printer_status_text). Bancada follows the reference screenshot (header "K1C ▾" + status dot, list, +, gear; camera placeholder; status + "Arquivos locais"; "Parâmetros de impressão" nozzle/bed/chamber).
- nexusp quirk: `server.connection.identify` requires `url` (added in json_rpc_client).
- `test/live_session_test.dart`: read-only end-to-end check vs real printer (`K1C_HOST=… flutter test test/live_session_test.dart`) — passing.
- APK: `APP_K1C/builds/k1c-lite-01-bancada-arm64.apk` (21.5 MB).
- Waiting: user validation on S24 (acceptance list above). Then stage 02.

### 2026-11-10 — S24 feedback #1
User: Bancada showed "Offline" + "--" temps while the fork app worked. Cause: release manifest lacked INTERNET (Flutter template only adds it to debug/profile) and cleartext. Fixed (commit 4dc330c), verified with aapt2. New APK: `APP_K1C/builds/k1c-lite-01b-internet-arm64.apk`. Awaiting re-validation.

### 2026-11-10 — validated by user on S24 ✅
