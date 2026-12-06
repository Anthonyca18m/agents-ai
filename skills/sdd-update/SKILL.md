---
name: sdd-update
description: >-
  Revise an active SDD change's proposal, specs, design, or tasks from feedback
  without implementing code. Use when updating the plan, fixing the proposal, or
  changing tasks before apply.
---

# sdd-update

Read `../_shared/hooks.md`, `../_shared/security-critical.md`, and `../_shared/engineering.md`.

## Steps

1. Locate active `openspec/changes/<id>/`.
2. Apply user feedback to `proposal.md`, `specs/`, `design.md`, and/or `tasks.md`.
3. Keep `#db` tags accurate when tasks gain/lose DB impact.
4. **Security refresh** — if scope/surfaces changed:
   - Re-infer Criticality (`critical`, `critical_reasons`) from `security-critical.md`
   - If now critical: ensure Abuse cases (UI bypass + what the back receives) and ≥1 `#security` task
   - If no longer critical: confirm with user before flipping `critical: true` → `false`
5. Summarize what changed; stop for review. Next: `/sdd-apply` or `/sdd-guide`.

## Rules

- No application code.
- No DB writes.
- Do not archive or sync here.
