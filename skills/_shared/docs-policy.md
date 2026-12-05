# Specs vs documentation (no redundancy)

## Default

| Artifact | Audience | Role |
| --- | --- | --- |
| `openspec/changes/…/specs/` + `openspec/specs/` | Agent + team | **Source of truth** for behavior (Given/When/Then) |
| `design.md` | Agent + team | Architecture only when non-obvious |
| `proposal.md` | Team | Why / what / out of scope |

**Do not** auto-generate a second “technical doc” or “user manual” that repeats the same scenarios.

## When extra docs are OK

Only if the user asks, or the change is a **whole module/product surface** that humans will use without reading openspec:

- One doc, one audience (user **or** operator/tech) — not both copies of the same text.
- Prefer linking/summarizing; never paste full Given/When/Then into README + specs.
- Put under the project’s existing `docs/` (or equivalent), and link from proposal — **not** a parallel truth that drifts from `openspec/specs/`.

## Module-complete heuristic

“Whole module” complete → ensure **canonical specs** are synced (`sdd-sync`). Extra user/tech doc = **optional**, explicit task (`#docs`) only when needed for onboarding or external users.
