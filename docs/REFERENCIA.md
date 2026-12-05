# Referencia

Detalle técnico del kit: el flujo completo, qué instala y cómo ajustarlo.
Para empezar, mira el [README](../README.md).

## Principio y pilares

Un comando para arrancar (o hacer retrofit de) un proyecto con plan, estructura, roles de modelo,
controles, observabilidad y protocolo de sync.

Principio: **los agentes hacen el trabajo; vos especificás, observás y controlás.**

| Pilar | Qué lo implementa |
|-------|-------------------|
| Especificar | `PRODUCT.md`, `ARCHITECTURE.md`, `ROADMAP.md`, ADRs, `AGENTS.md`, skills `convenciones-*` |
| Observar | `docs/HARNESS.md` (fricciones del entorno, se aprueban en `/retomar`), log de sesiones en `SYNC.md`, `/auditarsesion` y telemetría OTel opcionales |
| Controlar | `permissions` deny/ask, hooks de git, hook de edición (formato, lint, tipos), review del diff con `/revisar`, lista blanca de MCPs, gate de flujos críticos, prueba humana en flujos críticos, push manual |

## Flujo detallado

### 1. Instalación (una vez, en tu Mac)

```bash
git clone https://github.com/RodrigoExposito/buenas_practicas_agent.git && cd buenas_practicas_agent
./install.sh --dry-run     # muestra qué va a crear o reemplazar
./install.sh               # instala en ~/.claude (backup .bak-<fecha> de lo que difiera)
./install.sh --con-opcionales   # suma /humanizar, /auditarsesion, /postdeploy y /revisarcomponente
./install.sh --version     # versión del kit (archivo VERSION)
./uninstall.sh --dry-run   # muestra qué borraría; sin --dry-run pide confirmación (--yes la saltea)
```

1. Reiniciá Claude Code.
2. Corré `/agents` → tienen que aparecer **arquitecto**, **programador**, **verificador**, **revisor**.
3. Opcional para limpiar assets: `brew install exiftool ffmpeg`.

Requisitos: git, python3, node/npx (para el MCP de Playwright).

### 2. Proyecto nuevo

```bash
mkdir mi-app && cd mi-app && git init && claude
```
```
/iniciarproyecto app para que freelancers trackeen facturas
```

Recorre 8 etapas y **para al final de cada una** para que apruebes:

| Etapa | Qué sale | Tu decisión |
|-------|----------|-------------|
| 0 Recon | modo nuevo/retrofit | — |
| 1 Idea | entrevista corta por tandas → definición en un párrafo | ¿es esto? |
| 2 Alcance | `docs/PRODUCT.md` + **flujos críticos (CF-xx)** + Parking Lot con motivo y versión | qué entra en V1 |
| 3 Stack | 2–3 enfoques con trade-offs → `docs/adr/0001-stack.md` + **MCPs permitidos** | enfoque, stack y MCPs |
| 4 Arquitectura | `docs/ARCHITECTURE.md` + tabla de CF + rutas de smoke | árbol y datos |
| 5 Plan | `ROADMAP.md` (una feature por fase, 3–6 criterios binarios) | orden de fases |
| 6 Scaffolding | AGENTS.md, CLAUDE.md, settings, `.mcp.json`, hooks, scripts, skills de convenciones, workflow de review en CI (opcional) | revisás archivos; CI sí o no |
| 7 Baseline | 4 commits, sin push | `git push` |

Al terminar: **reiniciá Claude Code** para que tome `.claude/settings.json` y `.mcp.json`
(la primera vez te pide aprobar el MCP de Playwright).

### 3. Trabajo diario

Cinco comandos. Una sesión por fase o por tarea.

```
/clear
/retomar          → estado, qué sigue, CF que toca, propuestas de entorno pendientes
/fase             → feature del roadmap: programador (reusa antes de escribir) → verificador → /revisar
                    → gate de flujos críticos → prueba humana si toca un CF → /commit
/tarea <qué>      → todo lo demás: bug, cambio chico, refactor, investigación
/commit           → commits por grupo lógico + línea en el log de SYNC.md
git push          → vos
```

`/tarea` clasifica el encargo y toma el camino corto:

| Tipo | Camino |
|------|--------|
| investigación | solo lectura; responde con `archivo:línea` o con el registro de git y los ADRs |
| bug | reproducir → causa raíz con evidencia → test de regresión si es barato → arreglo mínimo |
| cambio | reusar lo que existe → el diff más chico que resuelve el pedido completo |
| refactor | tests en verde antes → borrar, después reorganizar → los mismos tests después |

Si el encargo es una feature nueva o toca más de ~5 archivos, `/tarea` frena y lo manda al roadmap.

Qué hacés vos:
1. Leer el resumen de `/retomar` y aprobar o descartar las propuestas de entorno que muestre.
2. Si el programador o el verificador reportan **BLOQUEO**, resolverlo (dar acceso, datos, levantar un servicio).
3. Probar a mano **solo cuando el cambio toca un flujo crítico**. El resto se cierra con la evidencia del verificador.
4. `git push`.

### 4. Deploy

```
bash scripts/smoke-test.sh https://mi-app.vercel.app
```
Smoke HTTP de las rutas de `smoke.txt`. Con los opcionales instalados, `/postdeploy <url>` suma el recorrido de
flujos críticos en producción (solo lectura, desktop y móvil) y un veredicto SANO / DEGRADADO / CAÍDO.

