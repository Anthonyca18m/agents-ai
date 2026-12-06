#!/usr/bin/env bash
# audit-kit.sh — lightweight AgentShield-style scan of THIS kit (skills/hooks/templates).
# No dependency on ecc-agentshield. Exit 2 on critical findings, 1 on high, 0 if clean/warn-only.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

crit=0
high=0
warn=0
pass=0

note() { echo "  [$1] $2"; }

echo "==> audit-kit (agents-ai)"
echo "    root: $ROOT"

# --- Critical: secret-like patterns in kit source (not .env examples) ---
SECRET_RE='(api[_-]?key|secret|password|token)\s*[:=]\s*['\''\"]?[A-Za-z0-9_\-]{16,}'
if grep -RInE -i --include='*.md' --include='*.sh' --include='*.yaml' --exclude-dir='.git' \
  "$SECRET_RE" skills templates scripts bootstrap.sh README.md 2>/dev/null | grep -v 'example\|placeholder\|sk-proj-xxxxx\|YOUR_\|<.*>' >/tmp/audit-kit-secrets.$$ 2>/dev/null; then
  while IFS= read -r line; do
    note CRIT "possible secret: $line"
    crit=$((crit + 1))
  done </tmp/audit-kit-secrets.$$
else
  note PASS "no obvious hardcoded secrets"
  pass=$((pass + 1))
fi
rm -f /tmp/audit-kit-secrets.$$

# --- High: every sdd-* must have SKILL.md with name + description ---
shopt -s nullglob
for d in skills/sdd-*; do
  [[ -d "$d" ]] || continue
  name="$(basename "$d")"
  f="$d/SKILL.md"
  if [[ ! -f "$f" ]]; then
    note HIGH "missing SKILL.md: $name"
    high=$((high + 1))
    continue
  fi
  if ! grep -q '^name:' "$f"; then
    note HIGH "missing frontmatter name: $name"
    high=$((high + 1))
  fi
  if ! grep -q '^description:' "$f"; then
    note HIGH "missing frontmatter description: $name"
    high=$((high + 1))
  fi
  # Command name stability
  if [[ "$(grep -m1 '^name:' "$f" | sed 's/name:[[:space:]]*//')" != "$name" ]]; then
    note WARN "name field != folder ($name)"
    warn=$((warn + 1))
  else
    pass=$((pass + 1))
  fi
done
shopt -u nullglob

# --- High: required shared policies ---
for f in skills/_shared/hooks.md skills/_shared/engineering.md skills/_shared/security-critical.md \
  skills/_shared/architecture-profiles.md skills/_shared/host-agents.md skills/_shared/instruction-files.md \
  skills/_shared/docs-policy.md skills/_shared/deploy-profiles.md; do
  if [[ ! -f "$f" ]]; then
    note HIGH "missing shared policy: $f"
    high=$((high + 1))
  else
    pass=$((pass + 1))
  fi
done

# --- Warn: raw http:// links (prefer https) ---
if grep -RIn --include='*.md' 'http://' skills templates README.md 2>/dev/null | grep -v 'https://\|localhost\|127\.0\.0\.1' >/tmp/audit-kit-http.$$ 2>/dev/null; then
  while IFS= read -r line; do
    note WARN "insecure http link: $line"
    warn=$((warn + 1))
  done </tmp/audit-kit-http.$$
else
  note PASS "no insecure http:// links in kit markdown"
  pass=$((pass + 1))
fi
rm -f /tmp/audit-kit-http.$$

# --- Warn: VERSION / CHANGELOG present ---
if [[ ! -f VERSION ]]; then
  note WARN "missing VERSION"
  warn=$((warn + 1))
else
  note PASS "VERSION=$(tr -d '[:space:]' < VERSION)"
  pass=$((pass + 1))
fi
if [[ ! -f CHANGELOG.md ]]; then
  note WARN "missing CHANGELOG.md"
  warn=$((warn + 1))
else
  pass=$((pass + 1))
fi

# --- Run smoke ---
if ./scripts/smoke-kit.sh >/tmp/audit-kit-smoke.$$ 2>&1; then
  note PASS "smoke-kit OK"
  pass=$((pass + 1))
else
  note HIGH "smoke-kit FAILED"
  high=$((high + 1))
  cat /tmp/audit-kit-smoke.$$
fi
rm -f /tmp/audit-kit-smoke.$$

# --- Grade ---
if [[ "$crit" -gt 0 ]]; then
  grade=F
elif [[ "$high" -gt 2 ]]; then
  grade=D
elif [[ "$high" -gt 0 ]]; then
  grade=C
elif [[ "$warn" -gt 3 ]]; then
  grade=B
else
  grade=A
fi

echo ""
echo "Summary: pass=$pass warn=$warn high=$high crit=$crit  grade=$grade"
echo "Version: $(tr -d '[:space:]' < VERSION 2>/dev/null || echo unknown)"

if [[ "$crit" -gt 0 ]]; then
  exit 2
fi
if [[ "$high" -gt 0 ]]; then
  exit 1
fi
exit 0
