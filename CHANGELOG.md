# Changelog

All notable changes to this SDD agent kit are documented here.

Format: [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)-inspired. Versioning: [SemVer](https://semver.org/).

## [1.6.0] — 2026-12-05

### Added

- **`sdd-hotfix`** — thin urgent prod-fix path (gates still apply).
- Deploy templates: `Dockerfile.node` / `Dockerfile.laravel`, `docker-compose.staging`, `env.prod.example`.
- Observability lite in `deploy-profiles.md` (health + log rotation).
- Kit CI: `.github/workflows/kit-ci.yml` (smoke + audit).
- `sdd-update` **Security refresh** (criticality / abuse cases / `#security`).

### Changed

- Instruction files + `sdd-core` + EXTRACT aligned (`sdd-deploy`, `.claude/`, shared policies).
- Archive/guide offer **`sdd-deploy`** explicitly (no vague “Ship ask”).
- CI/compose stubs: **no floating `:latest`** for prod images (P0-D03).
- P0-A table maps to P0-01/02/04/06 + A05.
- Bootstrap: remove empty architecture stub; note to run new-project/onboard.
- Smoke/audit cover hotfix, deploy wiring, docs-policy, deploy-profiles.

## [1.5.3] — 2026-12-05

### Added

- **Client abuse lens** in secure-review: bad user/UI bypass + untrusted back input; P0-09 (UI not security boundary) + P0-10 (all client input untrusted); `security-review.md` § Client abuse; propose abuse cases cover UI + direct API.

## [1.5.2] — 2026-12-05

### Added

- **P0 apply (mini)** P0-A01…P0-A05 in `engineering.md` — secrets, AuthN/Z, validation, log redaction, no security disable — run in `sdd-apply` when critical / `#security` / critical surfaces. Does not replace `sdd-secure-review`.

## [1.5.1] — 2026-12-05

### Added

- **P0 deploy hardening** (P0-D01…P0-D08) in `deploy-profiles.md`: secrets out of images, non-root, pinned tags, healthcheck, no privileged by default, manual CI deploy, official docs note. Wired into `sdd-deploy` before “ready”.

## [1.5.0] — 2026-12-05

### Added

- **`sdd-deploy`** — production packaging: infer architecture/git/Docker → ask gaps → harden Compose + one CI profile (`github-actions` | `gitlab-ci` | `none`) + go-live checklist. Never silent deploy.
- `skills/_shared/deploy-profiles.md` + `templates/deploy/` (Dockerfile/compose/Actions/GitLab examples).
- `architecture.md` optional `deploy_runtime` / `deploy_ci`; hooks/guide/review wire to `sdd-deploy`.
- Bootstrap copies `templates/deploy` (and `templates/docs`).
- Deploy **must** consult current official docs (Context7 → else official URL) for Docker/CI/registry before writing artifacts; kit templates are stubs only.

## [1.4.0] — 2026-12-05

### Added

- **Secure Change Gate B lean:** itemized L1 P0 (P0-01…08) + L2 (L2-01…06) in `security-critical.md`.
- Template `templates/artifacts/security-review.md` (client-showable evidence with `file:line`).
- Proposal **Abuse cases** (3–7) when `critical: true`.
- Verdict `pass-with-issues` (UNVERIFIED → Git gate only with explicit user OK).

### Changed

- `sdd-secure-review` / `sdd-review` / `sdd-propose` / `sdd-verify` / hooks / engineering wired to evidence + new verdicts.
- Smoke asserts P0/L2 markers, template, Abuse cases, Evidence.

## [1.3.0] — 2026-12-05

### Added

- **Codex** (OpenAI) as first-class host: `AGENTS.md` + `.agents/skills/`; bootstrap `--hosts=codex` / interview option (5); `all` includes Codex.

### Changed

- Host interview: (5) Codex, (6) All. Docs/hooks/new-project/onboard/architecture templates updated.

## [1.2.0] — 2026-12-05

### Added

- `sdd-docs` — generate technical PDF (or md) + Bruno API collection from openspec/routes.
- `sdd-manual` — generate non-technical user/operator PDF from openspec.
- Templates under `templates/docs/` (Bruno examples, tech + user markdown stubs).

### Changed

- `docs-policy.md`: PDF/Bruno are **generated views**, not parallel truth; offer once on `#docs` / module-complete.
- Wired propose / review / archive / guide / README / hooks / AGENTS / GEMINI.

## [1.1.0] — 2026-12-05

### Added

- Architecture snippets: Go, Spring, Vue, Angular (plus existing Laravel/Nest/React/Flutter).
- `sdd-learn` + learn-on-archive after `sdd-archive`.
- Instruction-file commit policy (`instruction-files.md`) for AGENTS/CLAUDE/GEMINI.
- Multi-host bootstrap: Cursor, Antigravity, Claude Code, OpenCode (`--hosts`).
- `sdd-secure-review` critical gate (L1/L2/L3).
- Architecture profiles + `openspec/architecture.md` seeds.
- Kit language policy: English kit files; chat mirrors user language; keep `sdd-*` names.
- `scripts/audit-kit.sh` — local AgentShield-style scan of kit skills/hooks (no ECC dependency).
- Autoskills `-a` mapped from selected hosts (`cursor`, `claude-code`).

### Changed

- README / EXTRACT / hooks updated for hosts, security, architecture, versioning.

## [1.0.0] — 2026-12-05

### Added

- Core SDD cycle skills (`sdd-guide` … `sdd-archive`).
- Bootstrap into host projects; gitignore kit trees; OpenSpec layout templates.
- Dual Cursor + Antigravity seeds (later expanded in 1.1.0).

## Release notes

Tag releases from the kit repo:

```bash
git tag -a v1.6.0 -m "agents-ai v1.6.0"
git push origin v1.6.0
```

After a release, refresh host projects:

```bash
./bootstrap.sh /path/to/project --skip-autoskills --hosts=all
```
