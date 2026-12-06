# 25 — Revisão dos textos
Status: done

## Request (2026-11-22)
Review the pt-BR strings with the same criterion as v2/24: short labels ("Mesa aquecida", "Temperatura do bocal",
"Nenhum arquivo na impressora") are generic phrases and stay; rewrite only long, characteristic sentences that may
have been copied word for word.

## Decisions
Rewritten (all strings of 28+ characters in `lib/` reviewed; the rest are generic or written for this app):
- Controle, movement warning: "Por favor, observe sua impressora ao ajustar o movimento do eixo evitando que qualquer
  dano irreparável possa ocorrer." → "Fique de olho na impressora enquanto move os eixos, para evitar batidas e danos."
- Filamento sheet: "A temperatura do bico será automaticamente aquecida até o valor escolhido antes de alimentar ou
  retrair o filamento." → "Antes de carregar ou retirar o filamento, o bico é aquecido até a temperatura escolhida."
- Printer status (`printer_status_text.dart`): "Dispositivo ocioso. Pronto para começar uma nova impressão" →
  "Impressora livre, pronta para imprimir"; "Impressão concluída/cancelada. Pronto para uma nova impressão" →
  "Impressão concluída/cancelada, impressora livre".

## Comments
- 2026-11-22 analyze clean, 214 tests pass. APK builds/k1c-lite-v2-25-paleta-textos-arm64.apk (with v2/24), installed on the
  S24. Check: Controle movement warning, Filamento sheet note, Dispositivos/Bancada idle/finished/cancelled status.
- 2026-11-22 v2/24 and v2/25 were done together at the user's request ("implementar os tickets seguintes dessa
  maneira"). Code review: one more formal sentence rewritten, cancel dialog in Impressão: "A impressão atual será
  interrompida e não poderá ser retomada." → "A impressão para de vez; não dá para continuar depois."
- 2026-11-22: validated by the user on the S24.
