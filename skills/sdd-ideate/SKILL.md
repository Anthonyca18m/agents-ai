---
name: sdd-ideate
description: >-
  Market-validated vibe-coding product ideation: research sellable app ideas
  for PE/LATAM (and reachable markets), score demand and payment from Perú,
  discard unsourced trends. Use when user invokes sdd-ideate, asks what app
  to sell, vibe coding ideas to monetize, or lluvia de ideas de productos.
---

# sdd-ideate

Side quest — **not** part of the SDD cycle. Do not create `openspec/` artifacts or write app code.

Read `reference.md` in this folder for scorecard rubric, payment methods, research hints, and anti-patterns.

## Steps

1. **Memory (optional):** If Engram is available, `mem_context` / `mem_search` for prior ideate rejects, niches to avoid, and past attempts. Skip gracefully if absent.
2. **Research (required):** Run live research with host-available tools (WebSearch, WebFetch, XSearch, or equivalents). Cover: PE/Lima local pain, LATAM-ES SaaS/tools, diaspora angles, and global-EN only when online collection from Perú is realistic. Pull competitors + pricing where possible.
3. **If research fails or tools are missing:** Stop. Tell the user you could not validate. Do **not** invent ideas from model memory.
4. **Filter candidates** with hard gates (all required):
   - Reachable buyer (market label + where to find them)
   - Demand signal with **cited** evidence (links or concrete findings)
   - Payment path collectible from Perú (named method)
5. **Score** each passer 0–5 (higher = better) per `reference.md`: demanda, alcance, cobro, vibe, diff, riesgo (5 = low legal/ops risk). Drop any idea with demanda, alcance, or cobro at 0.
6. **Tag effort:** `weekend` | `1-2w` | `~1mo`.
7. **Output** top 3–5 passers using the template below, then ranking + up to 5 one-line rejects. If none pass: say **hoy no hay GO** (or English equivalent) — do not pad with weak inventions.
8. **Close:** Ask which idea to pursue. If Engram available, `mem_save` chosen + rejects. Optional handoff: `/sdd-new-project` or `/sdd-explore`. Never start coding in this skill.

## Output template (per idea)

```text
## [Short name]
One-liner: …
Mercado: PE-local | LATAM-ES | diaspora | global-EN
Buyer: who pays + where to find them
Evidencia: 2–4 sources (links / concrete findings)
Cobro desde PE: recommended method + why
MVP vibe: first shippable bullets
Esfuerzo: weekend | 1-2w | ~1mo
Score: demanda X/5 · alcance X/5 · cobro X/5 · vibe X/5 · diff X/5 · riesgo X/5
Verdict: GO / MAYBE (+ 48h validation if MAYBE)
```

Footer: ranked 1…N (tie-break → better cobro + PE/LATAM reach) → rejects → ask which to attack.

## Rules

- Chat language mirrors the user.
- No README/docs updates from this skill.
- Prefer PE/LATAM reach when ranking equals.
- Monetization model is chosen per idea; prioritize collectability from Perú (see `reference.md`).
- Reject or hard-penalize anti-patterns listed in `reference.md`.
