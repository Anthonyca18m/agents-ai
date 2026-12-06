# Engineering bar (security, style, DoD)

Read with `_shared/hooks.md` during **propose**, **apply**, and **verify**. Keep chat short; enforce in artifacts and code.

Stack-agnostic: prefer **this repo’s** existing patterns over generic advice. Use Context7 for framework APIs; use this file for product quality.

## Security (app)

Default: treat every new endpoint, form, job, and file upload as untrusted input.

- **Secrets:** never hardcode API keys, tokens, passwords, or connection strings. Use env / secret manager already in the project. Never commit `.env` or paste secrets into specs/chat.
- **Logs:** do not log tokens, passwords, full card/PII, or auth headers. Redact when unsure.
- **Input:** validate/sanitize at boundaries (API, forms, CLI). Prefer allowlists over blind string concat into SQL/shell/HTML.
- **AuthZ:** new or changed routes must state who can call them; deny by default if the app already uses auth.
- **Dangerous “just for now”:** do not disable auth, TLS verification, CSRF, or CORS lockdown in committed code without explicit user OK and a task to restore.
- **Dependencies:** avoid adding packages for trivial one-liners; if adding, prefer well-known maintained libs already aligned with the stack.
- **Tasks:** tag sensitive work `#security` in `tasks.md` (auth, crypto, uploads, payments, personal data, admin).

## P0 apply (mini — while coding)

Run in **`sdd-apply`** before claiming the apply slice done when **any** of: proposal `critical: true`, ≥1 `#security` task, or the diff touches critical surfaces (`security-critical.md`).  
Statuses: `MET` | `NOT MET` | `N/A` — one evidence hint each (`path:line` or “N/A: …”). Does **not** replace full `sdd-secure-review` at review.

| ID | Control |
| --- | --- |
| P0-A01 | No secrets/credentials in the code or diff (use env / secret manager) |
| P0-A02 | New/changed protected routes have AuthN/AuthZ (who can call; deny-by-default if app has auth) |
| P0-A03 | Untrusted input validated/sanitized at the boundary (API/form/job/upload touched) |
| P0-A04 | Logs/errors do not dump tokens, passwords, full PII, or auth headers |
| P0-A05 | No committed “disable auth/TLS/CSRF/CORS lockdown just for now” without explicit user OK + restore task |

Any applicable `NOT MET` → fix before apply “done” (or explicit user waiver this session). Print a 5-row mini table in chat (keep short).

## Architecture source of truth

- Prefer **`openspec/architecture.md`** when present (deploy target, stack, profile S/M/L, folder recipe). See `architecture-profiles.md`.
- Greenfield: create architecture.md in `sdd-new-project` / `sdd-onboard` before first feature apply.
- Composition: front/Flutter screens compose components/widgets; back uses capability modules and small use-cases — no god-services or copy-paste blocks.

## Critical changes

- Surfaces in `security-critical.md` → proposal `critical: true` and `#security` tasks.
- `sdd-review` must run **`sdd-secure-review`** before Git gate (L1 P0 + evidence; L2 on ship/public). Verdicts: `pass` | `pass-with-issues` | `fix-required` | `waived-by-user` — see `security-critical.md`.

## Repo style & patterns

- **Match neighbors:** same folder layout, naming, error shape, test style, and import conventions as nearby files. Prefer graphify + existing code over inventing a new layer. When architecture.md exists, it wins over improvisation.
- **Formatters/linters:** if the repo has ESLint, Prettier, Biome, PHP-CS-Fixer, Ruff, etc., run or respect them before calling apply “done”. Do not fight project config.
- **Types:** honor existing TypeScript/PHPStan/mypy strictness; do not weaken types to silence errors without user OK.
- **Comments:** only when intent is non-obvious; no narrating what the code already says.
- **Scope:** no drive-by refactors unrelated to the change.

## Propose checklist (add to proposal / design when relevant)

- Security notes for the change (or “N/A — no new trust boundary”).
- Back ↔ front contract if APIs change (`#breaking` on tasks that break clients).
- Rollback / feature-flag need if deploy risk is high.
- Tag tasks: `#db`, `#security`, `#breaking`, `#test`, `#docs` as needed.
- Cross-repo contract note if API changes (see hooks).
- Docs: follow `docs-policy.md` — specs first; optional generated views via `sdd-docs` / `sdd-manual` (`#docs`).

## Tests (explicit in apply)

- Add/update tests for behavior you change when the repo already tests that layer; mark tasks `#test`.
- Run the project’s test command (prefer `rtk`) before claiming apply done.
- TDD optional: if user or repo already works red→green, follow that; do not force TDD everywhere.

## Definition of Done (verify + review)

Before handoff as complete:

1. Tasks checked; spec scenarios addressed or gaps listed.
2. `#test` / relevant tests pass (or user waived / no harness).
3. Lint / typecheck / format for touched stack — clean or explicitly waived.
4. No secrets or `.env` values in the diff.
5. `#security` / `#db` gates respected; if critical/`#security`, **P0-A** mini check done in apply.
6. `graphify update .` (code-only) after change completion — see hooks.
7. Then **`sdd-review`** → Git gate (ask commit/push/PR). Do not skip to silent git.

If any item fails: list gaps; do not silent-green verify.
