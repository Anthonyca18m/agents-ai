---
name: sdd-guide
description: >-
  Conduct the Spec-Driven Development cycle step by step: show where you are,
  why, and run or list the next sdd-* skill so the user need not memorize slash
  order. Use when user says qué sigue, empezar un cambio, empezar proyecto,
  implementa con SDD, guide, pasos, or after onboard / new-project.
---

# sdd-guide

Orchestrator only. When executing a step, **read and follow** that skill's `SKILL.md`.  
Shared: `../_shared/hooks.md`, `engineering.md`, `docs-policy.md`, `architecture-profiles.md`, `security-critical.md`, `deploy-profiles.md`.  
Incident: prefer **`sdd-hotfix`** over a full feature cycle.

Works in **Cursor**, **Antigravity**, **Claude Code**, **OpenCode**, and **Codex** (see `host-agents.md`).

## Cycle map

```text
new-project → onboard → explore → propose → (update)
  → apply (code + #test) → verify
  → review (+ secure-review if critical) (+ git ask) → sync → archive (+ learn)
  → (optional sdd-docs / sdd-manual if #docs or module-complete) → (cross-repo?) → (deploy / sdd-deploy?)
  → (hotfix / sdd-hotfix when prod incident)
```

## Detect state

1. Empty / greenfield → **`sdd-new-project`** (deploy-first; write `openspec/architecture.md`)
2. Kit missing / never onboarded → **onboard** (ensure architecture.md)
3. No active change → **explore** or **propose**
4. Plan fixes → **update**
5. Open tasks → **apply** (DB gate; implement `#test`; honor architecture.md)
6. Tasks done, not verified → **verify**
7. Verified, not reviewed → **`sdd-review`** (auto **`sdd-secure-review`** when critical; then DoD + **Git gate** when complete+tested)
8. Reviewed, deltas not in `openspec/specs/` → **sync**
9. Synced → **archive** (+ **`sdd-learn`** 1–3 patterns); then ask cross-repo front/back if needed; if deploy implied → offer **`sdd-deploy`** (hooks Deploy)
10. Prod incident / urgent patch → **`sdd-hotfix`** (thin path; gates still apply)

Mark the **current** step when you reply.

## Behavior

1. Engram context/search for in-flight change.
2. Short map + current step + why.
3. **(A)** execute now or **(B)** list only.
4. After success → offer next step until user stops.
5. Full feature: explore→propose→(review plan)→DB→apply→verify→review/git→sync→archive. No silent DB/git/deploy.
6. After change **completado**: `graphify update .` (hooks) before next iteration.
7. Docs: openspec is truth; optional **`sdd-docs`** (tech PDF + Bruno) / **`sdd-manual`** (user PDF) as generated views — `docs-policy.md`. Never invent parallel manuals.
8. After new-project/onboard: do not start first apply without `openspec/architecture.md`.

## Rules

- Orchestrates; does not replace skills.
- Commit/push/PR **only** via Git gate after complete+tested (usually in review).
- Caveman chat; full artifacts.
