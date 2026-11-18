# Extraer este kit a su propio repo

Hoy vive en `app-mis-finanzas/.agents/`. El contenido de **esta carpeta** es el futuro repo `agent-sdd`.

## Layout objetivo

```text
agent-sdd/                 # repo del kit (esto)
├── README.md
├── EXTRACT.md
├── bootstrap.sh
├── skills/
│   ├── _shared/hooks.md
│   └── sdd-*/
└── templates/
    ├── artifacts/
    ├── gitignore-snippets/
    ├── new-project/
    ├── openspec-layout/
    └── project-root/AGENTS.md

~/projects/
├── mi-app-back/           # ./agent-sdd/bootstrap.sh ../mi-app-back
└── mi-app-front/          # ./agent-sdd/bootstrap.sh ../mi-app-front
```

Cada app (back/front) queda con:

```text
mi-app-back/
├── .gitignore             # debe incluir .agents/ y agent-sdd/
├── AGENTS.md
├── openspec/              # SÍ se puede commitear (specs del producto)
└── .agents/               # NO se commitea (kit local + su propio .gitignore)
    ├── .gitignore
    ├── skills/sdd-*
    └── templates/
```

## Pasos de extracción

```bash
# 1) Crear repo vacío agent-sdd
# 2) Copiar el contenido de .agents/ (no el padre del curso)
cp -R app-mis-finanzas/.agents/. agent-sdd/
cd agent-sdd && git init  # o remote existente

# 3) Instalar en proyectos
./bootstrap.sh /path/to/mi-app-back --skip-autoskills   # o sin flag
./bootstrap.sh /path/to/mi-app-front
```

## Actualizar proyectos cuando el kit cambie

Desde el repo kit:

```bash
./bootstrap.sh /path/to/mi-app-back --skip-autoskills
./bootstrap.sh /path/to/mi-app-front --skip-autoskills
```

Sobrescribe solo `sdd-*` + `_shared` + templates del kit. No borra otras skills ni `openspec/changes/`.
