---
name: sdd-kit-audit
description: >-
  Audit the SDD kit itself (skills, hooks, secrets, smoke). Use when reviewing
  agents-ai / agent-sdd, kit security, AgentShield-style scan, or before a kit
  release.
---

# sdd-kit-audit

Runs a **local** AgentShield-style check on the kit repo. No `ecc-agentshield` dependency.

## Steps

1. Confirm cwd (or kit root) is the agents-ai / `.agents` kit source.
2. Run:

   ```bash
   ./scripts/audit-kit.sh
   ```

3. Report grade (A–F), counts (pass/warn/high/crit), and list findings.
4. If high/crit: propose fixes before tagging a release.
5. Optional: after fixes, re-run until grade A/B and exit 0.

## Rules

- This audits the **kit**, not a host app (use `sdd-secure-review` for product changes).
- Do not upload kit contents to third-party scanners unless the user asks.
- Chat mirrors user language; keep the report short.
