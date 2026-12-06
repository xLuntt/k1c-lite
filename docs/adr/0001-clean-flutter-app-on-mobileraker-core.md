# 0001 — Clean Flutter app on a pruned Mobileraker core

Status: accepted (2026-11-10)

## Context
The reference app (Creality Cloud Lite) is a thin native shell around a Flutter AOT snapshot; all printer UI and networking live in `libapp.so`, so patching the APK (smali / DEX injection) cannot reach it. Binary-patching the snapshot or hooking with Frida was judged impractical. The earlier fork `k1c-raker` (restyled Mobileraker) carried a lot of Mobileraker UI that is out of scope.

## Decision
- New, clean Flutter project, Android arm64 only, app id `com.xlunt.k1clite`, signed with `~/dev/keys/k1craker.jks`.
- Reuse from **upstream Mobileraker 2.9.14** (fork commit `6ad0c63`) only the `common` package's Moonraker core: JSON-RPC client, DTOs/models, Moonraker services. Firebase, ads, purchases, notifications, Obico/OctoEverywhere and Mobileraker UI are pruned. `mobileraker_pro` is not used.
- From the fork, only the camera code is reused (see ADR 0003).
- Scope: only the reference app's printer screens; cloud-only features removed; Mobileraker extras deferred until requested.
- Delivered in stages, each validated on the user's S24 Ultra before the next.

## Consequences
The fork stays frozen as plan B. Pruning `common` is part of stage 1.
