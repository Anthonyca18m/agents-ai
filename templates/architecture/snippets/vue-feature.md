# Vue feature composition

src/features/<feature>/components/
src/features/<feature>/composables/
src/features/<feature>/api.ts
src/components/ui/   # shared primitives only

Pages/views compose feature components; data fetching in composables/api — not in random leaf UI.
