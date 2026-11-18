# Agent instructions (SDD)

This project uses the **SDD agent kit** (OpenSpec-shaped). Skills live in `.agents/skills/sdd-*`.

**IDEs:** Same files work in **Cursor** and **Google Antigravity**. Prefer Cursor for company / MCP-heavy work (Context7, Engram); Antigravity for personal or long sessions when Cursor token use is high. Antigravity also reads `GEMINI.md` and `.agents/rules/`.

## Default workflow

1. Prefer **`sdd-guide`** — cycle includes apply → verify → **review** (git ask) → sync → archive.
2. Empty / new app → **`sdd-new-project`**. Existing repo → **`sdd-onboard`**.
3. Read `_shared/hooks.md`, `engineering.md`, `docs-policy.md`.
4. Specs under **`openspec/`** (this repo only; back and front are separate).

## Hard rules

- **pnpm** on greenfield; legacy: respect lockfile unless asked to migrate.
- **DB gate:** (1) generate-only (2) local/docker (3) remote — default (1).
- **Git gate:** ask commit/push/PR only when change is **complete and tested** (usually `sdd-review`). Default = do nothing.
- **`.gitignore`:** additive diffs; apply with user OK. Host ignores `.agents/` + `agent-sdd/`.
- **Context7** before framework APIs (or official docs fallback).
- **Engineering:** security, repo style, `#test`, DoD. **Docs:** specs are truth — no duplicate manuals (`docs-policy.md`).
- Cross-repo: contract on back first, then front.
- Do not invent Speckit layout unless `.specify/` already exists.

## Artifact templates

When proposing a change, copy from `.agents/templates/artifacts/` into `openspec/changes/<id>/`.
