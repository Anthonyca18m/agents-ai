# Architecture

## Context

- agent_hosts: <!-- cursor, antigravity, claude-code, opencode, codex -->
- deploy_target: <!-- cpanel-shared | vps-docker | cloud-paas | local-only | mobile-stores -->
- product_shape: <!-- back | front | fullstack-monolith | mobile | separate-repos -->
- architecture_profile: S
- composition: modular-features
- deploy_runtime: <!-- vps-compose | ci-only | none-manual | unset -->
- deploy_ci: <!-- github-actions | gitlab-ci | none | unset -->

## Stack

- backend: <!-- laravel | nest | go | spring | none -->
- frontend: <!-- react | vue | angular | blade | none -->
- mobile: <!-- flutter | null -->

## Folder recipe

<!-- Paste matching snippet from .agents/templates/architecture/snippets/ -->

## How to add a capability

1. Place code under the feature/module path above.
2. Keep Controller/Handler thin; business rules in Service/use-case.
3. Persist via Repository/Store only.
4. Reuse components/widgets/modules — do not copy-paste.

## Forbidden

- Business logic in controllers
- SQL/HTTP side-effects in the wrong layer
- God-services
- Duplicate use-case blocks
