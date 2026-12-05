---
name: sdd-onboard
description: >-
  Onboard a project to the SDD kit: classify greenfield vs legacy, ensure
  openspec layout and sdd skills, propose .gitignore improvements, set DB
  write policy, recommend pnpm. Use when bootstrapping, first use of SDD in
  a repo, or user says onboard / setup agent / adaptar al proyecto.
---

# sdd-onboard

Read `../_shared/hooks.md`, `../_shared/architecture-profiles.md`, and `../_shared/host-agents.md` first. Follow Engram / gitignore / DB / pnpm / architecture / host-agents sections.

## Steps

1. **Memory** — `mem_context` + `mem_search` for this project's SDD/DB/pnpm prefs.
2. **Agent hosts** — if unknown, ask (1) Cursor (2) Antigravity (3) Claude Code (4) OpenCode (5) Codex (6) Todos. Ensure bootstrap seeds match (`.agents/skills`; Claude → `CLAUDE.md` + `.claude/skills`; Antigravity → `GEMINI.md` + rules; Codex/OpenCode → `AGENTS.md` + `.agents/skills`). Read `.agents/host-agents.txt` if present. Write `agent_hosts` into `openspec/architecture.md` when creating/updating it.
3. **Scan** (project root) — note presence only, never print secret values:
   - `package.json`, `pnpm-lock.yaml` / `package-lock.json` / `yarn.lock`
   - `composer.json`, `pyproject.toml`, workspaces
   - `openspec/`, `.specify/`, `.agents/skills/`
   - `graphify-out/`, `.rtk/`, `.gitignore`
   - `.env*` files (existence only)
4. **Classify**
   - **greenfield:** little/no app code and no major manifest → new project path
   - **legacy:** real app / lockfiles / frameworks present → adapt, do not break
5. **Ensure layout**
   - If missing `openspec/`, copy from kit `templates/openspec-layout/` (or tell user to run `bootstrap.sh`)
   - Confirm `sdd-*` skills exist under `.agents/skills/` (and `.claude/skills/` if Claude Code is a host)
6. **pnpm**
   - Greenfield: require pnpm (`packageManager`, `corepack enable`); point at `templates/new-project/`
   - Legacy: report detected package manager; advise pnpm migration only as optional checklist item
7. **`.gitignore`**
   - Ensure host ignores kit trees: `.agents/` + `.claude/` + `agent-sdd/` (bootstrap usually already did this)
   - Do **not** add `openspec/` to ignore unless the user asks
   - **Instruction files:** follow `instruction-files.md` — ask commit vs private for `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` on company repos; personal default = commit
   - Build additive proposal from `templates/gitignore-snippets/` (`host-project-sdd` + `base` + stack)
   - Show diff of **new lines only**; kit-ignore lines may already be present; other lines apply **after user OK**
   - Confirm kit folder has `.agents/.gitignore` (specs/plans/rules dogfood stay out of kit git)
8. **DB policy** — ask standing preference:
   - (1) Never direct writes (generate only) — default
   - (2) Local/docker OK
   - (3) Remote allowed (dangerous)
   - Save standing policy with Engram when user states one
9. **Legacy checklist** (examples): missing openspec; missing sdd skills; Speckit + SDD coexistence; no graphify; npm→pnpm optional; gitignore gaps; remote DB risk; Claude host without `.claude/skills`
10. **Role** — if folder/repo name suggests `back`/`api` vs `front`/`web`, say so. Remind: **each repo has its own `openspec/`**; cross-cutting features need a change (or synced contracts) on both sides.
11. **Tooling presence** — report whether `rtk`, `graphify`, Engram MCP, **Context7 MCP** look available (do not install). If Context7 needs auth, tell the user to connect it in Cursor MCP settings.
12. **Stack → docs** — from manifests, list main frameworks/libs that apply/propose should resolve via Context7.
13. **Architecture** — if `openspec/architecture.md` is missing, run interview: **agent hosts** (if not done) → deploy → shape → 1 default stack + 1 alt → profile S/M/L. With user OK, seed from `.agents/templates/architecture/architecture.md` (+ matching snippet). Mobile → Flutter only unless explicit override. Do this before recommending the first large feature apply.
14. **Output** — short summary + next: prefer **`/sdd-guide`**, else `/sdd-explore` or `/sdd-propose`. Confirm instruction files for chosen hosts and `openspec/architecture.md` exist (or are queued).

## Rules

- Do not rewrite package manager or `.gitignore` without confirmation.
- Do not run migrations during onboard.
- One bootstrap target = one project root (back **or** front), never both in one `openspec/`.
- Do not modify Speckit trees unless the user is explicitly there and asks.
