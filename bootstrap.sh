#!/usr/bin/env bash
# bootstrap.sh — install SDD kit into a target project (back OR front = one project root)
#
# Intended layout:
#   agent-sdd/                 # this kit (own repo eventually)
#   my-product-back/           # bootstrap once
#   my-product-front/          # bootstrap once (separate openspec/)
#
# Usage:
#   ./bootstrap.sh [dest] [--yes] [--skip-autoskills] [--force-agents-md]
#
# dest                 Project root (default: .)
# --yes                autoskills -y
# --skip-autoskills    skills + openspec + AGENTS/GEMINI only
# --force-agents-md    overwrite AGENTS.md + GEMINI.md from templates
#
# Cursor + Antigravity: same .agents/skills. Also seeds GEMINI.md and .agents/rules/.

set -euo pipefail

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="."
YES=0
SKIP_AUTOSKILLS=0
FORCE_AGENTS_MD=0

for arg in "$@"; do
  case "$arg" in
    --yes|-y) YES=1 ;;
    --skip-autoskills) SKIP_AUTOSKILLS=1 ;;
    --force-agents-md) FORCE_AGENTS_MD=1 ;;
    -h|--help)
      sed -n '2,18p' "$0"
      exit 0
      ;;
    *)
      if [[ "$arg" == -* ]]; then
        echo "Unknown option: $arg" >&2
        exit 1
      fi
      DEST="$arg"
      ;;
  esac
done

mkdir -p "$DEST"
DEST="$(cd "$DEST" && pwd)"

echo "==> SDD kit bootstrap"
echo "    kit:  $KIT_ROOT"
echo "    dest: $DEST"

# Installing into the kit folder itself would rm+cp over the same paths (self-wipe).
if [[ "$DEST" == "$KIT_ROOT" || "$DEST/.agents" == "$KIT_ROOT" ]]; then
  echo "    note: dest is this kit — skip copying skills/templates onto itself" >&2
  SAME_KIT=1
else
  SAME_KIT=0
fi

mkdir -p "$DEST/.agents/skills" "$DEST/.agents/templates"

if [[ "$SAME_KIT" -eq 0 ]]; then
  # Shared hooks
  if [[ -d "$KIT_ROOT/skills/_shared" ]]; then
    rm -rf "$DEST/.agents/skills/_shared"
    cp -R "$KIT_ROOT/skills/_shared" "$DEST/.agents/skills/_shared"
  fi

  # sdd-* skills only
  shopt -s nullglob
  for skill_dir in "$KIT_ROOT/skills"/sdd-*; do
    [[ -d "$skill_dir" ]] || continue
    name="$(basename "$skill_dir")"
    rm -rf "$DEST/.agents/skills/$name"
    cp -R "$skill_dir" "$DEST/.agents/skills/$name"
    echo "    skill: $name"
  done
  shopt -u nullglob

  # Artifact + gitignore + new-project templates (self-contained project after bootstrap)
  for t in artifacts gitignore-snippets new-project; do
    if [[ -d "$KIT_ROOT/templates/$t" ]]; then
      rm -rf "$DEST/.agents/templates/$t"
      cp -R "$KIT_ROOT/templates/$t" "$DEST/.agents/templates/$t"
      echo "    templates: $t"
    fi
  done
else
  echo "    keep: local skills/ + templates/ (kit source)"
fi

# openspec layout
if [[ ! -d "$DEST/openspec" ]]; then
  cp -R "$KIT_ROOT/templates/openspec-layout/openspec" "$DEST/openspec"
  echo "    seeded: openspec/"
elif [[ ! -f "$DEST/openspec/config.yaml" ]]; then
  cp "$KIT_ROOT/templates/openspec-layout/openspec/config.yaml" "$DEST/openspec/config.yaml"
  echo "    seeded: openspec/config.yaml"
else
  echo "    keep: openspec/ (already present)"
fi

# Kit's own .gitignore (inside dest/.agents) — specs/plans/rules stay out of kit git
if [[ "$SAME_KIT" -eq 0 && -f "$KIT_ROOT/.gitignore" ]]; then
  cp "$KIT_ROOT/.gitignore" "$DEST/.agents/.gitignore"
  echo "    seeded: .agents/.gitignore"
fi

