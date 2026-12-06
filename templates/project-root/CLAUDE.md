# Claude Code — SDD project instructions

This project uses the **SDD agent kit** (OpenSpec-shaped).  
Skills: `.claude/skills/sdd-*` (synced from `.agents/skills/` via bootstrap).  
Also see `AGENTS.md` (same policies for Cursor / OpenCode / Codex).

**Language:** kit instructions = English; skill names = `sdd-*`; chat = mirror the user's language.

## Default workflow

1. Prefer **`sdd-guide`** (or `/sdd-guide`) — apply → verify → review (secure-review if critical) → sync → archive → (**sdd-deploy** if go-live).
2. Empty / new app → **`sdd-new-project`** (ask **agent hosts**, then deploy/runtime → stack → `openspec/architecture.md`).
3. Existing repo → **`sdd-onboard`** after bootstrap.
4. Read `.claude/skills/_shared/hooks.md`, `engineering.md`, `docs-policy.md`, `architecture-profiles.md`, `security-critical.md`, `deploy-profiles.md`, `host-agents.md`.
5. Urgent prod fix → **`sdd-hotfix`**.

## Hard rules

- **pnpm** on greenfield; legacy: respect lockfile.
- **Deploy → stack:** cPanel/shared → Laravel bias; **mobile → Flutter**; else industry shortlist.
- **Architecture:** `openspec/architecture.md` profile S/M/L; thin controllers; compose modules/components.
- **DB gate:** (1) generate-only (2) local/docker (3) remote — default (1).
- **Critical:** `sdd-secure-review` before Git gate when critical.
- **Deploy:** prefer **`sdd-deploy`** for prod Docker/CI packaging; never deploy silently.
- **Git gate:** ask before commit/push/PR after complete+tested. Default: nothing.
- Host ignores `.agents/`, `.claude/` (skill copies), `agent-sdd/`. Commit `openspec/` when useful.
- Prefer project patterns + official docs over inventing APIs.

## Artifact templates

`.agents/templates/artifacts/` → `openspec/changes/<id>/`  
Architecture seeds: `.agents/templates/architecture/`
