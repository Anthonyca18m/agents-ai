# Deploy templates

Used by **`sdd-deploy`**. Copy/adapt into the **host project** (not the kit). Verify against current official docs before writing.

| File | Destination idea |
| --- | --- |
| `Dockerfile.node.example` | `Dockerfile` (Node/Nest) |
| `Dockerfile.laravel.example` | `Dockerfile` (Laravel PHP-FPM) |
| `Dockerfile.prod.example` | Generic stub if no stack match |
| `docker-compose.prod.example` | `docker-compose.prod.yml` |
| `docker-compose.staging.example` | `docker-compose.staging.yml` |
| `env.prod.example` | `.env.prod` keys on server only |
| `github-actions-deploy.yml.example` | `.github/workflows/deploy.yml` |
| `gitlab-ci.yml.example` | `.gitlab-ci.yml` |

Generate **one** CI profile per deploy run. Pin image tags (SHA/digest). Never commit real secrets.
