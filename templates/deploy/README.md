# Deploy templates

Used by **`sdd-deploy`**. Copy/adapt into the **host project** (not the kit).

| File | Destination idea |
| --- | --- |
| `Dockerfile.prod.example` | `Dockerfile` or `Dockerfile.prod` |
| `docker-compose.prod.example` | `docker-compose.prod.yml` |
| `github-actions-deploy.yml.example` | `.github/workflows/deploy.yml` |
| `gitlab-ci.yml.example` | `.gitlab-ci.yml` |

Generate **one** CI profile per deploy run. Never commit real secrets.
