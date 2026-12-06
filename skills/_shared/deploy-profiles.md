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

- Stack Dockerfiles: `Dockerfile.node.example`, `Dockerfile.laravel.example`, or generic `Dockerfile.prod.example`
- `docker-compose.prod.example` / `docker-compose.staging.example` — `restart`, `env_file`, healthcheck, log rotation
- `env.prod.example` — keys only (no secrets); require explicit `IMAGE_TAG` (SHA/digest)
- Short deploy notes: tag image, `compose pull && up -d`, rollback = previous tag

## Observability (lite — SME)

Before calling deploy ready, note or add:

| Item | Guidance |
| --- | --- |
| Health | HTTP `/health` (or equivalent) used by HEALTHCHECK |
| Logs | Compose `logging` max-size/max-file (or host journal); no secrets in log lines |
| Errors | App does not leak stacks/PII to clients (align P0-06 / P0-A04) |

No APM/enterprise stack required in v1.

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

## P0 deploy hardening (required for `vps-compose` / CI image builds)

Run **after** official docs + writing/adapting artifacts, **before** calling deploy “ready”.  
Statuses: `MET` | `NOT MET` | `N/A` | `UNVERIFIED` — same rules as `security-critical.md` (evidence `path:line` or short note; no silent pass).

| ID | Control |
| --- | --- |
| P0-D01 | No secrets in image or build context (`.dockerignore` excludes `.env*`; no `COPY` of secret files; CI uses secret names only) |
| P0-D02 | Runtime container runs as **non-root** (`USER` / equivalent) unless N/A justified |
| P0-D03 | Prod base/runtime image **pinned** (specific tag or digest — avoid floating `:latest` for prod runtime) |
| P0-D04 | **HEALTHCHECK** (Dockerfile and/or Compose) for the app service |
| P0-D05 | Prod secrets only via env / secret manager / CI secrets — not committed plaintext in compose/repo |
| P0-D06 | No `privileged: true` / host network / docker.sock mounts unless explicit user OK + note |
| P0-D07 | CI deploy job is **manual** and/or protected environment (if CI profile ≠ `none`) |
| P0-D08 | Official docs consulted this run (Context7 or official URL) — note which |

**Verdict (deploy packaging):**

- Any applicable `NOT MET` → fix before “ready” (or explicit user waiver recorded in chat / change note)
- Only `UNVERIFIED` left → ready only with explicit user OK
- All applicable `MET` / justified `N/A` → packaging OK

Still run **L2** via `sdd-secure-review` when prod + critical / `#go-live` (edge/HTTPS/CORS) — P0-D does not replace L2.

Print a short P0-D table in the go-live checklist output (no separate file required in v1 unless user asks).

## Safety

- Never deploy silently (hooks Deploy + this skill).
- DB migrations on remote → existing **DB gate**.
- Critical prod → L2 checklist in `security-critical.md` via `sdd-secure-review` before calling deploy “ready”.
- Prefer extending existing Dockerfile/compose over duplicate parallel stacks.
- Apply **P0 deploy hardening** above for Docker/CI packaging.
