---
name: sdd-hotfix
description: >-
  Urgent production fix path: thin propose/apply/verify/review for a scoped
  incident. Still enforces DB gate, P0-A when security-touched, and secure-review
  if critical. Use when user says hotfix, incidente, prod down, parchito urgente.
---

# sdd-hotfix

Read `../_shared/hooks.md` (DB + Git + Deploy), `../_shared/engineering.md` (P0-A), `../_shared/security-critical.md`.

Thin path — not a license to skip gates.

## Steps

1. **Scope** — one sentence: symptom, blast radius, rollback idea. Confirm with user.
2. **Change folder** — `openspec/changes/hotfix-<short-id>/` with minimal `proposal.md` (Why/What/Criticality/Abuse if critical) + `tasks.md` (few items) + tiny spec if behavior changes.
3. Infer **critical** from surfaces (auth, payments, PII, etc.). Default true if prod data/auth touched.
4. **DB gate** before any live DB write (hooks). Prefer generate-only unless user chooses (2)/(3).
5. **Apply** only listed tasks. Run **P0-A** if critical/`#security`. Context7 for framework APIs.
6. **Verify** against the tiny spec/tasks; note residual risk.
7. **Review** — if critical → **`sdd-secure-review`** (client abuse included) before Git gate.
8. **Git gate** (hooks) — ask commit/push/PR; prefer fast PR to main/hotfix branch per repo norms.
9. Offer **`sdd-deploy`** only if a new image/config must go out; otherwise stop after merge instructions.
10. After calm: `/sdd-sync` + `/sdd-archive` (+ learn) so the hotfix is not tribal knowledge.

## Rules

- No drive-by refactors or feature work.
- Never silent prod deploy or silent remote DB.
- Chat mirrors user language; keep artifacts short.
