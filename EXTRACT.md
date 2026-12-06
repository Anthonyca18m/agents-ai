# Extract this kit to its own repo

This folder is the **agents-ai** / future **agent-sdd** kit source (already pushable as `Anthonyca18m/agents-ai`).

## Target layout

```text
agent-sdd/                 # kit repo (this)
├── README.md
├── EXTRACT.md
├── VERSION
├── CHANGELOG.md
├── bootstrap.sh
├── scripts/
│   ├── smoke-kit.sh
│   └── audit-kit.sh
├── .github/workflows/     # kit CI (smoke + audit)
├── skills/
│   ├── _shared/
│   └── sdd-*/
└── templates/
    ├── artifacts/
    ├── architecture/
    ├── deploy/
    ├── docs/
    ├── gitignore-snippets/
    ├── new-project/
    ├── openspec-layout/
    └── project-root/   # AGENTS.md, CLAUDE.md, GEMINI.md, rules/

~/projects/
├── mi-app-back/           # ./bootstrap.sh ../mi-app-back --hosts=...
└── mi-app-front/          # ./bootstrap.sh ../mi-app-front --hosts=...
```

Each app (back/front) ends up with:

```text
mi-app-back/
├── .gitignore             # must include .agents/, .claude/, agent-sdd/
├── AGENTS.md              # (+ CLAUDE.md / GEMINI.md as needed)
├── openspec/              # OK to commit (product specs)
└── .agents/               # do NOT commit (local kit copy)
    ├── skills/sdd-*
    └── templates/
```

## Install into projects

```bash
./bootstrap.sh /path/to/mi-app-back --skip-autoskills --hosts=cursor,claude-code
./bootstrap.sh /path/to/mi-app-front --hosts=all
```

## Update projects when the kit changes

From the kit repo:

```bash
./bootstrap.sh /path/to/mi-app-back --skip-autoskills --hosts=all
./bootstrap.sh /path/to/mi-app-front --skip-autoskills --hosts=all
```

Overwrites only kit `sdd-*` + `_shared` + templates (and re-syncs `.claude/skills` when Claude is a host). Does not delete other skills or `openspec/changes/`.
