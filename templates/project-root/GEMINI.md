# Agent instructions (SDD) — Antigravity / Gemini

This file mirrors project SDD rules for **Google Antigravity** (and Gemini tooling).  
Cursor users: see `AGENTS.md` (same policies).

Skills: `.agents/skills/sdd-*`  
Shared: `.agents/skills/_shared/hooks.md` + `engineering.md` (security, style, DoD)

## Default workflow

1. Prefer **`sdd-guide`** — cycle: … → apply → verify → **review** (git ask) → sync → archive.
2. New empty project → **`sdd-new-project`** first.
3. Existing company repo → **`sdd-onboard`** after bootstrap.

## Hard rules

- **pnpm** on greenfield; legacy: respect lockfile unless asked to migrate.
- **DB gate:** (1) generate-only (2) local/docker (3) remote — default **(1)**.
- **Git:** ignore `.agents/` and `agent-sdd/` in the host repo; **do not** ignore `openspec/` by default.
- **Context7** (or official docs fallback) before coding framework/library APIs.
- **Git gate:** commit/push/PR only after complete+tested (ask in review). Default: nothing.
- **Engineering / docs-policy:** security, tests, DoD; specs are truth — no redundant manuals.
- Specs under **`openspec/`** in **this** project only; back then front for APIs.

## IDE note

Use **Antigravity** for long personal sessions / token savings; **Cursor** when you need Cursor MCP (Context7, Engram) or heavier company workflows. Same kit files work in both.
