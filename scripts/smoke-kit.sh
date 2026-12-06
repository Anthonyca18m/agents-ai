#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
fail=0
req=(
  skills/_shared/architecture-profiles.md
  skills/_shared/security-critical.md
  skills/_shared/host-agents.md
  skills/sdd-secure-review/SKILL.md
  templates/artifacts/security-review.md
  templates/architecture/architecture.md
  templates/architecture/snippets/laravel-s.md
  templates/architecture/snippets/nest-s.md
  templates/architecture/snippets/spring-s.md
  templates/architecture/snippets/go-s.md
  templates/architecture/snippets/react-feature.md
  templates/architecture/snippets/vue-feature.md
  templates/architecture/snippets/angular-feature.md
  templates/architecture/snippets/flutter-feature.md
  templates/project-root/CLAUDE.md
  templates/project-root/AGENTS.md
  templates/project-root/GEMINI.md
  skills/sdd-learn/SKILL.md
  skills/sdd-kit-audit/SKILL.md
  skills/sdd-docs/SKILL.md
  skills/sdd-manual/SKILL.md
  skills/sdd-deploy/SKILL.md
  skills/sdd-hotfix/SKILL.md
  skills/_shared/instruction-files.md
  skills/_shared/docs-policy.md
  skills/_shared/deploy-profiles.md
  templates/docs/bruno/collection.bru.example
  templates/docs/technical-dev.md.example
  templates/docs/user-manual.md.example
  templates/deploy/Dockerfile.prod.example
  templates/deploy/Dockerfile.node.example
  templates/deploy/Dockerfile.laravel.example
  templates/deploy/docker-compose.prod.example
  templates/deploy/docker-compose.staging.example
  templates/deploy/env.prod.example
  templates/deploy/github-actions-deploy.yml.example
  templates/deploy/gitlab-ci.yml.example
  .github/workflows/kit-ci.yml
  VERSION
  CHANGELOG.md
)

for f in "${req[@]}"; do
  if [[ ! -f "$f" ]]; then echo "MISSING $f"; fail=1; fi
