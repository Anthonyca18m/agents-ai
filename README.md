# SDD Agent Kit (OpenSpec-shaped)

**Version:** see [`VERSION`](VERSION) · [`CHANGELOG.md`](CHANGELOG.md)

Generic **Spec-Driven Development** kit. Skills `sdd-*`, `openspec/` layout, bootstrap + [autoskills](https://github.com/midudev/autoskills).

**Language:** kit instructions are **English** (fewer tokens). Skill/command names stay `sdd-*`. Chat with the user mirrors **their** language (ES or EN).

**Two modes (same kit):**

| Mode | Use | Host project git |
| --- | --- | --- |
| **Inside the project** | Company / client repo | Ignore `.agents/`, `.claude/`, `agent-sdd/` — kit is **not** nested/pushed |
| **Separate kit** | Your back/front apps | Same: bootstrap copies local skills; host ignores kit; **`openspec/` may be committed** |

```text
agents-ai/                 ← kit repo
repo-company/              ← .gitignore → .agents/  .claude/  agent-sdd/
├── .agents/               ← local only (gitignored)
├── openspec/              ← product specs (OK to commit)
└── …
```

See [EXTRACT.md](EXTRACT.md).

**Not Speckit.** Court-booking course skills stay elsewhere as `speckit-*`.

## Hosts (Cursor / Antigravity / Claude Code / OpenCode / Codex)

Ask **which agents you will use** and seed only what is needed (`--hosts` or interactive prompt).

| Host | Instructions | Skills |
| --- | --- | --- |
| **Cursor** | `AGENTS.md` | `.agents/skills/` |
| **Antigravity** | `GEMINI.md` + `AGENTS.md` | `.agents/skills/` + `.agents/rules/` |
| **Claude Code** | `CLAUDE.md` | `.claude/skills/` (synced copy from `.agents/skills`) |
| **OpenCode** | `AGENTS.md` | `.agents/skills/` (native compat) |
| **Codex** | `AGENTS.md` | `.agents/skills/` (`/skills` or `$sdd-*`) |

```bash
./bootstrap.sh /path/to/project --skip-autoskills --hosts=cursor,codex
./bootstrap.sh /path/to/project --hosts=all
# TTY without --hosts → prompt (1)–(6)
```

Same SDD cycle on every host. Details: `skills/_shared/host-agents.md`.

## Start a new project

```bash
mkdir -p ~/projects/my-app && cd ~/projects/my-app
/path/to/agents-ai/bootstrap.sh . --skip-autoskills --hosts=all
```

Open the folder in your chosen host and say **“new project”** / run **`sdd-new-project`** (asks **agent hosts** → **deploy/runtime** → stack → writes `openspec/architecture.md`) → then **`sdd-guide`**.

Existing company repo: `bootstrap.sh . --hosts=…` → **`sdd-onboard`** → **`sdd-guide`**.

## Quick start (existing repo)

```bash
./bootstrap.sh /path/to/back --hosts=cursor,claude-code
./bootstrap.sh /path/to/front --hosts=all
./bootstrap.sh /path/to/back --skip-autoskills --hosts=all
```

In that project’s chat:

1. `sdd-onboard` (existing) or `sdd-new-project` (empty)  
2. `sdd-guide` — runs the cycle  

Seeds **`AGENTS.md`**, and **`GEMINI.md` / `CLAUDE.md`** as needed, plus `.agents/rules/` for Antigravity.

## Recommended flow

```text
new-project → onboard → explore → propose → (update)
  → apply (code + #test) → verify
  → review (+ secure-review if critical) (+ git?) → sync → archive (+ learn)
  → (sibling front/back?) → (deploy / sdd-deploy?)
  → (hotfix / sdd-hotfix when prod incident)
```

| Skill | Purpose |
| --- | --- |
| `sdd-guide` | Cycle conductor |
| `sdd-new-project` | Greenfield: hosts + deploy-first + architecture.md |
| `sdd-onboard` | First setup / adapt existing repo |
| `sdd-explore` | Think through the idea |
| `sdd-propose` | proposal + specs + tasks (+ criticality) |
| `sdd-update` | Fix the plan |
| `sdd-apply` | Implement + tests (`#test`, DB gate, architecture) |
| `sdd-verify` | Specs/tasks/DoD/architecture met? |
| `sdd-review` | Review + secure-review if critical + **git ask** |
| `sdd-secure-review` | L1 P0 + evidence → `security-review.md`; L2 on go-live; L3 suggest |
| `sdd-sync` | Canonical specs |
| `sdd-archive` | Close the change |
| `sdd-learn` | 1–3 patterns to Engram after archive |
| `sdd-docs` | Tech PDF + Bruno collection from openspec/routes (`#docs`) |
| `sdd-manual` | Non-technical user/operator PDF from openspec (`#docs`) |
| `sdd-deploy` | Prod packaging: infer → gaps → Docker Compose harden + one CI (Actions/GitLab) + go-live checklist |
| `sdd-hotfix` | Urgent prod fix — thin change path; gates still apply |
| `sdd-kit-audit` | Audit this kit (secrets/frontmatter/smoke) before release |

Cross-stack: change on **back** (contract) → then **front**. Docs: `openspec/` is truth; PDF/Bruno via `sdd-docs` / `sdd-manual` are **generated views** (`docs-policy.md`).

## Policies

- **pnpm** on greenfield. Legacy: detect lockfile, do not force.
- **Hosts:** Cursor / Antigravity / Claude Code / OpenCode / Codex — ask + bootstrap `--hosts`.
- **Instruction files:** commit `AGENTS.md`/`CLAUDE.md`/`GEMINI.md` by default; on company repos ask private vs commit (`instruction-files.md`).
- **Architecture:** `openspec/architecture.md` (agent_hosts → deploy → stack → profile S/M/L). Snippets: Laravel/Nest/Spring/Go + React/Vue/Angular/Flutter. cPanel → Laravel bias; mobile → Flutter.
- **DB:** default no direct migrations/updates. Ask (1) no / (2) local / (3) remote.
- **Critical security:** critical surfaces → `sdd-secure-review` (P0 evidence + `security-review.md`) before Git gate.
- **Git:** after complete+tested change (in `sdd-review`), ask (0) nothing / (1) commit / (2) push / (3) PR.
- **Host gitignore:** bootstrap adds `.agents/` + `.claude/` + `agent-sdd/`. **Does not** ignore `openspec/`.
- **Kit gitignore:** excludes local dogfood (`openspec/`, plans/specs, local rules).
- Product artifacts under `openspec/` (OpenSpec shape, **no** OpenSpec CLI).

## Tooling (hooks)

Details in `skills/_shared/hooks.md`:

| Tool | Role |
| --- | --- |
| Engram | Cross-session memory |
| graphify (code-only) | Code map; **`graphify update .` after each completed change** |
| RTK | Less shell noise |
| Caveman | Short chat |
| **Context7** | Official/current framework API docs while coding |
| autoskills | Stack skills at bootstrap (`-a` from `--hosts`: cursor, claude-code; Codex/OpenCode/Antigravity seed SDD only) |

Quality: `_shared/engineering.md` + `docs-policy.md` (specs = truth; manuals/Bruno = generated).

These are not installed by the kit; they must exist on your machine / MCP. If Context7 needs auth in Cursor, connect it so `sdd-apply` does not rely only on URL fallback.

## Troubleshooting

- **autoskills fails:** `sdd-*` copy still landed. `npx autoskills -a cursor` (Node ≥ 22.6).
- **Skills missing:** open the project where you ran bootstrap (root with `.agents/skills/`). Claude Code: also `.claude/skills/` after bootstrap with `--hosts` including `claude-code`.
- **Context7 silent:** Settings → MCP → auth Context7; kit falls back to official doc URLs.
- **Update kit in a project:** re-run `./bootstrap.sh /path/to/project --skip-autoskills --hosts=…`.
- **Kit smoke:** `./scripts/smoke-kit.sh` → must print `SMOKE_OK`.
- **Kit audit (pre-release):** `./scripts/audit-kit.sh` → grade A–F; exit 0 if clean.

## Versioning

SemVer in `VERSION` + notes in `CHANGELOG.md`. Tag releases:

```bash
git tag -a "v$(tr -d '[:space:]' < VERSION)" -m "agents-ai $(tr -d '[:space:]' < VERSION)"
git push origin "v$(tr -d '[:space:]' < VERSION)"
```
