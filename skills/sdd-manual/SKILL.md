---
name: sdd-manual
description: >-
  Generate a non-technical user/operator PDF manual from openspec product
  behavior. Use when user asks manual de usuario, PDF para cliente, guía no
  técnica, or #docs user-manual tasks.
---

# sdd-manual

Read `../_shared/hooks.md` and `../_shared/docs-policy.md`.

**Rule:** openspec = truth. The manual is a **generated view** for humans who will not read specs.

## When

- User asks for a user/operator manual PDF, **or**
- `#docs` user-manual task, **or**
- Offered after module-complete sync/archive (user must confirm).

## Steps

1. Resolve product scope from `openspec/specs/` (+ change if any): who the actors are (admin, client portal, etc.).
2. Draft plain-language outline (no jargon unless the audience already uses it):
   - What the product does
   - How to sign in / open the portal link
   - Main tasks (step-by-step)
   - What the traffic lights / statuses mean (if any)
   - What users cannot do (limits)
   - How to get help / contact
3. Write `docs/manuals/<product>-user.md` (or project `docs/` convention), then render PDF:
   - Prefer existing project PDF script (e.g. `scripts/generar_*manual*.py`); else create a small generator with user OK, or leave `.md` + note.
4. Keep tone non-technical; never dump API paths, SQL, or Given/When/Then.
5. If behavior is ambiguous in openspec, **ask** — do not invent product rules in the manual.
6. Check off `#docs` user-manual task when PDF (or agreed md) is done.

## Rules

- One audience: end users / operators — not developers (use `sdd-docs` for that).
- No secrets, no internal server paths, no stack names unless the user needs them.
- Regenerate when the owning module’s openspec changes and the user cares about the manual.
- Chat: mirror user language; manual language = project/client language (often Spanish for local clients).
