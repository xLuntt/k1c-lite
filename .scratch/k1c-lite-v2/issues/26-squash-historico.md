# 26 — Limpar o histórico do git
Status: done
Blocked by: 24, 25 (done)

## Request (2026-11-22)
Old commits still hold the Creality images (`assets/creality/`, the copied design icons and wheel). This is the
part that really matters before publishing.

## Plan
- Backup first: `git bundle create ../builds/k1c-lite-history-before-squash.bundle --all` (outside the repo).
- Replace the history with one root commit holding the current tree (orphan branch → `main`), then delete reflog
  and unreachable objects (`git reflog expire --expire=now --all && git gc --prune=now --aggressive`).
- Force-push `main` to the private `origin` (needs the user's explicit OK: irreversible on GitHub).
- Check: `git log --all -- assets/creality` is empty, `git rev-list --all --objects` has no `assets/creality/`.
- The repo stays private; going public is the user's separate decision.

## Comments
- 2026-11-22 backup bundle made (`builds/k1c-lite-history-before-squash.bundle`, 99 commits, verified); squash
  tried locally and checked (0 Creality files in the new root commit). Force push postponed by the user ("ainda não"):
  local `main` restored from the bundle, squash branch dropped. To resume: redo the Plan from the current `main`.
- 2026-11-22 the user gave the go-ahead ("Siga pro ticket 26"). Bundle refreshed first
  (`builds/k1c-lite-history-before-squash.bundle`, 102 commits up to 3807e11, verified). History replaced by one
  root commit with the identical tree; force-pushed with lease to the private `origin`; local reflog expired and gc'd
  (pack 4.1 → 2.3 MiB). Checks: 1 commit on every ref, 0 reachable `assets/creality/` objects, remote has only `main`,
  no tags, PRs or forks. Commit hashes quoted in older tickets now point into the bundle only.
- Still true on GitHub: an old commit opened by its exact SHA (e.g. 3807e11) is served until GitHub garbage-collects
  unreachable objects; nothing links to them. Before making the repo public, the clean options are deleting and
  recreating the GitHub repo and pushing `main` again, or asking GitHub Support to purge cached views. The user's call.
