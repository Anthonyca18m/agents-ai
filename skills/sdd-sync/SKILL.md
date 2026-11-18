---
name: sdd-sync
description: >-
  Merge an active change's spec deltas into openspec/specs/ (canonical specs).
  Use when syncing specs after a verified change.
---

# sdd-sync

Read `../_shared/hooks.md`.

## Steps

1. Read `openspec/changes/<id>/specs/` deltas and current `openspec/specs/`.
2. Merge requirements into canonical specs (create/update capability files as needed).
3. Summarize what landed in `openspec/specs/`.
4. Next: `/sdd-archive` or `/sdd-guide`.

## Rules

- Do not delete unrelated canonical requirements.
- Prefer explicit merge over blind overwrite when conflicting.