### 5. Opcionales

Se instalan con `./install.sh --con-opcionales`. No forman parte del flujo diario.

| Cuándo | Comando |
|--------|---------|
| Una sesión se sintió lenta, cara o confusa | `/auditarsesion` (o `--last 5`) |
| Después de un deploy | `/postdeploy <url>` |
| Antes de instalar una skill/agente/plugin/MCP ajeno | `/revisarcomponente <carpeta o repo>` |
| Antes de publicar o mostrar el repo | `/humanizar` (incluye el preflight de publicación) |
| Imágenes/video generados con IA | `bash scripts/clean-assets.sh public` |

### 6. Repo existente (retrofit)

Dentro del repo: `/iniciarproyecto`. Documenta la arquitectura **real**, identifica flujos críticos sin test
(esa es la primera fase del roadmap), instala hooks/settings/scripts y muestra el diagnóstico de `ai-lint`.
No toca código de producto.

## Qué instala

```
~/.claude/
├── skills/iniciarproyecto/
│   ├── SKILL.md                 pipeline de 8 etapas (Opus)
│   ├── references/
│   │   ├── agents-md-rubric.md  rúbrica para auditar AGENTS.md / CLAUDE.md
│   │   └── preflight-publicacion.md   checklist antes de hacer público un repo
│   ├── templates/
│   │   ├── AGENTS.md            contexto canónico, portable (Codex/Cursor lo leen)
│   │   ├── CLAUDE.md            importa @AGENTS.md + reglas propias de Claude
│   │   ├── PRODUCT.md  ARCHITECTURE.md  ROADMAP.md  ADR.md  SYNC.md
│   │   ├── WRITING.md           guía de escritura
│   │   ├── HARNESS.md           log de lecciones del entorno
│   │   ├── project-skill.md     plantilla de skill convenciones-<dominio>
│   │   ├── verify-skill.md      plantilla de skill verify-<app> (cómo manejar y comprobar la app)
│   │   ├── settings.json        permisos allow/ask/deny + hooks SessionStart y PostToolUse + MCPs habilitados
│   │   ├── settings.telemetry.json   OTel opcional (va a settings.local.json)
│   │   ├── mcp.json             lista blanca: solo Playwright por defecto
│   │   ├── smoke.txt  gitignore
│   │   ├── github/claude-review.yml   review de PRs en CI (opcional)
│   │   └── githooks/            pre-commit (secretos, unicode, atribución) · commit-msg
│   └── scripts/
│       ├── claude-sync.sh  claude-sync-update.sh  sync-manifest.txt
│       ├── critical-flows.py    gate de flujos críticos (check / summary / run)
│       ├── post-edit.sh         hook de edición: formato, lint y tipos del archivo tocado
│       ├── smoke-test.sh        smoke HTTP post-deploy
│       ├── session-report.py    observabilidad desde transcripciones locales
│       ├── review-component.py  escaneo estático de componentes de terceros
│       ├── ai-lint.py           huellas IA en texto
│       └── clean-assets.sh      metadata IA en imágenes/video (exiftool/ffmpeg)
├── agents/   arquitecto (opus) · programador (sonnet, cambio mínimo) · verificador (sonnet, QA en navegador)
│             revisor (opus, correctitud y estructura, lee más allá del diff)
└── commands/ retomar · fase · tarea · revisar · commit (haiku)

opcionales/commands/   humanizar · auditarsesion · postdeploy · revisarcomponente   (--con-opcionales)
```

## Telemetría OpenTelemetry (opcional)

`/auditarsesion` funciona sin nada extra. Si querés métricas centralizadas (varias máquinas, costos por proyecto),
mergeá `templates/settings.telemetry.json` en `.claude/settings.local.json` del proyecto y levantá un colector OTel
en el endpoint configurado. Verificá los nombres de variables contra la documentación vigente de Claude Code.

## Plugins recomendados (aparte, no forman parte del kit)

De better-claude (midudev, comunidad, no afiliado a Anthropic). **Pasalos por `/revisarcomponente` antes de instalar.**

| Plugin | Para qué |
|--------|----------|
| Sub Meter | uso de la suscripción en la barra de estado |
| Token Meter | tokens por turno; señal para `/clear` |
| `use-haiku` / `think-hard` | prefijos `_` (Haiku) y `+` (esfuerzo máximo) |
| `/after` | cola de prompts |

No instales el `/commit` de better-claude junto con el del kit.

Del directorio oficial de Anthropic (`anthropics/claude-plugins-official`). También pasan por `/revisarcomponente`.

| Plugin | Para qué | A tener en cuenta |
|--------|----------|-------------------|
| `security-guidance` | avisos por patrón al editar, revisión del diff al terminar el turno y revisión al commitear | las revisiones con modelo consumen tokens de tu cuenta; trae hooks propios que corren en `git commit` |

`/plugin install security-guidance@claude-plugins-official`

## Ajustes típicos

- Otro stack por defecto: Etapa 3 de `SKILL.md` y bloque Stack de `templates/AGENTS.md`.
- IDs exactos de modelo en los agents: `model: claude-opus-5-5` / `claude-sonnet-5-5`.
- Más MCPs por defecto: agregalos en `templates/mcp.json` **y** en `enabledMcpjsonServers` de `templates/settings.json`.
- Cursor/Windsurf: leen `AGENTS.md`; si tu versión no, copiá su contenido a `.cursorrules` / `.windsurfrules`.