done
grep -q 'sdd-secure-review' skills/sdd-review/SKILL.md || { echo "review missing secure-review"; fail=1; }
grep -q 'pass-with-issues' skills/sdd-review/SKILL.md || { echo "review missing pass-with-issues"; fail=1; }
grep -q 'P0-01' skills/_shared/security-critical.md || { echo "security-critical missing P0-01"; fail=1; }
grep -q 'L2-01' skills/_shared/security-critical.md || { echo "security-critical missing L2-01"; fail=1; }
grep -q 'Evidence' skills/sdd-secure-review/SKILL.md || { echo "secure-review missing Evidence"; fail=1; }
grep -q 'Abuse cases' templates/artifacts/proposal.md || { echo "proposal missing Abuse cases"; fail=1; }
grep -q 'Abuse cases' skills/sdd-propose/SKILL.md || { echo "propose missing Abuse cases"; fail=1; }
grep -q 'verdict:' templates/artifacts/security-review.md || { echo "security-review template missing verdict"; fail=1; }
grep -q 'Agent hosts' skills/sdd-new-project/SKILL.md || { echo "new-project missing agent hosts"; fail=1; }
grep -q 'Criticality' templates/artifacts/proposal.md || { echo "proposal missing Criticality"; fail=1; }
grep -q 'Critical security gate' skills/_shared/hooks.md || { echo "hooks missing critical gate"; fail=1; }
grep -q 'Host agents' skills/_shared/hooks.md || { echo "hooks missing host agents"; fail=1; }
grep -q 'Language (tokens' skills/_shared/hooks.md || { echo "hooks missing language policy"; fail=1; }
grep -q 'Learn-on-archive' skills/_shared/hooks.md || { echo "hooks missing learn-on-archive"; fail=1; }
grep -q 'sdd-learn' skills/sdd-archive/SKILL.md || { echo "archive missing sdd-learn"; fail=1; }
grep -q 'sdd-docs' skills/sdd-review/SKILL.md || { echo "review missing sdd-docs offer"; fail=1; }
grep -q 'sdd-manual' skills/sdd-guide/SKILL.md || { echo "guide missing sdd-manual"; fail=1; }
grep -q 'sdd-deploy' skills/sdd-guide/SKILL.md || { echo "guide missing sdd-deploy"; fail=1; }
grep -q 'sdd-hotfix' skills/sdd-guide/SKILL.md || { echo "guide missing sdd-hotfix"; fail=1; }
grep -q 'sdd-deploy' skills/sdd-review/SKILL.md || { echo "review missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' skills/sdd-archive/SKILL.md || { echo "archive missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' skills/_shared/hooks.md || { echo "hooks missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' templates/project-root/AGENTS.md || { echo "AGENTS missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' templates/project-root/CLAUDE.md || { echo "CLAUDE missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' templates/project-root/GEMINI.md || { echo "GEMINI missing sdd-deploy"; fail=1; }
grep -q 'sdd-deploy' templates/project-root/rules/sdd-core.md || { echo "sdd-core missing sdd-deploy"; fail=1; }
grep -q '\.claude/' templates/project-root/GEMINI.md || { echo "GEMINI missing .claude ignore note"; fail=1; }
grep -q 'Security refresh' skills/sdd-update/SKILL.md || { echo "sdd-update missing Security refresh"; fail=1; }
grep -q 'P0-A05' skills/_shared/engineering.md || { echo "engineering missing P0-A05"; fail=1; }
grep -q 'P0-D08' skills/_shared/deploy-profiles.md || { echo "deploy-profiles missing P0-D08"; fail=1; }
grep -q 'Observability' skills/_shared/deploy-profiles.md || { echo "deploy-profiles missing Observability"; fail=1; }
grep -q 'deploy_ci' templates/architecture/architecture.md || { echo "architecture missing deploy_ci"; fail=1; }
grep -q 'IMAGE_TAG' templates/deploy/docker-compose.prod.example || { echo "compose.prod missing IMAGE_TAG"; fail=1; }
# Fail if prod image tag :latest is pushed (allow github runner ubuntu-latest)
if grep -E 'IMAGE_NAME.*:latest|:[a-zA-Z0-9._-]+:latest|"\$IMAGE_NAME:latest"' templates/deploy/github-actions-deploy.yml.example templates/deploy/gitlab-ci.yml.example 2>/dev/null | grep -vq ubuntu-latest; then
  echo "CI examples still push image :latest tag"; fail=1
fi
if grep -q 'IMAGE_TAG:-latest' templates/deploy/docker-compose.prod.example; then
  echo "compose.prod defaults IMAGE_TAG to latest"; fail=1
fi
grep -q 'Infer first' skills/_shared/deploy-profiles.md || { echo "deploy-profiles missing Infer first"; fail=1; }
grep -q 'github-actions' skills/sdd-deploy/SKILL.md || { echo "sdd-deploy missing github-actions"; fail=1; }
grep -q 'Official docs first' skills/sdd-deploy/SKILL.md || { echo "sdd-deploy missing Official docs first"; fail=1; }
grep -q 'Official docs (required)' skills/_shared/deploy-profiles.md || { echo "deploy-profiles missing Official docs"; fail=1; }
grep -q 'P0-D01' skills/_shared/deploy-profiles.md || { echo "deploy-profiles missing P0-D01"; fail=1; }
grep -q 'P0-A01' skills/_shared/engineering.md || { echo "engineering missing P0-A01"; fail=1; }
grep -q 'P0-09' skills/_shared/security-critical.md || { echo "security-critical missing P0-09"; fail=1; }
grep -q 'P0-10' skills/_shared/security-critical.md || { echo "security-critical missing P0-10"; fail=1; }
grep -q 'Client abuse' skills/sdd-secure-review/SKILL.md || { echo "secure-review missing Client abuse"; fail=1; }
grep -q 'Client abuse' templates/artifacts/security-review.md || { echo "security-review template missing Client abuse"; fail=1; }
grep -q 'P0 apply (mini)' skills/sdd-apply/SKILL.md || { echo "sdd-apply missing P0 apply mini"; fail=1; }
grep -q 'P0 deploy hardening' skills/sdd-deploy/SKILL.md || { echo "sdd-deploy missing P0 deploy hardening"; fail=1; }
grep -q 'Also use during' skills/_shared/hooks.md && grep -q 'sdd-deploy' skills/_shared/hooks.md || { echo "hooks Context7 missing sdd-deploy note"; fail=1; }
grep -q 'deploy_runtime' templates/architecture/architecture.md || { echo "architecture missing deploy_runtime"; fail=1; }
grep -qE 'for t in .*deploy' bootstrap.sh || { echo "bootstrap missing deploy templates loop"; fail=1; }
grep -q 'Generated views' skills/_shared/docs-policy.md || { echo "docs-policy missing generated views"; fail=1; }
grep -q 'sdd-guide' skills/sdd-guide/SKILL.md || { echo "sdd-guide name changed"; fail=1; }
grep -q -- '--hosts' bootstrap.sh || { echo "bootstrap missing --hosts"; fail=1; }
grep -q 'autoskills_agents_from_hosts' bootstrap.sh || { echo "bootstrap missing autoskills host map"; fail=1; }
grep -q 'codex' bootstrap.sh || { echo "bootstrap missing codex host"; fail=1; }
grep -q 'codex' skills/_shared/host-agents.md || { echo "host-agents missing codex"; fail=1; }
grep -q 'Codex' skills/sdd-new-project/SKILL.md || { echo "new-project missing Codex"; fail=1; }
grep -q '\.claude/' templates/gitignore-snippets/host-project-sdd.gitignore || { echo "gitignore missing .claude/"; fail=1; }
bash -n bootstrap.sh || fail=1
if [[ "$fail" -ne 0 ]]; then echo SMOKE_FAIL; exit 1; fi
echo SMOKE_OK
