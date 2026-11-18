---
name: sdd-apply
description: >-
  Implement tasks from the active openspec change tasks.md in order. Enforces
  DB write gate before migrations or destructive SQL. Use when applying a
  change, implementing tasks, or coding from the SDD plan.
---

# sdd-apply

Read `../_shared/hooks.md` and `../_shared/engineering.md` — especially **DB gate**, **security**, **repo style**, pnpm, RTK, **graphify**, DoD.

## Steps

1. Identify active change: `openspec/changes/<id>/` (not under `archive/`). Prefer user-named id; else newest non-archived with open tasks.
2. Read `tasks.md`, `proposal.md`, specs (and design if present). Query graphify if `graphify-out/` exists.
3. **DB gate** — before any `#db` task or migration-like command, if not answered this session, ask:

   > ¿Permites escrituras directas a la DB en esta sesión (migraciones / updates / deletes)?  
   > (1) No — solo generar archivos/SQL, yo aplico a mano  
   > (2) Sí, solo local / docker  
   > (3) Sí, también remoto/servidor (peligroso)

   - Default unanswered → **(1) No** (generate only).
4. **Context7 first** for any task that touches framework/library APIs — follow `../_shared/hooks.md` § Context7 (resolve → query-docs → then code). Match versions from the project lockfile/manifest when possible.
5. Implement unchecked tasks in order. Match **repo style** (`engineering.md`). Prefer `rtk` for noisy commands. Use pnpm when the project is pnpm-based. Honor `#security` / `#test` tasks.
6. **Tests:** implement `#test` tasks; run the project test command before claiming apply done (or note no harness / user waive).
7. Check off completed tasks in `tasks.md`.
8. **When all tasks are done** (or user ends the slice as “change completado”): lint/typecheck if present; **graphify update .** (hooks). Do **not** commit/push/PR here — that is **Git gate** in `/sdd-review`.
9. Next: `/sdd-verify` → `/sdd-review` (or `/sdd-guide`).

## Rules

- Never invent current framework APIs from memory when Context7 (or official-docs fallback) can be used.
- Never assume DB host is local.
- Under (1): write migration files / SQL only; do not execute against a live DB.
- Under (2): local/docker only; refuse remote URLs.
- Under (3): proceed with caution; confirm irreversible ops.
- Follow `engineering.md` security + DoD; no drive-by refactors.
- If user is lost on slash order, prefer continuing via `/sdd-guide`.
