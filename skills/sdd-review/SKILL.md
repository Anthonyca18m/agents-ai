---
name: sdd-review
description: >-
  Review a completed change against specs, security DoD, and tests before sync.
  On critical changes, run sdd-secure-review before Git gate. Offer commit /
  push / PR only after complete and tested. Use when reviewing before merge,
  after verify, or user says review / PR / commit?
---

# sdd-review

Read `../_shared/hooks.md` (esp. **Git gate**, **Critical security gate**), `../_shared/engineering.md`, and `../_shared/security-critical.md`.

Runs **after verify**, **before sync** (or right before archive if sync already done).

## Steps

1. Confirm active change id; read proposal, specs, tasks, and the diff (or changed files).
2. Checklist (fail → gaps, do not proceed to “clean”):
   - Specs scenarios covered
   - `#test` / DoD tests passed or explicitly waived by user
   - `#security` / `#db` respected
   - No secrets in diff; style matches neighbors
   - If `openspec/architecture.md` present: profile/layers respected (no fat controllers / obvious duplication in the diff)
3. **Critical secure-review** — if proposal `critical: true` **or** touched surfaces match `security-critical.md`:
   - Run / follow **`sdd-secure-review`** (L1 P0-01…10 + **client abuse** lens; L2 if go-live/public/`#go-live`)
   - Require `openspec/changes/<id>/security-review.md` with verdict `pass` | `pass-with-issues` | `waived-by-user`
   - Missing file or `fix-required` → verdict **fix first** (no Git gate yet)
   - `pass-with-issues` → Git gate only after **explicit user OK** this session
4. Short verdict: **ready** | **fix first** (list fixes).
5. If **ready** and change is **complete + tested** → **Git gate** (hooks): ask once what to do:
   Ask in the user's language (hooks § Language / Git gate). English meaning:  
   - (0) Nothing — continue SDD only  
   - (1) Commit  
   - (2) Commit + push  
   - (3) Commit + push + PR  
   - (4) Only list fixes / no git  
   Never commit/push/PR without this answer. Never `--no-verify` / force-push unless user explicitly asks.
6. Cross-repo: if this was **back** with `#breaking` / API contract, remind: open matching change on **front** (or vice versa).
7. Deploy: if deploy/migration to shared env is implied, ask Deploy (hooks) and prefer **`sdd-deploy`** for prod packaging + CI checklist — do not deploy silently. Prod/public may reinforce L2 from secure-review.
8. **Docs offer (once):** if `#docs` tasks remain or this looks like a **whole module** complete — ask whether to run **`sdd-docs`** and/or **`sdd-manual`** after sync (do not auto-generate PDFs).
9. Next: `/sdd-sync` → `/sdd-archive` (or `/sdd-guide`).

## Rules

- Does not replace human review on company repos; agent review is a gate, not a rubber stamp.
- Do not sync/archive over failing review unless user forces.
- Do not skip secure-review on critical changes.
