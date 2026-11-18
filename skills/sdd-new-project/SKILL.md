---
name: sdd-new-project
description: >-
  Start a brand-new local project with the SDD kit: empty folder → pnpm
  scaffold hints, openspec, AGENTS/GEMINI, gitignore, DB policy, then hand off
  to sdd-guide. Use when user says nuevo proyecto, greenfield, from scratch,
  create app, empezar proyecto, or folder is empty.
---

# sdd-new-project

Read `../_shared/hooks.md`. Works in **Cursor** and **Antigravity** (same `.agents/skills` + `AGENTS.md` / `GEMINI.md`).

## When

- Empty or nearly empty directory, or user wants a **new** app (personal or local).
- Not for dropping the kit into an existing company repo → use `sdd-onboard` after `bootstrap.sh .`

## Steps

1. **Confirm IDE** (optional one question): Cursor (default / company / Context7) vs Antigravity (lighter / personal / long sessions). Record preference in Engram if standing.
2. **Ensure kit present** — if no `.agents/skills/sdd-guide`, tell user to run from kit repo:
   ```bash
   ./bootstrap.sh /path/to/new-project --skip-autoskills
   # or with autoskills (Node ≥ 22.6):
   ./bootstrap.sh /path/to/new-project --yes
   ```
3. **Ask (one at a time)** when missing:
   - Project name / folder
   - Shape: **back** | **front** | **fullstack single repo** (one `openspec/` at root)
   - Stack hints (e.g. Node+Express, Laravel, React+Vite) — do not invent versions; Context7 later at apply
   - Package manager: **pnpm** (required greenfield)
4. **Scaffold minimally** (with user OK before writes):
   - From `.agents/templates/new-project/`: `package.json` (`packageManager: pnpm@…`) + `.npmrc` if Node
   - Ensure `openspec/` + `AGENTS.md` + `GEMINI.md` + host gitignore kit lines (bootstrap usually did)
   - `git init` only if user wants and folder has no `.git`
5. **DB policy** — ask standing preference (default: no direct writes).
6. **`.gitignore`** — propose stack + host-project-sdd snippets; apply with OK.
7. **Next** — `/sdd-guide` or explore the first feature (“primera capability”).

## Rules

- Never run destructive DB commands while scaffolding.
- Never force npm/yarn lockfiles on greenfield.
- Back and front as **separate repos** → run this (or bootstrap) **twice**, once each.
- Company existing repo → `sdd-onboard`, not this skill.
