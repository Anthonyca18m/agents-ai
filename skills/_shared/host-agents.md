# Host agents (SDD kit)

Ask which **agent host(s)** the user will use. Seed only what those hosts need. Same SDD cycle everywhere. Skill command names stay `sdd-*`.

## Options

| Host | Instructions file | Skills path | Notes |
| --- | --- | --- |
| **cursor** | `AGENTS.md` | `.agents/skills/sdd-*` | MCP: Context7, Engram |
| **antigravity** | `GEMINI.md` + `AGENTS.md` | `.agents/skills/` + `.agents/rules/` | Slash UI differs; Agent panel OK |
| **claude-code** | `CLAUDE.md` (+ `AGENTS.md` ok) | `.claude/skills/sdd-*` (copy of kit skills) | Slash `/sdd-guide` |
| **opencode** | `AGENTS.md` | `.agents/skills/` (native compat) | Also reads `.claude/skills` if present |
| **codex** | `AGENTS.md` | `.agents/skills/` | OpenAI Codex CLI/IDE; `/skills` or `$sdd-*` |

Canonical skill source after bootstrap: **`.agents/skills/`**.  
Claude Code does not read `.agents/` by default → bootstrap **copies** `sdd-*` + `_shared` into `.claude/skills/`.  
**Codex** and **OpenCode** use the same layout as Cursor for skills (`AGENTS.md` + `.agents/skills/`) — no extra copy.

## Interview

Ask once (multi-select allowed), **in the user's language**:

> Which agents will you use on this project?  
> (1) Cursor  (2) Antigravity  (3) Claude Code  (4) OpenCode  (5) Codex  (6) All  

Record in `openspec/architecture.md` → `agent_hosts:` and Engram if standing.

## Bootstrap

```bash
./bootstrap.sh /path/to/project --hosts cursor,codex
./bootstrap.sh /path/to/project --hosts all
# TTY without --hosts → interactive prompt
# Non-TTY without --hosts → all
```

Re-run bootstrap after kit updates so `.claude/skills` stays in sync (Claude).

## Autoskills

When autoskills runs (bootstrap without `--skip-autoskills`), `-a` is derived from hosts:

- `cursor` → `-a cursor`
- `claude-code` → `-a claude-code`
- `antigravity` / `opencode` / `codex` → no autoskills agent id yet; SDD skills still seeded

Both may be passed: `-a cursor claude-code`.
