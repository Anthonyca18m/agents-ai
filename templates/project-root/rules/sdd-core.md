---
description: Core SDD kit policies for Antigravity workspace rules
---

# SDD core

- Kit instructions are English; reply in the user's language. Keep skill names `sdd-*`.
- Prefer `sdd-guide`: … apply → verify → review (secure-review if critical; git ask) → sync → archive.
- New project → `sdd-new-project` (agent hosts first). Existing → `sdd-onboard`.
- pnpm on greenfield; DB gate default generate-only.
- Git gate only after complete+tested; default no commit/push/PR.
- Host gitignore: `.agents/` + `.claude/` + `agent-sdd/`; keep `openspec/` trackable.
- Context7 / official docs before framework APIs.
- Read `_shared/hooks.md`, `engineering.md`, `docs-policy.md`, `host-agents.md`.
