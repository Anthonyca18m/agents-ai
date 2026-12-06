# Critical security gate (SDD kit)

Layer A (every change): `engineering.md` + `#security` tasks.  
Layer B (critical only): skill `sdd-secure-review` before Git gate — load **this file** for P0/L2 tables (keep propose/apply light).

## Critical surfaces (default)

Auth/sessions/tokens; AuthZ/multi-tenant/portal tokens; PII/customer identity; payments; uploads; public webhooks/unauthenticated mutating endpoints; privileged admin; `#go-live` / public first ship.

Non-critical: theme, copy, layout, refactors with no new trust boundary.

Optional override: `openspec/config.yaml` → `security.critical_surfaces` (extend/narrow).

## Levels

- **L1 App** (always if critical): P0 table below on **touched** surfaces
- **L2 Edge/ops** (critical AND go-live/public deploy): L2 table below — checklist only, no silent infra
- **L3 External**: suggest human AppSec/light pentest when residual risk high; do not execute

## Statuses (per control)

`MET` | `NOT MET` | `N/A` | `UNVERIFIED`

- `MET` requires evidence: `path:line` and/or test name
- `N/A` requires a one-line reason
- Missing evidence on an applicable control → `NOT MET` or `UNVERIFIED` (never silent pass)

## L1 P0 checklist

| ID | Control | Typical evidence |
| --- | --- | --- |
| P0-01 | No secrets/credentials in diff or committed config | Diff scan; env/secret manager pattern |
| P0-02 | AuthN on new/changed protected endpoints | Middleware/guard/`file:line` |
| P0-03 | AuthZ / IDOR — cannot act on another subject’s id | Policy/query scope + preferably a negative test |
| P0-04 | Input validation at boundary (injection: SQL/shell/HTML) | Validator/DTO/prepared statements |
| P0-05 | Uploads: type, size, storage path hardened (if uploads touched) | Config + handler lines; else N/A |
| P0-06 | Errors/logs do not leak secrets/PII/stack to clients | Error handler / log calls |
| P0-07 | Rate limit or equivalent on public/mutating endpoints (or N/A justified) | Middleware/gateway note |
| P0-08 | XSS/CSRF controls if cookie-session or HTML UI touched | CSRF token / SameSite / escape; else N/A |
| P0-09 | **UI is not the security boundary** — sensitive rules enforced on the server (or N/A if no UI / back-only with no client trust) | Server policy/validator/`file:line`; not “front hides the button” |
| P0-10 | **All client input untrusted** — body/query/headers/files/hidden fields/role flags/prices/ids from the client are re-checked or ignored server-side | DTO/FormRequest/guards; no trust of client-only claims |

## Client abuse lens (required in L1 secure-review)

Assume a hostile or careless **end user** (and anyone who can call the API without using your UI).

In `security-review.md` § **Client abuse**, list **2–5** concrete behaviors, each with expected deny/mitigation + evidence:

Examples (pick what fits the change):

- Skip / reorder UI steps; submit API directly (curl/Postman/Burp)
- Change ids in URL/body (IDOR / horizontal privilege)
- Tamper hidden fields, disabled inputs, client-only “role”, price, quantity, discounts
- Replay / double-submit mutating requests
- Upload unexpected type/size/name; XSS payload in text fields
- Use another user’s token/session if obtainable

Front-only change: still ask what the **back already receives** for those flows; if sibling back not in scope, mark residual and `#breaking` / follow-up if needed.  
Back-only change: abuse cases focus on **what the back receives**, not only happy-path UI.

## L2 checklist (go-live only)

| ID | Control |
| --- | --- |
| L2-01 | HTTPS / TLS termination expected in target deploy |
| L2-02 | Security headers baseline noted or present (at least one of CSP/XFO/HSTS as applicable) |
| L2-03 | CORS not `*` with credentials on sensitive APIs |
| L2-04 | Prod secrets not in repo; rotation/owner known |
| L2-05 | Backup/cron destructive jobs reviewed if touched |
| L2-06 | WAF/CDN: note if host has it; gaps listed — **no silent config** |

## Verdict rules

Overall verdict in `openspec/changes/<id>/security-review.md`:

| Verdict | When | Git gate |
| --- | --- | --- |
| `pass` | All applicable P0/(L2) are `MET` or justified `N/A` | Allowed |
| `pass-with-issues` | No `NOT MET`, but ≥1 applicable `UNVERIFIED` | Only with **explicit user OK** this session |
| `fix-required` | Any applicable `NOT MET` | Blocked until fixed or waived |
| `waived-by-user` | User explicitly waives named controls/findings | Allowed; record waiver in file |

L2 on go-live uses the same severity rules as P0.

## Outcomes / artifact

Record in `openspec/changes/<id>/security-review.md` (template: `templates/artifacts/security-review.md`).  
Critical/high / `fix-required` block Git gate unless fixed or explicitly waived.
