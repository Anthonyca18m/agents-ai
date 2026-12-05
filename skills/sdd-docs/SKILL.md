---
name: sdd-docs
description: >-
  Generate developer-facing technical documentation PDF and a Bruno API
  collection from openspec + routes. Use when user asks docs técnicas, Bruno,
  API collection, handoff for developers, or tasks tagged #docs for tech docs.
---

# sdd-docs

Read `../_shared/hooks.md` and `../_shared/docs-policy.md`.

**Rule:** openspec (+ implemented routes) = truth. PDF and Bruno are **generated views**.

## When

- User asks for technical docs / Bruno / API handoff, **or**
- `#docs` tech task on a completed change / whole module, **or**
- Offered after sync/archive of a module-complete change (user must confirm).

## Steps

1. Resolve scope: change id and/or capability names under `openspec/specs/`.
2. Collect **only** in-scope surfaces: specs scenarios (summarized), `openspec/architecture.md` paths, real routes/controllers for HTTP method/path/auth.
3. **Bruno collection** — write under `docs/bruno/<scope>/` (or project convention):
   - Copy structure from `.agents/templates/docs/bruno/` when present.
   - One request per endpoint; folders by area (auth, admin, portal…).
   - Auth: document how to set token/cookie (env vars in Bruno — no real secrets).
   - Bodies/examples from FormRequests/DTOs or OpenAPI if the project has it — never invent fields not in code/specs.
4. **Technical PDF** — write markdown draft `docs/technical/<scope>-dev.md` then render PDF if tooling exists:
   - Prefer project script (e.g. Python fpdf / pandoc) if already in repo; else produce `.md` and say PDF needs local render, **or** reuse an existing `scripts/generar_*.py` pattern with user OK.
   - Sections: overview, architecture fit (profile S/M/L), modules touched, API table (method/path/auth), main flows (short), how to run tests, out of scope.
   - Do **not** paste full Given/When/Then blocks; summarize and point to `openspec/specs/…`.
5. Link outputs from proposal or a one-line note in `docs/README.md` if it exists.
6. If `#docs` task exists, check it off when both Bruno + tech doc (md and/or PDF) are done.

## Rules

- No secrets in Bruno/PDF (use `{{token}}` / env placeholders).
- Do not document endpoints that do not exist in code.
- Chat: mirror user language; artifacts for team may follow project language.
- Prefer `rtk` for noisy PDF/build commands when available.
