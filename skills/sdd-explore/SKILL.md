---
name: sdd-explore
description: >-
  Explore an idea before writing SDD artifacts: clarify intent, options, and
  recommendation. Use when brainstorming, exploring a change, or before propose.
---

# sdd-explore

Read `../_shared/hooks.md`. No durable change folder yet (unless user asks for notes).

## Steps

1. Engram: `mem_context` / `mem_search` for related past work.
2. If `graphify-out/` exists, query for relevant architecture.
3. Clarify goal, constraints, success criteria — prefer one question at a time.
4. Offer 2–3 approaches with trade-offs; recommend one.
5. Stop before creating `openspec/changes/`. Hand off to `/sdd-propose` or `/sdd-guide`.

## Rules

- Do not implement code.
- Do not run DB migrations.
- Keep chat short; substance over filler.
