# Instruction files commit policy (AGENTS / CLAUDE / GEMINI)

## Default (personal / startups)

- **Commit** `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` when they hold **project** standards (SDD pointers, architecture, gates).
- **Do not commit** skill trees: `.agents/`, `.claude/` (bootstrap copies).

## Company / client repos

Ask once during `sdd-onboard` / first bootstrap:

> Instruction files (AGENTS.md / CLAUDE.md / GEMINI.md)?  
> (1) Commit — share SDD standards with the team (default for open collaboration)  
> (2) Keep private — add them to `.gitignore` (client forbids agent docs in git)

- If **(2)**: uncomment the optional lines in `host-project-sdd.gitignore` (or append `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`).
- Never force private or public without that answer on company hosts.
- Personal projects: default **(1)** unless user says otherwise.

## Content rules

- No secrets, tokens, internal URLs with credentials, or customer PII in instruction files.
- Keep them short; point to `openspec/architecture.md` and `_shared` skills instead of pasting full policies.
