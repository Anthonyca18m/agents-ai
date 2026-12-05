#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
fail=0
req=(
  skills/_shared/architecture-profiles.md
  skills/_shared/security-critical.md
  skills/sdd-secure-review/SKILL.md
  templates/architecture/architecture.md
  templates/architecture/snippets/laravel-s.md
  templates/architecture/snippets/nest-s.md
  templates/architecture/snippets/react-feature.md
  templates/architecture/snippets/flutter-feature.md
)
for f in "${req[@]}"; do
  if [[ ! -f "$f" ]]; then echo "MISSING $f"; fail=1; fi
done
grep -q 'sdd-secure-review' skills/sdd-review/SKILL.md || { echo "review missing secure-review"; fail=1; }
grep -q 'deploy' skills/sdd-new-project/SKILL.md || { echo "new-project missing deploy-first"; fail=1; }
grep -q 'Criticality' templates/artifacts/proposal.md || { echo "proposal missing Criticality"; fail=1; }
grep -q 'Critical security gate' skills/_shared/hooks.md || { echo "hooks missing critical gate"; fail=1; }
bash -n bootstrap.sh || fail=1
if [[ "$fail" -ne 0 ]]; then echo SMOKE_FAIL; exit 1; fi
echo SMOKE_OK
