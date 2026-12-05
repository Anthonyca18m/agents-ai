---
name: sdd-onboard
description: >-
  Onboard a project to the SDD kit: classify greenfield vs legacy, ensure
  openspec layout and sdd skills, propose .gitignore improvements, set DB
  write policy, recommend pnpm. Use when bootstrapping, first use of SDD in
  a repo, or user says onboard / setup agent / adaptar al proyecto.
---

# sdd-onboard

Read `../_shared/hooks.md` and `../_shared/architecture-profiles.md` first. Follow Engram / gitignore / DB / pnpm / architecture sections.

## Steps

1. **Memory** — `mem_context` + `mem_search` for this project's SDD/DB/pnpm prefs.
2. **Scan** (project root) — note presence only, never print secret values:
   - `package.json`, `pnpm-lock.yaml` / `package-lock.json` / `yarn.lock`
   - `composer.json`, `pyproject.toml`, workspaces
   - `openspec/`, `.specify/`, `.agents/skills/`
   - `graphify-out/`, `.rtk/`, `.gitignore`
   - `.env*` files (existence only)
3. **Classify**
   - **greenfield:** little/no app code and no major manifest → new project path
   - **legacy:** real app / lockfiles / frameworks present → adapt, do not break
4. **Ensure layout**
   - If missing `openspec/`, copy from kit `templates/openspec-layout/` (or tell user to run `bootstrap.sh`)
   - Confirm `sdd-*` skills exist under `.agents/skills/`
5. **pnpm**
   - Greenfield: require pnpm (`packageManager`, `corepack enable`); point at `templates/new-project/`
   - Legacy: report detected package manager; advise pnpm migration only as optional checklist item
6. **`.gitignore`**
   - Ensure host ignores kit: `.agents/` + `agent-sdd/` (bootstrap usually already did this)
   - Do **not** add `openspec/` to ignore unless the user asks
   - Build additive proposal from `templates/gitignore-snippets/` (`host-project-sdd` + `base` + stack)
   - Show diff of **new lines only**; kit-ignore lines may already be present; other lines apply **after user OK**
   - Confirm kit folder has `.agents/.gitignore` (specs/plans/rules dogfood stay out of kit git)
7. **DB policy** — ask standing preference:
   - (1) Never direct writes (generate only) — default
   - (2) Local/docker OK
   - (3) Remote allowed (dangerous)
   - Save standing policy with Engram when user states one
8. **Legacy checklist** (examples): missing openspec; missing sdd skills; Speckit + SDD coexistence; no graphify; npm→pnpm optional; gitignore gaps; remote DB risk
9. **Role** — if folder/repo name suggests `back`/`api` vs `front`/`web`, say so. Remind: **each repo has its own `openspec/`**; cross-cutting features need a change (or synced contracts) on both sides.
10. **Tooling presence** — report whether `rtk`, `graphify`, Engram MCP, **Context7 MCP** look available (do not install). If Context7 needs auth, tell the user to connect it in Cursor MCP settings.
11. **Stack → docs** — from manifests, list main frameworks/libs that apply/propose should resolve via Context7.
12. **Architecture** — if `openspec/architecture.md` is missing, run the deploy-first mini-interview from `architecture-profiles.md` (deploy → shape → 1 default stack + 1 alt → profile S/M/L). With user OK, seed from `.agents/templates/architecture/architecture.md` (+ matching snippet). Mobile → Flutter only unless explicit override. Do this before recommending the first large feature apply.
13. **Output** — short summary + next: prefer **`/sdd-guide`**, else `/sdd-explore` or `/sdd-propose`. Confirm `AGENTS.md` and `openspec/architecture.md` exist (or are queued).

## Rules

- Do not rewrite package manager or `.gitignore` without confirmation.
- Do not run migrations during onboard.
- One bootstrap target = one project root (back **or** front), never both in one `openspec/`.
- Do not modify Speckit trees unless the user is explicitly there and asks.
