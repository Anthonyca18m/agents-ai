# Go profile S

internal/<feature>/handler.go
internal/<feature>/service.go
internal/<feature>/store.go
internal/<feature>/model.go
pkg/ or internal/shared/   # cross-cutting only

Flow: handler (HTTP) → service (use-case) → store (persistence) → model
No business rules in handlers; no SQL in handlers.
