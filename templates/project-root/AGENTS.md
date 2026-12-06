# Agent instructions (SDD)

This project uses the **SDD agent kit** (OpenSpec-shaped). Skills live in `.agents/skills/sdd-*`.

**Language:** kit files are English (token-efficient). Skill names stay `sdd-*`. Reply to the user in **their** language (ES/EN).

**Hosts:** Ask which agent(s) you use — **Cursor**, **Antigravity**, **Claude Code**, **OpenCode**, **Codex** (see `_shared/host-agents.md`).  
- Cursor / OpenCode / Codex: this `AGENTS.md` + `.agents/skills/`  
- Antigravity: also `GEMINI.md` + `.agents/rules/`  
- Claude Code: `CLAUDE.md` + `.claude/skills/` (bootstrap sync)

## Default workflow

1. Prefer **`sdd-guide`** — cycle includes apply → verify → **review** (secure-review if critical, then git ask) → sync → archive.
2. Empty / new app → **`sdd-new-project`** (**agent hosts** first, then deploy/runtime → stack → `openspec/architecture.md`). Existing repo → **`sdd-onboard`**.
3. Read `_shared/hooks.md`, `engineering.md`, `docs-policy.md`, `architecture-profiles.md`, `security-critical.md`, `deploy-profiles.md`, `host-agents.md`.
4. Specs under **`openspec/`** (this repo only; back and front are separate). Structure truth: **`openspec/architecture.md`**.
5. After archive / go-live → **`sdd-deploy`**. Urgent prod fix → **`sdd-hotfix`**.

## Hard rules

- **pnpm** on greenfield; legacy: respect lockfile unless asked to migrate.
- **Deploy → stack:** cPanel/shared → Laravel bias; **mobile → Flutter only** (unless explicit override); other hosts → industry shortlist.
- **Architecture profile** S (default) / M / L — thin controllers, services, repos; compose components/modules (no spaghetti).
- **DB gate:** (1) generate-only (2) local/docker (3) remote — default (1).
- **Critical security:** critical surfaces → `sdd-secure-review` (P0 evidence → `security-review.md`) before Git gate (`sdd-review`).
- **Deploy / go-live:** prefer **`sdd-deploy`** (infer architecture/git/Docker → ask gaps → Compose prod + one CI profile). Never deploy silently.
- **Git gate:** ask commit/push/PR only when change is **complete and tested** (usually `sdd-review`). Default = do nothing.
- **`.gitignore`:** additive diffs; apply with user OK. Host ignores `.agents/` + `.claude/` + `agent-sdd/`.
- **Context7** before framework APIs when on Cursor (or official docs fallback).
- **Engineering:** security, repo style, `#test`, DoD. **Docs:** specs are truth; optional `sdd-docs` / `sdd-manual` generate PDF/Bruno views (`docs-policy.md`).
- Cross-repo: contract on back first, then front.
- Do not invent Speckit layout unless `.specify/` already exists.

## Artifact templates

When proposing a change, copy from `.agents/templates/artifacts/` into `openspec/changes/<id>/`.
Architecture seeds: `.agents/templates/architecture/`.
