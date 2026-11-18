---
name: sdd-review
description: >-
  Review a completed change against specs, security DoD, and tests before sync.
  Offer commit / push / PR only after the change is complete and tested. Use when
  reviewing before merge, after verify, or user says review / PR / commit?
---

# sdd-review

Read `../_shared/hooks.md` (esp. **Git gate**) and `../_shared/engineering.md`.

Runs **after verify**, **before sync** (or right before archive if sync already done).

## Steps

1. Confirm active change id; read proposal, specs, tasks, and the diff (or changed files).
2. Checklist (fail → gaps, do not proceed to “clean”):
   - Specs scenarios covered
   - `#test` / DoD tests passed or explicitly waived by user
   - `#security` / `#db` respected
   - No secrets in diff; style matches neighbors
3. Short verdict: **ready** | **fix first** (list fixes).
4. If **ready** and change is **complete + tested** → **Git gate** (hooks): ask once what to do:
   - (0) Nada — solo seguir SDD  
   - (1) Commit  
   - (2) Commit + push  
   - (3) Commit + push + PR  
   - (4) Solo indicar fixes / no git  
   Never commit/push/PR without this answer. Never `--no-verify` / force-push unless user explicitly asks.
5. Cross-repo: if this was **back** with `#breaking` / API contract, remind: open matching change on **front** (or vice versa).
6. Ship: if deploy/migration to shared env is implied, ask ship checklist (hooks § Ship) — do not deploy silently.
7. Next: `/sdd-sync` → `/sdd-archive` (or `/sdd-guide`).

## Rules

- Does not replace human review on company repos; agent review is a gate, not a rubber stamp.
- Do not sync/archive over failing review unless user forces.
