# 22 — Imagens próprias dos ventiladores e do modelo K1C
Status: done

## Request (2026-11-22)
Replace the Creality-made pictures with the user's own versions (in `../Design`), to clear the Creality licence
issue (ADR 0004, ADR 0009):
- `Fan cabeça impressão.jpg` → fan reference photo for `model_fan` ("Ventilador de extrusão").
- `Fan aux.jpg` → `side_fan` ("Ventilador auxiliar").
- `Fan câmara.jpg` → `chassis_fan` ("Ventilador da câmara").
- `K1C MODELO sem fundo.png` → printer picture on Dispositivos and Informações do dispositivo.

## Decisions
- Same asset paths, so the code does not change; the fan photos become real WebP (the old ones were PNG data with a
  `.webp` name). Sizes fit the S24 screen: fans 1080 px wide, model 560 px wide (alpha kept).
- Out of scope: the rest of `assets/creality/`, colours and strings (still Creality's, separate work).

## Comments
- 2026-11-22 assets replaced (fans 1080×806 WebP ~30 KB each, model 560×696 PNG); analyze clean, 213 tests pass.
  Release APK blocked: `~/dev/keys/k1craker.jks` is gone (only the encrypted `k1c-chave-assinatura.7z` is there);
  the user has to extract it before building.
- 2026-11-22 keystore restored by the user; APK builds/k1c-lite-v2-22-imagens-proprias-arm64.apk. Not installed: the
  phone did not answer on adb (Wireless debugging off). Check: Controle → Ventiladores → each fan's photo; Dispositivos
  and Informações do dispositivo → printer picture.
- 2026-11-22: validated by the user on the S24.
