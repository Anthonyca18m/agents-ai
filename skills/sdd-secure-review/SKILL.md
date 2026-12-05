---
name: sdd-secure-review
description: >-
  Run L1 app security checklist on critical changes (Auth, PII, uploads, payments,
  portal, go-live). Add L2 edge/ops when shipping publicly; suggest L3 external
  review when residual risk is high. Use automatically from sdd-review when
  critical, or when user asks auditoría / security review / WAF checklist.
---

# sdd-secure-review

Read `../_shared/security-critical.md` and `../_shared/engineering.md`.

## Steps

1. Resolve active change id; read proposal (critical flag/reasons), specs, tasks, diff.
2. If not critical and user did not force: say N/A and stop (Layer A only).
3. Run **L1** against touched surfaces; list findings with severity.
4. If `#go-live` / Ship / public deploy implied → run **L2** checklist (no silent infra).
5. If critical/high residual → **L3** one-line suggestion (human/pentest light).
6. Write `openspec/changes/<id>/security-review.md` with verdict `pass` | `fix-required` | `waived-by-user`.
7. If `fix-required`: list fixes; do not tell review to proceed to Git gate.
8. Waiver only on explicit user choice; record it in the file.

## Rules

- No ECC/AgentShield dependency.
- Do not configure WAF/CDN automatically.
- Critical/high block Git gate unless fixed or waived.
