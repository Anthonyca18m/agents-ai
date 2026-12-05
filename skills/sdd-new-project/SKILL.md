---
name: sdd-new-project
description: >-
  Start a brand-new local project with the SDD kit: deploy-first interview,
  stack shortlist, architecture profile, pnpm scaffold hints, openspec,
  AGENTS/GEMINI, gitignore, DB policy, then hand off to sdd-guide. Use when
  user says nuevo proyecto, greenfield, from scratch, create app, empezar
  proyecto, or folder is empty.
---

# sdd-new-project

Read `../_shared/hooks.md` and `../_shared/architecture-profiles.md`. Works in **Cursor** and **Antigravity** (same `.agents/skills` + `AGENTS.md` / `GEMINI.md`).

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
3. **Ask (one at a time)** when missing — **this order**:
   1. **Deploy / runtime** — `cpanel-shared` | `vps-docker` | `cloud-paas` | `local-only` | `mobile-stores` | `unknown`
   2. **Product shape** — back | front | fullstack-monolith | mobile | separate-repos
   3. **Stack shortlist** — propose **1 default + 1 alternative** with tradeoffs (see architecture-profiles deploy bias). User confirms. **Mobile → Flutter only** unless user explicitly overrides. Warn if stack ≠ deploy (e.g. Nest on raw cPanel).
   4. **Architecture profile** — S (default) | M | L
   5. Project name / folder (if needed)
   6. Package manager: **pnpm** (required greenfield when Node/front tooling)
4. **Scaffold minimally** (with user OK before writes):
   - From `.agents/templates/new-project/`: `package.json` (`packageManager: pnpm@…`) + `.npmrc` if Node
   - Ensure `openspec/` + `AGENTS.md` + `GEMINI.md` + host gitignore kit lines (bootstrap usually did)
   - Copy `.agents/templates/architecture/architecture.md` → `openspec/architecture.md`, fill deploy/shape/stack/profile; append matching snippet (`laravel-s`, `nest-s`, `react-feature`, `flutter-feature`)
   - `git init` only if user wants and folder has no `.git`
5. **DB policy** — ask standing preference (default: no direct writes).
6. **`.gitignore`** — propose stack + host-project-sdd snippets; apply with OK.
7. **Next** — `/sdd-guide` or explore the first feature (“primera capability”). Do not apply features until `openspec/architecture.md` exists.

## Rules

- Never run destructive DB commands while scaffolding.
- Never force npm/yarn lockfiles on greenfield.
- Back and front as **separate repos** → run this (or bootstrap) **twice**, once each.
- Company existing repo → `sdd-onboard`, not this skill.
