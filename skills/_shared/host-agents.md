# Host agents (SDD kit)

Ask the user **which agent host(s)** they will use. Seed only what those hosts need. Same SDD cycle everywhere.

## Options

| Host | Instructions file | Skills path | Notes |
| --- | --- | --- | --- |
| **cursor** | `AGENTS.md` | `.agents/skills/sdd-*` | MCP: Context7, Engram |
| **antigravity** | `GEMINI.md` + `AGENTS.md` | `.agents/skills/` + `.agents/rules/` | Slash UI differs; Agent panel OK |
| **claude-code** | `CLAUDE.md` (+ `AGENTS.md` ok) | `.claude/skills/sdd-*` (copy of kit skills) | Slash `/sdd-guide` |
| **opencode** | `AGENTS.md` | `.agents/skills/` (native compat) | Also reads `.claude/skills` if present |

Canonical skill source in the project after bootstrap: **`.agents/skills/`**.  
Claude Code does not read `.agents/` by default → bootstrap **copies** `sdd-*` + `_shared` into `.claude/skills/`.

## Interview

Ask once (multi-select allowed):

> ¿Qué agentes usarás en este proyecto?  
> (1) Cursor  (2) Antigravity  (3) Claude Code  (4) OpenCode  (5) Todos  

Record in `openspec/architecture.md` → `agent_hosts:` and Engram if standing.

## Bootstrap

```bash
./bootstrap.sh /path/to/project --hosts cursor,claude-code
./bootstrap.sh /path/to/project --hosts all
# TTY without --hosts → interactive prompt
# Non-TTY without --hosts → all
```

Re-run bootstrap after kit updates so `.claude/skills` stays in sync.
