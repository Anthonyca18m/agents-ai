# Architecture profiles (SDD kit)

Read during **new-project**, **onboard**, **propose**, **apply**, **verify**.

## Interview order

0. **Agent hosts** first (multi-select): Cursor | Antigravity | Claude Code | OpenCode | all — see `host-agents.md`
1. Deploy / runtime target: `cpanel-shared` | `vps-docker` | `cloud-paas` | `local-only` | `mobile-stores` | `unknown`
2. Product shape: back | front | fullstack-monolith | mobile | separate-repos
3. Propose 1 default stack + 1 alternative (tradeoffs); user confirms
4. Profile: S (default) | M | L

## Deploy → stack bias

| Deploy | Default bias |
| --- | --- |
| cpanel-shared | Laravel (+ React/Vue SPA or Blade) |
| vps-docker / cloud-paas | Nest/Node, Go, Spring, Laravel by domain |
| mobile-stores | Flutter only |
| local-only | Ask shape; still pick one clear stack |

Warn if user picks a stack incompatible with deploy (e.g. Nest on raw cPanel).

## Profiles

- **S:** Request/DTO → thin Controller/Handler → Service → Repository/Store → Model → Resource/DTO
- **M:** Same per capability module; no god-services
- **L:** Domain + ports + adapters only when justified

## Composition

- Front/Flutter: screens compose components/widgets; shared UI kit; no copy-paste fetch/markup
- Back: capability modules; small composable use-cases; shared only for cross-cutting
- Golden rule: pasted twice → extract; verify treats obvious duplication as a gap

## Industry maps (summary)

- Laravel S: FormRequest, Controller, Service, Repository, Eloquent, API Resource
- Nest S: Module, Controller, Service, Repository/ORM, DTO
- Spring: Controller, Service, Repository, Entity/DTO
- Go: internal/\<feature\>/ handler → service → store
- React/Vue/Angular: features/\<name\>/ + shared UI
- Flutter: features/ + reusable widgets; one state approach per project

## Persistence

Write `openspec/architecture.md` before first feature apply. Apply/verify must follow it.