# AGENTS.md — Cursor (+ universal)
AGENTS_SRC="$KIT_ROOT/templates/project-root/AGENTS.md"
if [[ -f "$AGENTS_SRC" ]]; then
  if [[ ! -f "$DEST/AGENTS.md" || "$FORCE_AGENTS_MD" -eq 1 ]]; then
    cp "$AGENTS_SRC" "$DEST/AGENTS.md"
    echo "    seeded: AGENTS.md"
  else
    echo "    keep: AGENTS.md (use --force-agents-md to replace)"
  fi
fi

# GEMINI.md — Antigravity / Gemini
GEMINI_SRC="$KIT_ROOT/templates/project-root/GEMINI.md"
if [[ -f "$GEMINI_SRC" ]]; then
  if [[ ! -f "$DEST/GEMINI.md" || "$FORCE_AGENTS_MD" -eq 1 ]]; then
    cp "$GEMINI_SRC" "$DEST/GEMINI.md"
    echo "    seeded: GEMINI.md"
  else
    echo "    keep: GEMINI.md"
  fi
fi

# Antigravity workspace rules
RULES_SRC="$KIT_ROOT/templates/project-root/rules"
if [[ -d "$RULES_SRC" ]]; then
  mkdir -p "$DEST/.agents/rules"
  cp -R "$RULES_SRC/." "$DEST/.agents/rules/"
  echo "    seeded: .agents/rules/"
fi

# Host .gitignore: ignore kit only; keep openspec/ commit-able
ensure_host_sdd_gitignore() {
  local gi="$DEST/.gitignore"
  local marker="# SDD agent kit — local only"
  local need_agents=1 need_kits=1
  if [[ -f "$gi" ]]; then
    grep -qxF '.agents/' "$gi" 2>/dev/null && need_agents=0 || true
    grep -qxF 'agent-sdd/' "$gi" 2>/dev/null && need_kits=0 || true
    # also accept unanchored matches
    grep -qE '(^|/)\.agents/' "$gi" 2>/dev/null && need_agents=0 || true
    grep -qE '(^|/)agent-sdd/' "$gi" 2>/dev/null && need_kits=0 || true
  fi
  if [[ "$need_agents" -eq 0 && "$need_kits" -eq 0 ]]; then
    echo "    keep: host .gitignore already ignores kit"
    return 0
  fi
  {
    echo ""
    echo "$marker (do not nest into this repo)"
    [[ "$need_agents" -eq 1 ]] && echo ".agents/"
    [[ "$need_kits" -eq 1 ]] && echo "agent-sdd/"
    echo "# openspec/ is NOT ignored — commit product specs when useful"
  } >> "$gi"
  echo "    updated: $gi (ignore .agents/ + agent-sdd/; openspec/ stays trackable)"
}
ensure_host_sdd_gitignore

# Heuristic
if [[ ! -f "$DEST/package.json" && ! -f "$DEST/composer.json" && ! -f "$DEST/pyproject.toml" ]]; then
  KIND="greenfield"
else
  KIND="legacy"
fi
# Soft hint: back vs front by folder name
BASE="$(basename "$DEST")"
ROLE="app"
case "$BASE" in
  *back*|*api*|*server*) ROLE="back" ;;
  *front*|*web*|*app-ui*) ROLE="front" ;;
esac
echo "    detect: $KIND (role hint: $ROLE)"

if [[ "$SKIP_AUTOSKILLS" -eq 0 ]]; then
  echo "==> Running autoskills (stack skills)…"
  AS_ARGS=(-a cursor)
  if [[ "$YES" -eq 1 ]]; then
    AS_ARGS+=(-y)
  fi
  if (cd "$DEST" && npx autoskills "${AS_ARGS[@]}"); then
    echo "    autoskills: ok"
  else
    echo "    autoskills: FAILED (skills copy still OK). Retry: cd \"$DEST\" && npx autoskills -a cursor" >&2
  fi
else
  echo "    autoskills: skipped"
fi

echo ""
echo "Done for: $DEST"
echo "  Open this folder in Cursor and/or Antigravity (same kit)."
if [[ "$KIND" == "greenfield" ]]; then
  echo "  Next: sdd-new-project  (or ask: \"nuevo proyecto\")"
else
  echo "  Next: sdd-onboard → sdd-guide"
fi
echo "  Tip: back and front = bootstrap twice (each has its own openspec/)"
echo ""
