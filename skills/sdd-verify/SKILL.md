---
name: sdd-verify
description: >-
  Check implementation against the active change's tasks and specs; list gaps.
  Use when verifying a change, reviewing done work against the plan, or before sync.
---

# sdd-verify

Read `../_shared/hooks.md` and `../_shared/engineering.md` (DoD + security). Prefer graphify query if available for impacted areas.

## Steps

1. Load active change artifacts + relevant code.
2. For each task: done / partial / missing (with evidence).
3. For each spec scenario: satisfied / not / unclear.
4. Run **Definition of Done** from `engineering.md` (tests, lint/types, no secrets, `#security`/`#db`, P0-A if critical/`#security`, graphify).
5. If `openspec/architecture.md` exists: check layers match profile (no business logic in controllers in the diff); list obvious duplicated use-case/UI blocks as gaps.
6. If proposal `critical: true` (or critical surfaces): note that **`sdd-secure-review` is still required at review** before Git gate. If `security-review.md` already exists, mention its verdict (still re-check at review if diff grew).
7. List gaps and recommended fixes (update tasks or more apply). Do **not** mark clean if DoD fails.
8. If verify is **clean** (change complete in this chat) and graphify was not refreshed at end of apply: run **`graphify update .`** (code-only) now so the next spec iteration is not stale.
9. Do **not** archive or git. If clean → **`/sdd-review`** (then sync). Else fix via apply/update.

## Rules

- Non-destructive analysis.
- Do not silently rewrite specs to match buggy code; flag drift.
