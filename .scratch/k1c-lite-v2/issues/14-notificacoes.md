# 14 — Notificações de impressão
Status: done
Blocked by: 13

## Decisions (grill 2026-11-15)
- Background (A): a foreground service runs while any printer is printing: ongoing notification per printer
  "Imprimindo 45% · restam 32 min" with a progress bar; gone when the print ends. LAN only, no push.
- Packages approved: flutter_local_notifications, flutter_foreground_task.
- Events: Concluída and Erro only (not paused/cancelled; cancelled/standby just ends the ongoing one silently).
- Completion notification: "Impressão concluída", printer + file name, print time, filament used (g), model thumbnail;
  tap opens the print screen. Error: "Erro na impressão" + printer message.
- Start (A): when the app sees a print (started from the app, or app opened while one runs); no service otherwise.
- All printers that are printing are monitored (one ongoing notification each).
- No action buttons on the ongoing notification; tap opens the print screen.
- Configurações: "Notificações" switch, on by default; phone's default sound; Android permission asked the first time.

## Comments
- 2026-11-15 implemented (APK builds/k1c-lite-v2-14-notificacoes-arm64.apk), awaiting validation on the S24.
- Packages: flutter_foreground_task 11.0.3, flutter_local_notifications pinned ^22 (23 needs compileSdk 37: AGP looks
  for platform "android-37" but the SDK installs it as "android-37.0"). Desugaring enabled (desugar_jdk_libs 2.1.4).
- Service type connectedDevice (+ CHANGE_NETWORK_STATE), not dataSync (Android 15: 6 h/day limit).
- lib/notify/print_watch.dart (pure: WatchSample, PrintWatch → Ongoing/Completed/Failed/End; test/print_watch_test.dart).
- lib/notify/print_monitor_service.dart: TaskHandler in its own isolate, polls /printer/objects/query every 5 s per printer,
  metadata once per file, remaining from :9999 printLeftTime (CrealityChannel) else estimateRemainingSeconds (exported from
  print_job.dart). First printing printer reuses the service notification id (adds the progress bar); others get own ids.
  Alerts on channel print_done with the slicer thumbnail. Stops itself when no printer is active.
- lib/notify/print_notifications.dart: setting (SharedPreferences notifications_enabled, default on), PrintNotificationsBridge
  (starts the service when a printer becomes active; asks POST_NOTIFICATIONS once), tap → PrintPage via rootNavigatorKey.
- 2026-11-19 user: NOT validated — ongoing notification worked but vanished at the end with no "finished" alert; wants
  "Impressão finalizada" (a new notification is fine) and the status-bar icon as the app icon in green (was the Flutter logo).
  Fix: when a watched print stops being active, the service reads the latest Moonraker history job
  (completed → finalizada, error/klippy_* → erro, cancelled → silent; in_progress → wait for the next poll), so a "complete"
  missed between polls no longer ends silently. Title "Impressão finalizada"; drawable/ic_stat_k1c.xml (app icon shape,
  green) on all notifications + service icon via meta-data; alert retried without thumbnail if the picture fails.
  APK rebuilt (same name). Read-only logger watching the next print end on the K1C to confirm the real transition.
- 2026-11-19 logger confirmed the cause: at the end of temperature_tower the K1C never reports "complete": Moonraker answers
  503 for ~2 s (Klipper restarting) and then print_stats is "standby" with an empty filename. History has the job as
  "completed" (print_duration 3466 s, filament 3032 mm). The history-based end handles exactly this (503 = unreachable,
  keeps the state; then standby + completed → "Impressão finalizada").
- 2026-11-19: validated by the user on the S24 (APK builds/k1c-lite-v2-16-icone-arm64.apk).
