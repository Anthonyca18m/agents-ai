#!/usr/bin/env bash
# bootstrap.sh — install SDD kit into a target project (back OR front = one project root)
#
# Intended layout:
#   agent-sdd/                 # this kit
#   my-product-back/           # bootstrap once
#   my-product-front/          # bootstrap once (separate openspec/)
#
# Usage:
#   ./bootstrap.sh [dest] [--yes] [--skip-autoskills] [--force-agents-md]
#                  [--hosts cursor,antigravity,claude-code,opencode,codex|all]
#
# dest                 Project root (default: .)
# --yes                autoskills -y; if no --hosts and non-TTY, hosts=all
# --skip-autoskills    skills + openspec + instruction files only
# --force-agents-md    overwrite AGENTS.md / GEMINI.md / CLAUDE.md from templates
# --hosts LIST         which agent hosts to seed (comma-separated). TTY + no flag → ask.
#
# Canonical skills: .agents/skills/. Claude Code also gets .claude/skills/ copy.
# Codex / OpenCode / Cursor share AGENTS.md + .agents/skills/ (no extra copy).

set -euo pipefail

KIT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="."
YES=0
SKIP_AUTOSKILLS=0
FORCE_AGENTS_MD=0
HOSTS_RAW=""

for arg in "$@"; do
  case "$arg" in
    --yes|-y) YES=1 ;;
    --skip-autoskills) SKIP_AUTOSKILLS=1 ;;
    --force-agents-md) FORCE_AGENTS_MD=1 ;;
    --hosts=*) HOSTS_RAW="${arg#--hosts=}" ;;
    --hosts)
      echo "Use --hosts=cursor,claude-code,codex (or --hosts=all)" >&2
      exit 1
      ;;
    -h|--help)
      sed -n '2,24p' "$0"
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

normalize_hosts() {
  local raw="$1"
  raw="$(echo "$raw" | tr '[:upper:]' '[:lower:]' | tr ' ' ',')"
  if [[ -z "$raw" || "$raw" == "all" || "$raw" == "6" ]]; then
    echo "cursor,antigravity,claude-code,opencode,codex"
    return
  fi
  local out=()
  local IFS=','
  local p
  for p in $raw; do
    [[ -z "$p" ]] && continue
    case "$p" in
      1|cursor) out+=("cursor") ;;
      2|antigravity|agy|gemini) out+=("antigravity") ;;
      3|claude|claude-code|claude_code) out+=("claude-code") ;;
      4|opencode|open-code) out+=("opencode") ;;
      5|codex|openai-codex|openai_codex) out+=("codex") ;;
      *) echo "Unknown host: $p (use cursor|antigravity|claude-code|opencode|codex|all)" >&2; exit 1 ;;
    esac
  done
  # unique
  printf '%s\n' "${out[@]}" | awk 'NF && !seen[$0]++' | paste -sd, -
}

ask_hosts() {
  if [[ -n "$HOSTS_RAW" ]]; then
    normalize_hosts "$HOSTS_RAW"
    return
  fi
  if [[ -t 0 ]]; then
    echo ""
    echo "Which agents will you use on this project?"
    echo "  (1) Cursor"
    echo "  (2) Antigravity"
    echo "  (3) Claude Code"
    echo "  (4) OpenCode"
    echo "  (5) Codex (OpenAI)"
    echo "  (6) All"
    echo "  (comma-separated, e.g. 1,5 or cursor,codex)"
    read -r -p "> " ans || ans="6"
    [[ -z "$ans" ]] && ans="6"
    normalize_hosts "$ans"
    return
  fi
  # non-interactive default: all
  normalize_hosts "all"
}

HOSTS="$(ask_hosts)"
echo "    hosts: $HOSTS"

host_enabled() {
  [[ ",$HOSTS," == *",$1,"* ]]
}

mkdir -p "$DEST/.agents/skills" "$DEST/.agents/templates"

