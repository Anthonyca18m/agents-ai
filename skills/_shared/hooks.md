# Shared SDD hooks

Read this from every `sdd-*` skill when relevant. Do not invent tooling that is not installed; detect first.

Also read **`engineering.md`** (same folder) for **security**, **repo style**, tests, and **Definition of Done** during propose / apply / verify / review.

Also read **`docs-policy.md`**: openspec is truth; optional **`sdd-docs`** / **`sdd-manual`** generate PDF/Bruno views (never a second truth).

Also read **`instruction-files.md`** for whether `AGENTS.md` / `CLAUDE.md` / `GEMINI.md` are committed or private.

## Language (tokens + UX)

- **Kit files** (skills, hooks, templates, AGENTS/CLAUDE/GEMINI): written in **English** to reduce tokens.
- **Skill / command names** stay as-is: `sdd-guide`, `sdd-secure-review`, etc. Do not rename.
- **Chat with the user:** mirror the language they use from the start of the conversation (Spanish or English). Translate gate questions below into that language when asking.
- **Host product artifacts** (`openspec/` in the app repo): prefer the project/team language.

## Engram

- At start of explore / propose / onboard / guide: call `mem_context` and `mem_search` for the project topic.
- After decisions, DB policy, or archive: `mem_save` with What / Why / Where.
- Never paste secrets from memory into chat or files.

## graphify

**Mode for this kit: code-only** (AST / code extract — no docs/papers/images LLM pass).

| Action | Command |
| --- | --- |
| First build (no `graphify-out/`) | `/graphify .` on a code repo (AST-only corpus) **or** ensure code-only path — do **not** pull in docs/raw semantic corpus for SDD refresh |
| After a completed change | `graphify update .` — re-extracts **code** only, no LLM |

- **Query** before explore/propose/apply/verify when `graphify-out/graph.json` exists.
- **Mandatory refresh** when a change is **completed in the chat** — meaning: all apply tasks checked, or verify clean + user accepts done, or user says the change/feature is finished. Do this **before** ending that turn / before the next SDD iteration (update specs → next explore/propose).
- Refresh is **default, not optional**: run `graphify update .` (create graph first if missing). Brief note in chat: `graphify: code update ok` (or show error).
- Do **not** wait for the user to remember; without this the next spec iteration works on a stale map.
- Obsidian vault (`--obsidian`) only if the user already uses one and asks; never required for the mandatory code update.
- Mid-task while still coding: no need to refresh every checkbox — only when the **change** (or the implementation slice in that chat) is done.

## RTK

- If `rtk` is on PATH, wrap noisy shell (install, test, build, lint) with `rtk <cmd>`.
- Keep failures visible; do not hide non-zero exits.

## Caveman

