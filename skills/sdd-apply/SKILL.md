---
name: sdd-apply
description: >-
  Implement tasks from the active openspec change tasks.md in order. Enforces
  DB write gate before migrations or destructive SQL. Use when applying a
  change, implementing tasks, or coding from the SDD plan.
---

# sdd-apply

Read `../_shared/hooks.md`, `../_shared/engineering.md`, and `../_shared/architecture-profiles.md` — especially **DB gate**, **security**, **architecture.md**, **repo style**, pnpm, RTK, **graphify**, DoD.

## Steps

1. Identify active change: `openspec/changes/<id>/` (not under `archive/`). Prefer user-named id; else newest non-archived with open tasks.
2. Read `tasks.md`, `proposal.md`, specs (and design if present). Query graphify if `graphify-out/` exists.
3. **DB gate** — before any `#db` task or migration-like command, if not answered this session, ask:

   Ask in the user's language (see hooks § Language). English meaning:  
   > Allow direct DB writes this session (migrations / updates / deletes)?  
   > (1) No — generate files/SQL only  
   > (2) Yes, local / docker only  
   > (3) Yes, including remote/server (dangerous)

   - Default unanswered → **(1) No** (generate only).
4. **Context7 first** for any task that touches framework/library APIs — follow `../_shared/hooks.md` § Context7 (resolve → query-docs → then code). Match versions from the project lockfile/manifest when possible.
5. **Architecture** — if `openspec/architecture.md` exists, place new code in declared module/feature paths and profile layers (thin controllers; business rules in services; repos for persistence; compose components/modules — no copy-paste). Do not invent a new layering style mid-change without user OK. If architecture.md is missing on greenfield, stop and run new-project/onboard architecture step first.
6. Implement unchecked tasks in order. Match **repo style** (`engineering.md`) and architecture.md. Prefer `rtk` for noisy commands. Use pnpm when the project is pnpm-based. Honor `#security` / `#test` tasks. Keep Layer A security rules in mind while coding (secrets, AuthZ, validation, logs).
7. **Tests:** implement `#test` tasks; run the project test command before claiming apply done (or note no harness / user waive).
8. Check off completed tasks in `tasks.md`.
9. **P0 apply (mini)** — if `critical: true`, any `#security` task, or touched critical surfaces: run **P0-A01…P0-A05** from `engineering.md` on the **touched** diff. Fix `NOT MET` (or explicit waiver) before calling apply done. Print a short 5-row table. Still require full **`sdd-secure-review`** later at review when critical.
10. **When all tasks are done** (or user ends the slice as “change completado”): lint/typecheck if present; **graphify update .** (hooks). Do **not** commit/push/PR here — that is **Git gate** in `/sdd-review`.
11. Next: `/sdd-verify` → `/sdd-review` (or `/sdd-guide`).

## Rules

- Never invent current framework APIs from memory when Context7 (or official-docs fallback) can be used.
- Never assume DB host is local.
- Under (1): write migration files / SQL only; do not execute against a live DB.
- Under (2): local/docker only; refuse remote URLs.
- Under (3): proceed with caution; confirm irreversible ops.
- Follow `engineering.md` security + **P0-A** when triggered + DoD; no drive-by refactors.
- If user is lost on slash order, prefer continuing via `/sdd-guide`.
