---
name: sdd-archive
description: >-
  Move a finished change into openspec/changes/archive/ and record outcome in
  Engram. Use when archiving a completed change after sync.
---

# sdd-archive

Read `../_shared/hooks.md`.

## Steps

1. Confirm tasks complete (or user explicitly forces archive with open items).
2. Prefer sync already done; if not, warn and offer `/sdd-sync` first.
3. Ensure **graphify code-only** is current (`graphify update .` if not refreshed this session after apply/verify).
4. Move `openspec/changes/<id>/` → `openspec/changes/archive/YYYY-MM-DD-<id>/`.
5. Engram `mem_save`: what shipped, where, lessons.
6. Confirm path. If API/`#breaking`: ask to open sibling **front** (or back) change. Ship ask only if deploy implied (hooks).
7. Suggest next explore/propose via `/sdd-guide` (fresh graph). Git already handled in review — do not re-commit unless user asks.

## Rules

- Do not delete archive history.
- Date prefix = archive day (ISO `YYYY-MM-DD`).