- Keep **chat** short: answer first, little filler (in the user's language).
- Keep **artifacts** (proposal, specs, tasks, design) clear and complete — not caveman grammar.
- Never shorten code, paths, commands, or error strings incorrectly.

## pnpm

- **Greenfield:** use pnpm only (`packageManager` field, `corepack enable`). No new `package-lock.json` / `yarn.lock`.
- **Legacy:** detect lockfile; respect it. Advise migration to pnpm; never force without user OK.

## Host agents (Cursor / Antigravity / Claude Code / OpenCode / Codex)

Ask which host(s) the user will use — see `host-agents.md`. Same SDD cycle; only seed paths differ.

| Host | Instructions | Skills |
| --- | --- | --- |
| Cursor | `AGENTS.md` | `.agents/skills/` |
| Antigravity | `GEMINI.md` + `AGENTS.md` | `.agents/skills/` + `.agents/rules/` |
| Claude Code | `CLAUDE.md` | `.claude/skills/` (copy synced by bootstrap) |
| OpenCode | `AGENTS.md` | `.agents/skills/` (native compat) |
| Codex | `AGENTS.md` | `.agents/skills/` (`/skills` or `$sdd-*`) |

- **Cursor:** heavier MCP (Context7, Engram) — prefer for company / precise API work.
- **Antigravity:** long personal sessions / token save.
- **Codex / OpenCode:** same skill tree as Cursor; MCP availability varies by host.
- Bootstrap: `--hosts=…` or interactive prompt. Re-run after kit updates so Claude’s `.claude/skills` stays synced.
- Do not maintain different SDD workflows per host — only adapters change.

## Context7 (official docs / current APIs)

Use **before** writing or changing code that depends on a framework or library API (React, Next, Vue, Laravel, Prisma, Express, Tailwind, etc.). Do **not** rely on training memory for current APIs when Context7 is available.

Also use during **`sdd-deploy`**: Docker/Compose, GitHub Actions / GitLab CI, container registries, and runtime base images — same rule (current official docs over template memory).

1. `resolve-library-id` with `libraryName` + short `query` for the task.
2. Prefer official / primary package IDs; honor version pins from the project (`package.json`, composer, etc.) when Context7 offers version-specific IDs.
3. `query-docs` with `libraryId` + one concept per call (split routing vs auth vs caching, etc.).
4. Code from those docs; cite library/version when relevant.

**Fallback** if Context7 MCP is missing/unauthenticated: fetch the official docs URL (framework site / pkg docs / docs.docker.com / docs.github.com/actions / docs.gitlab.com) via web tools; say you used fallback. Still prefer project-local examples (graphify / existing code) for *this* repo's patterns.

**When not required:** pure business logic with no library API, or the user pasted the exact API to use.

## DB gate

Before migrations, seeds, `db push`, `DROP`/`TRUNCATE`, bulk `UPDATE`/`DELETE`, or ORM commands that mutate a live DB, ask once per session (unless answered). **Ask in the user's language**; English meaning:

> Allow direct DB writes this session (migrations / updates / deletes)?  
> (1) No — generate files/SQL only; I apply them myself  
> (2) Yes, local / docker only  
> (3) Yes, including remote/server (dangerous)

- Default if unclear or unanswered: **(1) No**.
- Never assume `.env` host is local; remote/cloud URLs reinforce default No.
- Standing project policy (“never touch remote DB”) → save with Engram.
- Tag DB-touching tasks with `#db` in `tasks.md`.

## gitignore

### Host project (company / app where you install the kit)

- **Ignore the kit**, never nest `agent-sdd` as a git submodule of the client repo:
  - `.agents/`
  - `.claude/`
  - `agent-sdd/`
- **Do not ignore** `openspec/` by default — product specs/changes may be committed.
- Snippet: `templates/gitignore-snippets/host-project-sdd.gitignore`
- Propose **additive** diffs; apply kit-ignore lines on bootstrap (safe/required). Other stack lines: confirm with user.
- If secrets appear tracked: warn; suggest `git rm --cached` (no force-push unless asked).

### Kit repo itself (`.agents` / `agents-ai` / future `agent-sdd`)

- Has its own `.gitignore`: ignore local dogfood `openspec/`, plans/specs dumps, `.cursor/rules`, env, tooling noise.
- Source of the kit (skills, templates, bootstrap, README) is what gets versioned.

## Cross-repo (back ↔ front)

- Each repo has its **own** `openspec/`. No shared openspec folder.
- Order: **contract first** on back/API change → then front/consumer change that matches the contract.
- In proposal: note the sibling repo + contract fields/errors. Tag `#breaking` if clients must change.
- After back change is reviewed/archived: guide must ask to start the front change (or confirm N/A).

## Critical security gate

When change is critical (`security-critical.md` / proposal flag): `sdd-review` runs `sdd-secure-review` (L1 P0 + client abuse; L2 if go-live/public) **before** Git gate. Require `security-review.md`. `pass-with-issues` needs explicit user OK. No silent skip.

## Architecture

Prefer `openspec/architecture.md` (deploy → stack → profile S/M/L). Greenfield: set during `sdd-new-project` before first apply. Ask **agent hosts** first — see `host-agents.md`.

## Git gate (commit / push / PR)

**When:** only after a change is **complete and tested** (verify DoD + review ready) — typically at end of **`sdd-review`**, or when user says the feature/module is done.

**Ask once** (in the user's language); English meaning:

> Change complete and tested. Git?  
> (0) Nothing  
> (1) Commit  
> (2) Commit + push  
> (3) Commit + push + open PR  
> (4) Only list fixes / no git

- Default if unclear: **(0) Nothing**.
- Never commit/push/PR mid-apply unless the user explicitly asks in that moment.
- Never `--no-verify`, force-push, or amend pushed commits unless user explicitly requests.
- Follow the host repo’s commit style when (1)–(3).

## Deploy — light checklist

Ask only if the change implies deploy / migration on a shared environment (after git gate or instead if already merged). English meaning:

> Deploy? (1) No / local only (2) Staging — run **sdd-deploy** (3) Prod — run **sdd-deploy** (dangerous)

Prefer skill **`sdd-deploy`**: infer architecture/git/Docker → ask gaps → harden compose + one CI profile (GitHub Actions | GitLab CI | none) → go-live checklist. Staging/prod: migrations under DB policy, rollback note, feature flag if any. Critical prod → L2 via `sdd-secure-review`. **Never deploy silently.**

## Tests (visible step)

- Prefer `#test` tasks in `tasks.md` when the area is testable.
- Apply implements code **and** tests; DoD requires tests pass (or user waive) before review/git gate.
- If the repo has no test harness: note “no test runner” once; do not invent a heavy framework without user OK.

## Learn-on-archive

After a successful `sdd-archive`, run **`sdd-learn`** (1–3 Engram patterns) unless the user skips. Do not bloat memory with full diffs.

## Generated docs (optional)

- `#docs` or whole-module complete → ask once for **`sdd-docs`** (tech PDF + Bruno) and/or **`sdd-manual`** (user PDF).
- Never invent behavior outside openspec/code. Details: `docs-policy.md`.
