# 12 — Preço do filamento
Status: done
Blocked by: 06

## Decisions (grill 2026-11-13)
- Q2: add/edit spool gets a price field with a "Preço do kg | Preço do carretel" selector; live "= R$ x/kg" below.
  Stored as price per kg; per spool → per kg = price ÷ capacity × 1000 (1350 g at R$ 69 → R$ 51,11/kg). Edit opens in "Preço do kg".
- Q3: optional; spools without a price show no money values; price can be added later in edit.
- Q1 A: "Gasto" = (capacity − remaining) × price/kg (everything out of the spool, incl. before the app).
- Q4: Filamento page: every spool (incl. "Em uso") shows "Gasto: R$ …" and "R$ …/kg". Bancada card unchanged.
- Q5: money values in a fixed monetary green (#22C55E), independent of the accent theme.
- Q6: Detalhes do arquivo: "Custo estimado ≈ R$ …" = slicer filament_weight_total × price/kg of the spool in use;
  no spool in use / no price → "—" with hint "defina o preço do carretel em uso"; no weight estimate → row hidden.
- Q7: pt-BR format "R$ 1.234,56", BRL fixed.
- Q8: out of scope: cost on the live print screen, total across spools.

## Comments
- 2026-11-13 implemented (APK builds/k1c-lite-v2-12-preco-filamento-arm64.apk), awaiting validation on the S24.
- lib/filament/money.dart (Money.format/parse/field, pt-BR), PriceMode + Spool.pricePerKg/spentValue/costOf in
  lib/filament/filament.dart (JSON key "pricePerKg", optional, old spools load fine); test/filament_price_test.dart.
- UI: SpoolEditPage "Valor (opcional)" chips + R$ field + live "= R$ x/kg"; FilamentPage Preço/Gasto rows and list subtitle;
  FileDetailPage "Custo estimado" row (+ hint when no price). K1cColors.money = #22C55E.
- 2026-11-13 user: price field like bank apps (starts R$ 0,00, digits enter from the right: 0,05 → 0,53 → 5,31 → 53,12).
  CentsInputFormatter in lib/filament/money.dart (cursor-independent, backspace drops the last digit); 0,00 = no price.
  test/cents_input_test.dart. APK rebuilt (same name).
- 2026-11-13: validated by the user on the S24.
