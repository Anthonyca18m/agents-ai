# SDD Agent Kit (estilo OpenSpec)

Kit genérico de **Spec-Driven Development**. Skills `sdd-*`, layout `openspec/`, bootstrap + [autoskills](https://github.com/midudev/autoskills).

**Dos modos (mismo kit):**

| Modo | Uso | Git del proyecto host |
| --- | --- | --- |
| **Dentro del proyecto** | Empresa / repo del cliente | Ignorar `.agents/` y `agent-sdd/` — el kit **no** se sube ni se anida |
| **Kit aparte** | Proyectos tuyos back/front | Igual: bootstrap copia skills locales; host ignora el kit; **`openspec/` sí se puede commitear** |

```text
agent-sdd/                 ← repo del kit (tiene SU propio .gitignore)
repo-empresa/              ← .gitignore → .agents/  +  agent-sdd/
├── .agents/               ← local only (gitignored)
├── openspec/              ← specs del producto (SÍ van a git si aportan)
└── …

mi-app-back/               ← mismo patrón
mi-app-front/
```

Ver [EXTRACT.md](EXTRACT.md).

**No es Speckit.** El curso de canchas sigue en `my-project/` con `speckit-*`.

## Hosts (Cursor / Antigravity / Claude Code / OpenCode)

Pregunta **qué agentes usarás** y siembra solo lo necesario (`--hosts` o prompt interactivo).

| Host | Instructions | Skills |
| --- | --- | --- |
| **Cursor** | `AGENTS.md` | `.agents/skills/` |
| **Antigravity** | `GEMINI.md` + `AGENTS.md` | `.agents/skills/` + `.agents/rules/` |
| **Claude Code** | `CLAUDE.md` | `.claude/skills/` (copia sync desde `.agents/skills`) |
| **OpenCode** | `AGENTS.md` | `.agents/skills/` (compat nativo) |

```bash
./bootstrap.sh /ruta/proyecto --skip-autoskills --hosts=cursor,claude-code
./bootstrap.sh /ruta/proyecto --hosts=all
# TTY sin --hosts → pregunta (1)–(5)
```

Mismo ciclo SDD en todos. Detalle: `skills/_shared/host-agents.md`.

## Empezar un proyecto nuevo

```bash
mkdir -p ~/projects/mi-app && cd ~/projects/mi-app
# desde el kit:
/path/to/agent-sdd/bootstrap.sh . --skip-autoskills   # o con autoskills
```

Abre la carpeta en el host elegido y di: **“nuevo proyecto”** / usa **`sdd-new-project`** (pregunta **agent hosts** → **deploy/runtime** → stack → escribe `openspec/architecture.md`) → luego **`sdd-guide`**.

Empresa (repo ya existe): `bootstrap.sh .` → **`sdd-onboard`** (incluye architecture si falta) → **`sdd-guide`**.

## Quick start (repo existente)

```bash
./bootstrap.sh /ruta/al/back
./bootstrap.sh /ruta/al/front
./bootstrap.sh /ruta/al/back --skip-autoskills   # sin red
```

En el chat de **ese** proyecto:

1. `sdd-onboard` (existente) o `sdd-new-project` (vacío)  
2. `sdd-guide` — conduce el ciclo  

Se siembran **`AGENTS.md`**, **`GEMINI.md`**, `.agents/rules/`.

## Flujo recomendado

```text
new-project → onboard → explore → propose → (update)
  → apply (código + #test) → verify
  → review (+ secure-review si critical) (+ ¿git?) → sync → archive
  → (¿front/back hermano?) → (¿ship?)
```

| Skill | Para qué |
| --- | --- |
| `sdd-guide` | Conductor del ciclo |
| `sdd-new-project` | Greenfield: deploy-first + architecture.md |
| `sdd-onboard` | Primer setup / adaptar repo existente |
| `sdd-explore` | Pensar la idea |
| `sdd-propose` | proposal + specs + tasks (+ criticality) |
| `sdd-update` | Corregir el plan |
| `sdd-apply` | Implementar + tests (`#test`, gate DB, architecture) |
| `sdd-verify` | ¿cumple specs/tasks/DoD/architecture? |
| `sdd-review` | Review + secure-review si critical + **git ask** |
| `sdd-secure-review` | Auditoría L1/L2/L3 en changes críticos |
| `sdd-sync` | Specs canónicas |
| `sdd-archive` | Cerrar change |

Cross-stack: change en **back** (contrato) → luego **front**. Docs: `openspec/` es la verdad; no duplicar manuales (`docs-policy.md`).

## Políticas

- **pnpm** en proyectos nuevos. Legacy: detectar lockfile, no forzar.
- **Hosts:** Cursor / Antigravity / Claude Code / OpenCode — preguntar y bootstrap `--hosts`.
- **Arquitectura:** `openspec/architecture.md` (agent_hosts → deploy → stack → perfil S/M/L). cPanel → sesgo Laravel; mobile → Flutter; composición modular.
- **DB:** default no migraciones/updates directos. Pregunta (1) no / (2) local / (3) remoto.
- **Critical security:** superficies críticas → `sdd-secure-review` antes del Git gate.
- **Git:** al terminar change completo+testeado (en `sdd-review`), pregunta (0) nada / (1) commit / (2) push / (3) PR.
- **Gitignore host:** bootstrap añade `.agents/` + `.claude/` + `agent-sdd/`. **No** ignora `openspec/`.
- **Gitignore del kit:** `.agents/.gitignore` excluye dogfood (`openspec/`, plans/specs, rules locales).
- Artefactos de producto en `openspec/` (forma OpenSpec, **sin** CLI OpenSpec).

## Tooling (hooks)

Detalle en `skills/_shared/hooks.md`:

| Tool | Rol |
| --- | --- |
| Engram | Memoria entre sesiones |
| graphify (code-only) | Mapa del código; **`graphify update .` al completar cada change** en el chat |
| RTK | Menos ruido en shell |
| Caveman | Chat corto |
| **Context7** | Docs oficiales/actuales al codear APIs de frameworks/libs |
| autoskills | Skills de stack al bootstrap |

Calidad: `_shared/engineering.md` + `docs-policy.md` (specs ≠ manuales redundantes).

No se instalan en el kit; deben estar en tu máquina / MCP. Si Context7 pide auth en Cursor, conéctalo para que `sdd-apply` no caiga solo al fallback.

## Troubleshooting

- **autoskills falla:** el copy de `sdd-*` igual quedó. `npx autoskills -a cursor` (Node ≥ 22.6).
- **Skills no aparecen:** abre el proyecto donde corriste bootstrap (raíz con `.agents/skills/`).
- **Context7 no responde:** Settings → MCP → autenticar Context7; el kit usará docs oficiales por URL como fallback.
- **Actualizar kit en un proyecto:** vuelve a correr `./bootstrap.sh /path/al/proyecto --skip-autoskills`.
- **Smoke del kit:** `./scripts/smoke-kit.sh` → debe imprimir `SMOKE_OK`.
