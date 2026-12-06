---
name: sdd-propose
description: >-
  Create an OpenSpec-shaped change folder with proposal, spec deltas, optional
  design, and tasks. Infer criticality for secure-review. Use when proposing a
  change, writing the plan, or after explore.
---

# sdd-propose

Read `../_shared/hooks.md`, `engineering.md`, `docs-policy.md`, `security-critical.md`, and `architecture-profiles.md`. Write artifacts only — no application code.

## Steps

1. Engram + graphify (if present) for context.
2. Ensure `openspec/` exists (else send user to onboard/bootstrap). Prefer `openspec/architecture.md` present; if missing, send to `sdd-new-project` / `sdd-onboard` before large applies.
3. Choose change id: kebab-case from title (e.g. `add-rate-limiting`).
4. Create `openspec/changes/<id>/` using templates from **`.agents/templates/artifacts/`** (after bootstrap). Fallback: kit `templates/artifacts/` if present.

   Copy and fill:

   | Template | Destination |
   | --- | --- |
   | `proposal.md` | `openspec/changes/<id>/proposal.md` |
   | `tasks.md` | `openspec/changes/<id>/tasks.md` |
   | `spec.md` | `openspec/changes/<id>/specs/<capability>.md` (one or more) |
   | `design.md` | `openspec/changes/<id>/design.md` — **only if** architecture is non-obvious, profile L, or polyglot |

5. Fill Given/When/Then in specs. Tag `#db`, `#security`, `#breaking`, `#test`, `#docs` as needed.
6. **Cross-repo:** back|front + contract the sibling must match (hooks). Prefer back/API change before front.
7. Security note or “N/A”. Docs: default = specs only. Add `#docs` tasks only when the user wants generated views (`sdd-docs` tech+Bruno and/or `sdd-manual` user PDF) — never a second truth (`docs-policy.md`).
8. **Criticality** — infer from `security-critical.md` surfaces; fill proposal Criticality (`critical`, `critical_reasons`). If `critical: true`: ensure ≥1 `#security` task (default); fill **Abuse cases** (3–7 bullets). Include both **UI misuse/bypass** and **what the back receives** if the attacker calls the API directly (tampered ids/fields, skipped steps). Prefer `#security`/`#test` tasks that yield AuthZ/validation evidence (negative tests welcome). Overriding `true`→`false` needs explicit user confirmation. If not critical: skip abuse-cases section (or N/A).
9. **Architecture fit** — from `openspec/architecture.md` when present: set profile + module/path for this change.
10. If `design.md` names libraries/frameworks, skim Context7 (or note apply will verify).
11. Stop for **user review**. Next: `/sdd-guide` or `/sdd-apply`.

## Rules

- One change = one coherent outcome (do not mix unrelated back+front work in one change folder — use two changes or two repos).
- Prefer Given/When/Then.
- Never implement during propose.
