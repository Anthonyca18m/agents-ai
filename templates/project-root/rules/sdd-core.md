---
description: Core SDD kit policies for Antigravity workspace rules
---

# SDD core

- Prefer `sdd-guide`: … apply → verify → review (git ask) → sync → archive.
- New project → `sdd-new-project`. Existing → `sdd-onboard`.
- pnpm on greenfield; DB gate default generate-only.
- Git gate only after complete+tested; default no commit/push/PR.
- Host gitignore: `.agents/` + `agent-sdd/`; keep `openspec/` trackable.
- Context7 / official docs before framework APIs.
- Read `_shared/hooks.md`, `engineering.md`, `docs-policy.md`.
