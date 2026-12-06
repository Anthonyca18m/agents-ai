# Deploy profiles (SDD kit)

Read from **`sdd-deploy`**. Keep `sdd-deploy/SKILL.md` short — this file holds infer rules and profile details.

## Infer → ask gaps

### Infer first (do not re-ask if clear)

| Signal | How |
| --- | --- |
| `deploy_target`, stack | `openspec/architecture.md` |
| Git host | `git remote -v` → `github.com` / `gitlab.com` / other |
| Local Docker | `Dockerfile*`, `compose*.yml`, `docker-compose*.yml` |
| Existing CI | `.github/workflows/`, `.gitlab-ci.yml` |
| K8s / Argo hints | `k8s/`, `argocd/`, `charts/` (v1: note only) |
| Critical go-live | proposal `critical` + `#go-live` / prod → L2 via `sdd-secure-review` |
| What deploys | current branch vs main / recent commits |

### Ask only missing

1. Env: `staging` | `prod`
2. Runtime: `vps-compose` (default if `vps-docker` / unknown with Docker) | `ci-only` | `none-manual`
3. CI: `github-actions` | `gitlab-ci` | `none` — suggest from remote
4. Registry if building images (GHCR / GitLab registry / Docker Hub / other)
5. Permission to **write** files; remote deploy commands need **separate** explicit OK

### Defaults from signals

| Signal | Default CI |
| --- | --- |
| remote github.com | `github-actions` |
| remote gitlab.com | `gitlab-ci` |
| no git remote / unclear | ask once |
| user wants manual VPS only | `none` |

| `deploy_target` | Guidance |
| --- | --- |
| `vps-docker` | Prefer `vps-compose` |
| `cloud-paas` | Prefer CI build/push; platform deploy notes; no fake K8s |
| `cpanel-shared` | **Warn** — do not force Docker/K8s; PHP/shared checklist or stop |
| `local-only` | Packaging optional; say not for public prod |
| `mobile-stores` | Store release path — not Docker VPS |

## Runtime: `vps-compose`

Templates under `.agents/templates/deploy/` (kit: `templates/deploy/`):

- `Dockerfile.prod.example` → adapt to stack (multi-stage if Node/Go; PHP-FPM+nginx patterns if Laravel)
- `docker-compose.prod.example` → `restart: unless-stopped`, `env_file`, healthcheck, named services
- Update or create `.env.example` prod keys only (no secrets)
- Short deploy notes: tag image, `compose pull && up -d`, rollback = previous tag / `compose` previous

## CI profiles (generate **one** per run)

### `github-actions`

- Path: `.github/workflows/deploy.yml` from `templates/deploy/github-actions-deploy.yml.example`
- Jobs: optional test → build/push image → **deploy job manual** (`workflow_dispatch` and/or `environment: production`)
- Never assume secrets exist; document required secrets as names only

### `gitlab-ci`

- Path: `.gitlab-ci.yml` from `templates/deploy/gitlab-ci.yml.example` (merge carefully if file exists — ask before overwrite)
- `deploy` stage: `when: manual`

### `none`

- No CI files; print SSH + `docker compose` checklist only

### ArgoCD / K8s

**Not in v1.** If user asks: say deferred; do not generate full Application manifests unless a later kit version adds `argocd` profile.

## Official docs (required)

Before writing deploy artifacts, refresh from **current** docs (hooks § Context7 → else fetch official URLs; say which):

| Area | Prefer |
| --- | --- |
| Docker / Compose | docs.docker.com (Dockerfile best practices, Compose file reference for the Compose version in use) |
| GitHub Actions | docs.github.com/actions (workflow syntax, `workflow_dispatch`, environments, `docker/*` actions majors) |
| GitLab CI | docs.gitlab.com CI/CD YAML reference |
| Registry | GHCR / GitLab Container Registry / Docker Hub official push-login docs |
| Base images | Official image tags for the stack (node, php, golang, etc.) — pin digests/tags deliberately |

Kit files under `templates/deploy/` are **starting stubs**, not source of truth. If docs disagree with a stub, **follow the docs**.

## Safety

- Never deploy silently (hooks Deploy + this skill).
- DB migrations on remote → existing **DB gate**.
- Critical prod → L2 checklist in `security-critical.md` via `sdd-secure-review` before calling deploy “ready”.
- Prefer extending existing Dockerfile/compose over duplicate parallel stacks.
