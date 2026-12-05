# Critical security gate (SDD kit)

Layer A (every change): `engineering.md` + `#security` tasks.  
Layer B (critical only): skill `sdd-secure-review` before Git gate.

## Critical surfaces (default)

Auth/sessions/tokens; AuthZ/multi-tenant/portal tokens; PII/customer identity; payments; uploads; public webhooks/unauthenticated mutating endpoints; privileged admin; `#go-live` / public first ship.

Non-critical: theme, copy, layout, refactors with no new trust boundary.

Optional override: `openspec/config.yaml` → `security.critical_surfaces` (extend/narrow).

## Levels

- **L1 App** (always if critical): secrets, validation, injection, AuthN/Z+IDOR, XSS/CSRF as applicable, rate limits on public/mutating endpoints, error leakage, log redaction, obvious dependency risk — on **touched** surfaces
- **L2 Edge/ops** (critical AND go-live/ship/public): HTTPS, headers, CORS, edge rate limit, WAF/CDN if host has it, backups/cron, prod secrets — checklist only, no silent infra
- **L3 External**: suggest human AppSec/light pentest when residual risk high; do not execute

## Outcomes

`pass` | `fix-required` | `waived-by-user`  
Record in `openspec/changes/<id>/security-review.md`.  
Critical/high findings block Git gate unless fixed or explicitly waived.
