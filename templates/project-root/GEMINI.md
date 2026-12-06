# Agent instructions (SDD) — Antigravity / Gemini

This file mirrors project SDD rules for **Google Antigravity** (and Gemini tooling).  
Cursor users: see `AGENTS.md` (same policies).

**Language:** kit instructions = English; skill names = `sdd-*`; chat = mirror the user's language.

Skills: `.agents/skills/sdd-*`  
Shared: `.agents/skills/_shared/hooks.md` + `engineering.md` + `docs-policy.md` + `architecture-profiles.md` + `security-critical.md` + `deploy-profiles.md` + `host-agents.md`

## Default workflow

1. Prefer **`sdd-guide`** — cycle: … → apply → verify → **review** (secure-review if critical; git ask) → sync → archive → (**sdd-deploy** if go-live).
2. New empty project → **`sdd-new-project`** first (**agent hosts** → deploy/runtime → stack → `openspec/architecture.md`).
3. Existing company repo → **`sdd-onboard`** after bootstrap (ensure architecture.md + hosts).

## Hard rules

- **pnpm** on greenfield; legacy: respect lockfile unless asked to migrate.
- **cPanel/shared** → Laravel bias; **mobile → Flutter**; other deploys → industry patterns (Nest/Go/Spring/…).
- **Profile S** default: Request → thin Controller → Service → Repo → Resource; compose modules/components.
- **DB gate:** (1) generate-only (2) local/docker (3) remote — default **(1)**.
- **Critical:** `sdd-secure-review` before Git gate when surfaces are critical.
- **Deploy:** prefer **`sdd-deploy`** for prod Docker/CI packaging; never deploy silently.
- **Git:** ignore `.agents/`, `.claude/`, and `agent-sdd/` in the host repo; **do not** ignore `openspec/` by default.
- **Hotfix:** prefer **`sdd-hotfix`** for urgent prod fixes (thin path; still DB/git/security gates).
- **Context7** (or official docs fallback) before coding framework/library APIs.
- **Git gate:** commit/push/PR only after complete+tested (ask in review). Default: nothing.
- **Engineering / docs-policy:** security, tests, DoD; specs are truth; optional `sdd-docs` / `sdd-manual` for PDF/Bruno views.
- Specs under **`openspec/`** in **this** project only; back then front for APIs.

## Host note

Antigravity for long personal sessions / token savings; **Cursor** for MCP-heavy company work; **Claude Code** / **OpenCode** / **Codex** also supported via bootstrap `--hosts`. Same SDD cycle.
