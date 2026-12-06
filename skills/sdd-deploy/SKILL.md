---
name: sdd-deploy
description: >-
  Prepare production packaging from local Docker: harden Dockerfile/compose,
  add one CI profile (GitHub Actions or GitLab CI), and a go-live checklist.
  Infer context from architecture.md and git; ask only gaps. Use when user says
  deploy, ship, go-live, listo para producción, or after review when deploy is
  implied. Never deploy silently.
---

# sdd-deploy

Read `../_shared/deploy-profiles.md`, `../_shared/hooks.md` (Deploy + DB gate + **Context7**), `../_shared/architecture-profiles.md`, and `../_shared/security-critical.md` (L2 if prod/critical).  
Templates: `.agents/templates/deploy/` (fallback kit `templates/deploy/`) — **examples only**; verify against current official docs before writing.

## Steps

1. **Infer** (do not interview blindly) — architecture.md, `git remote`, Dockerfile/compose, existing CI, active change, critical/L2 status. Summarize in 3–6 bullets.
2. **Ask gaps only** — env (staging/prod), runtime (`vps-compose` default when apt), CI (`github-actions` | `gitlab-ci` | `none` from remote), registry if needed, OK to write files.
3. If `cpanel-shared` (or incompatible): warn; do not force Docker/K8s.
4. If prod + critical / `#go-live`: ensure **`sdd-secure-review` L2** done or run it before calling deploy ready.
5. **Official docs first** — before writing/adapting deploy files, follow hooks § Context7 (or official-docs fallback) for the tools you will touch: Docker / Compose, GitHub Actions or GitLab CI, registry (GHCR/etc.), and stack runtime image tags. Do **not** invent current workflow syntax or base images from memory. Say briefly which docs you used.
6. **Plan** files to add/change from templates (one CI profile only), adjusted to those docs. If overwriting existing CI/compose, confirm first.
7. With user OK → write artifacts; adapt to stack (Laravel/Nest/Go/etc. from architecture.md). Apply hardening from docs + **P0-D** table in `deploy-profiles.md`.
8. **P0 deploy hardening** — evaluate P0-D01…P0-D08 with status + evidence; fix `NOT MET` or get explicit waiver before “ready”. Include **observability lite** (health + log rotation; see `deploy-profiles.md`).
9. Prefer stack Dockerfile (`Dockerfile.node.example` / `Dockerfile.laravel.example`) and `docker-compose.staging.example` when env is staging.
10. Print **go-live checklist** (build → tag/push → server pull/up → DB gate for migrations → smoke URL → rollback) **including the P0-D table**. Mark which remote steps need explicit OK.
11. Stop. Do **not** SSH/kubectl/compose against prod unless user explicitly authorizes that step now.
12. Persist optional fields on `openspec/architecture.md` when useful: `deploy_runtime`, `deploy_ci` (so next run asks less).
13. Next: archive/docs if pending, or stop.

## Rules

- Option 2: prepare + guide — not an autonomous prod operator.
- **Always** prefer current official docs (Context7 → else official URL fetch) over kit template memory.
- **P0-D** hardening required for Docker/CI packaging; L2 secure-review still required on critical prod go-live.
- Load only the chosen CI profile (token-lean).
- ArgoCD/K8s: not in v1 — say so if asked.
- Chat mirrors user language; kit files stay English.
- No secrets in files or chat.
