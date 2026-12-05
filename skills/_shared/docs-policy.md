# Specs vs documentation (no redundancy)

## Default

| Artifact | Audience | Role |
| --- | --- | --- |
| `openspec/changes/…/specs/` + `openspec/specs/` | Agent + team | **Source of truth** for behavior (Given/When/Then) |
| `design.md` | Agent + team | Architecture only when non-obvious |
| `proposal.md` | Team | Why / what / out of scope |
| Generated docs (PDF / Bruno) | Humans | **Views** derived from openspec — never a second truth |

**Do not** invent behavior in manuals or Bruno that is not in openspec/code.

## Generated views (preferred)

| Skill | Output | Audience |
| --- | --- | --- |
| **`sdd-docs`** | Technical PDF (or md→PDF) + Bruno API collection for touched endpoints | Other developers |
| **`sdd-manual`** | Non-technical user/operator PDF | Clients / end users |

### Rules for generated views

1. **Source:** `openspec/specs/` + active/archived change + routes/code for request/response shapes.
2. **When:** user asks, or tasks tagged `#docs`, or after a **whole module** is synced (ask once in review/archive — do not auto-spam PDFs every small change).
3. **Where:** project `docs/` (e.g. `docs/technical/`, `docs/bruno/`, `docs/manuals/`). Link from proposal or README; do not duplicate Given/When/Then verbatim as a parallel spec.
4. **Regenerate** when the change that owns the surface is updated — mark stale if openspec moved and PDF was not rebuilt.
5. One audience per artifact (tech **or** user) — never one PDF that tries to be both.

## When extra docs are OK without `#docs`

Only if the user explicitly asks for a one-off export.

## Module-complete heuristic

“Whole module” complete → ensure **canonical specs** are synced (`sdd-sync`). Then **ask** whether to run `sdd-docs` and/or `sdd-manual`. Extra human docs = **optional**, explicit `#docs` or user OK.
