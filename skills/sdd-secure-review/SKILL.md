---
name: sdd-secure-review
description: >-
  Run L1 P0 security checklist on critical changes (Auth, PII, uploads, payments,
  portal, go-live). Add L2 edge/ops when shipping publicly; suggest L3 external
  review when residual risk is high. Write security-review.md with evidence
  (file:line). Use automatically from sdd-review when critical, or when user
  asks auditoría / security review / WAF checklist.
---

# sdd-secure-review

Read `../_shared/security-critical.md` (P0/L2 tables + verdict rules) and `../_shared/engineering.md`.  
Copy structure from `.agents/templates/artifacts/security-review.md` (or kit `templates/artifacts/`).

## Steps

1. Resolve active change id; read proposal (critical flag/reasons, abuse cases), specs, tasks, diff.
2. If not critical and user did not force: say N/A (Layer A only) and stop — do **not** load the full P0 table into a long report.
3. Run **L1** P0-01…P0-08 against **touched** surfaces. Each row: status + **Evidence** (`path:line` and/or test name) or justified `N/A`. No silent pass.
4. If `#go-live` / Ship / public deploy implied → run **L2** L2-01…L2-06 the same way.
5. If critical/high residual → **L3** one-line suggestion (human/pentest light).
6. Compute verdict from `security-critical.md` rules: `pass` | `pass-with-issues` | `fix-required` | `waived-by-user`.
7. Write `openspec/changes/<id>/security-review.md` (from template). Client-showable evidence.
8. If `fix-required`: list fixes; do not tell review to proceed to Git gate.
9. `pass-with-issues`: Git gate only after **explicit user OK** this session.
10. Waiver only on explicit user choice; record named controls in `waiver_note`.

## Rules

- No ECC/AgentShield dependency. No ASVS JSON required.
- Do not configure WAF/CDN automatically.
- Critical/high / `fix-required` block Git gate unless fixed or waived.
- Keep chat short; put detail in the artifact.
