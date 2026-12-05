# React feature composition

src/features/<feature>/components/
src/features/<feature>/hooks/
src/features/<feature>/api.ts
src/components/ui/   # shared primitives only

Screens compose feature components; no fetch logic inside random UI leaves.