if [[ "$SAME_KIT" -eq 0 ]]; then
  if [[ -d "$KIT_ROOT/skills/_shared" ]]; then
    rm -rf "$DEST/.agents/skills/_shared"
    cp -R "$KIT_ROOT/skills/_shared" "$DEST/.agents/skills/_shared"
  fi

  shopt -s nullglob
  for skill_dir in "$KIT_ROOT/skills"/sdd-*; do
    [[ -d "$skill_dir" ]] || continue
    name="$(basename "$skill_dir")"
    rm -rf "$DEST/.agents/skills/$name"
    cp -R "$skill_dir" "$DEST/.agents/skills/$name"
    echo "    skill: $name"
  done
  shopt -u nullglob

  for t in artifacts gitignore-snippets new-project architecture deploy docs; do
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

if [[ "$SAME_KIT" -eq 0 && -f "$KIT_ROOT/.gitignore" ]]; then
  cp "$KIT_ROOT/.gitignore" "$DEST/.agents/.gitignore"
  echo "    seeded: .agents/.gitignore"
fi

seed_md() {
  local src="$1" dest="$2" label="$3"
  [[ -f "$src" ]] || return 0
  if [[ ! -f "$dest" || "$FORCE_AGENTS_MD" -eq 1 ]]; then
    cp "$src" "$dest"
    echo "    seeded: $label"
  else
    echo "    keep: $label"
  fi
}

# Universal + Cursor / OpenCode / Codex (+ others that share AGENTS.md)
if host_enabled cursor || host_enabled opencode || host_enabled codex || host_enabled antigravity || host_enabled claude-code; then
  seed_md "$KIT_ROOT/templates/project-root/AGENTS.md" "$DEST/AGENTS.md" "AGENTS.md"
fi

# Antigravity
if host_enabled antigravity; then
  seed_md "$KIT_ROOT/templates/project-root/GEMINI.md" "$DEST/GEMINI.md" "GEMINI.md"
  RULES_SRC="$KIT_ROOT/templates/project-root/rules"
  if [[ -d "$RULES_SRC" ]]; then
    mkdir -p "$DEST/.agents/rules"
    cp -R "$RULES_SRC/." "$DEST/.agents/rules/"
    echo "    seeded: .agents/rules/"
  fi
fi

# Claude Code
sync_claude_skills() {
  local src_skills="$DEST/.agents/skills"
  [[ -d "$src_skills" ]] || return 0
  mkdir -p "$DEST/.claude/skills"
  if [[ -d "$src_skills/_shared" ]]; then
    rm -rf "$DEST/.claude/skills/_shared"
    cp -R "$src_skills/_shared" "$DEST/.claude/skills/_shared"
  fi
  shopt -s nullglob
  local d
  for d in "$src_skills"/sdd-*; do
    [[ -d "$d" ]] || continue
    local name
    name="$(basename "$d")"
    rm -rf "$DEST/.claude/skills/$name"
    cp -R "$d" "$DEST/.claude/skills/$name"
  done
  shopt -u nullglob
  echo "    synced: .claude/skills/ (from .agents/skills)"
}

if host_enabled claude-code; then
  seed_md "$KIT_ROOT/templates/project-root/CLAUDE.md" "$DEST/CLAUDE.md" "CLAUDE.md"
  if [[ "$SAME_KIT" -eq 0 ]]; then
    sync_claude_skills
  fi
fi

# OpenCode / Codex: AGENTS.md + .agents/skills (already seeded)
if host_enabled opencode; then
  echo "    note: OpenCode reads AGENTS.md + .agents/skills/ (no extra copy)"
fi
if host_enabled codex; then
  echo "    note: Codex reads AGENTS.md + .agents/skills/ (invoke via /skills or \$sdd-*)"
fi

