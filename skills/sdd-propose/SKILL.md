---
name: sdd-propose
description: >-
  Create an OpenSpec-shaped change folder with proposal, spec deltas, optional
  design, and tasks. Use when proposing a change, writing the plan, or after explore.
---

# sdd-propose

Read `../_shared/hooks.md`, `engineering.md`, and `docs-policy.md`. Write artifacts only — no application code.

## Steps

1. Engram + graphify (if present) for context.
2. Ensure `openspec/` exists (else send user to onboard/bootstrap).
3. Choose change id: kebab-case from title (e.g. `add-rate-limiting`).
4. Create `openspec/changes/<id>/` using templates from **`.agents/templates/artifacts/`** (after bootstrap). Fallback: kit `templates/artifacts/` if present.

   Copy and fill:

   | Template | Destination |
   | --- | --- |
   | `proposal.md` | `openspec/changes/<id>/proposal.md` |
   | `tasks.md` | `openspec/changes/<id>/tasks.md` |
   | `spec.md` | `openspec/changes/<id>/specs/<capability>.md` (one or more) |
   | `design.md` | `openspec/changes/<id>/design.md` — **only if** architecture is non-obvious |

5. Fill Given/When/Then in specs. Tag `#db`, `#security`, `#breaking`, `#test`, `#docs` as needed.
6. **Cross-repo:** back|front + contract the sibling must match (hooks). Prefer back/API change before front.
7. Security note or “N/A”. Docs: default = specs only; `#docs` only per `docs-policy.md` (no duplicate manuals).
8. If `design.md` names libraries/frameworks, skim Context7 (or note apply will verify).
9. Stop for **user review**. Next: `/sdd-guide` or `/sdd-apply`.

## Rules

- One change = one coherent outcome (do not mix unrelated back+front work in one change folder — use two changes or two repos).
- Prefer Given/When/Then.
- Never implement during propose.