# Host .gitignore
ensure_host_sdd_gitignore() {
  local gi="$DEST/.gitignore"
  local marker="# SDD agent kit — local only"
  local need_agents=1 need_claude=1 need_kits=1
  if [[ -f "$gi" ]]; then
    grep -qE '(^|/)\.agents/' "$gi" 2>/dev/null && need_agents=0 || true
    grep -qE '(^|/)\.claude/' "$gi" 2>/dev/null && need_claude=0 || true
    grep -qE '(^|/)agent-sdd/' "$gi" 2>/dev/null && need_kits=0 || true
  fi
  if [[ "$need_agents" -eq 0 && "$need_claude" -eq 0 && "$need_kits" -eq 0 ]]; then
    echo "    keep: host .gitignore already ignores kit trees"
    return 0
  fi
  {
    echo ""
    echo "$marker (do not nest into this repo)"
    [[ "$need_agents" -eq 1 ]] && echo ".agents/"
    [[ "$need_claude" -eq 1 ]] && echo ".claude/"
    [[ "$need_kits" -eq 1 ]] && echo "agent-sdd/"
    echo "# openspec/ is NOT ignored — commit product specs when useful"
  } >> "$gi"
  echo "    updated: $gi (ignore .agents/ + .claude/ + agent-sdd/)"
}
ensure_host_sdd_gitignore

# Persist hosts hint for onboard/new-project (architecture.md is seeded by skills, not silently here)
mkdir -p "$DEST/.agents"
echo "$HOSTS" > "$DEST/.agents/host-agents.txt"
echo "    wrote: .agents/host-agents.txt ($HOSTS)"
if [[ ! -f "$DEST/openspec/architecture.md" ]]; then
  echo "    note: openspec/architecture.md missing — run sdd-new-project or sdd-onboard to seed it"
fi

if [[ ! -f "$DEST/package.json" && ! -f "$DEST/composer.json" && ! -f "$DEST/pyproject.toml" ]]; then
  KIND="greenfield"
else
  KIND="legacy"
fi
BASE="$(basename "$DEST")"
ROLE="app"
case "$BASE" in
  *back*|*api*|*server*) ROLE="back" ;;
  *front*|*web*|*app-ui*) ROLE="front" ;;
esac
echo "    detect: $KIND (role hint: $ROLE)"

# Map SDD hosts → autoskills -a agents (only agents autoskills supports)
autoskills_agents_from_hosts() {
  local h agents=()
  local IFS=','
  for h in $HOSTS; do
    case "$h" in
      cursor) agents+=("cursor") ;;
      claude-code) agents+=("claude-code") ;;
      antigravity|opencode|codex)
        echo "    autoskills: no -a mapping for '$h' (SDD skills already seeded; stack skills via Cursor/Claude if selected)" >&2
        ;;
    esac
  done
  if [[ ${#agents[@]} -eq 0 ]]; then
    agents=("cursor")
  fi
  printf '%s\n' "${agents[@]}" | awk 'NF && !seen[$0]++' | paste -sd' ' -
}

if [[ "$SKIP_AUTOSKILLS" -eq 0 ]]; then
  echo "==> Running autoskills (stack skills)…"
  AS_AGENTS="$(autoskills_agents_from_hosts)"
  # shellcheck disable=SC2206
  AS_ARGS=(-a $AS_AGENTS)
  echo "    autoskills agents: $AS_AGENTS"
  if [[ "$YES" -eq 1 ]]; then
    AS_ARGS+=(-y)
  fi
  if (cd "$DEST" && npx autoskills "${AS_ARGS[@]}"); then
    echo "    autoskills: ok"
    # Keep Claude skill tree in sync if Claude is a host (autoskills may write .claude too)
    if host_enabled claude-code && [[ "$SAME_KIT" -eq 0 ]]; then
      sync_claude_skills
    fi
  else
    echo "    autoskills: FAILED (sdd-* copy still OK). Retry: cd \"$DEST\" && npx autoskills -a $AS_AGENTS" >&2
  fi
else
  echo "    autoskills: skipped"
fi

echo ""
echo "Done for: $DEST"
echo "  Hosts: $HOSTS"
echo "  Open this folder in the chosen agent(s)."
if [[ "$KIND" == "greenfield" ]]; then
  echo "  Next: sdd-new-project  (or ask: \"nuevo proyecto\")"
else
  echo "  Next: sdd-onboard → sdd-guide"
fi
echo "  Tip: back and front = bootstrap twice (each has its own openspec/)"
echo "  Tip: after kit updates, re-run bootstrap so .claude/skills stays synced"
echo ""
